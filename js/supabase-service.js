import {
  signInWithEmailAndPassword,
  createUserWithEmailAndPassword,
  signOut as fbSignOut
} from 'https://www.gstatic.com/firebasejs/10.12.2/firebase-auth.js';
import {
  collection,
  doc,
  getDoc,
  getDocs,
  setDoc,
  updateDoc,
  query,
  orderBy,
  limit,
  runTransaction
} from 'https://www.gstatic.com/firebasejs/10.12.2/firebase-firestore.js';
import { defaultProductsDatabase } from './catalog-data.js';
import { auth, db } from './firebase.js';

const COLS = {
  PERFILES: 'perfiles',
  PRODUCTOS: 'productos',
  STOCK_LOGS: 'movimientos_stock',
  PEDIDOS: 'pedidos',
  PROF_REQUESTS: 'solicitudes_profesionales',
  AUDIT_LOGS: 'auditoria'
};

const ADMIN_ROLES = ['distribuidora', 'administrador'];

function isAdminRole(profile) {
  return ADMIN_ROLES.includes(profile?.rol);
}

function isApprovedProfRole(profile) {
  return (
    isAdminRole(profile) ||
    (profile?.rol === 'profesional' && profile?.estado_prof === 'aprobado')
  );
}

function computeAvailabilityStatus(currentStatus, nextStock, minAlert) {
  if (['discontinuado', 'no_publicado'].includes(currentStatus)) return currentStatus;
  if (nextStock === 0) return 'sin_stock';
  if (nextStock <= minAlert) return 'ultimas_unidades';
  return 'disponible';
}

export class BackendService {
  async getCurrentProfile() {
    const user = auth.currentUser;
    if (!user) return { rol: 'visitante', estado_prof: 'no_aplica' };

    const snap = await getDoc(doc(db, COLS.PERFILES, user.uid));
    if (!snap.exists()) {
      return { id: user.uid, email: user.email, rol: 'cliente', estado_prof: 'no_aplica' };
    }
    return { id: user.uid, ...snap.data() };
  }

  async signUp({ email, password, nombre_completo, telefono, ciudad, esProfesional, especialidad, matricula }) {
    const cred = await createUserWithEmailAndPassword(auth, email, password);
    const uid = cred.user.uid;
    const now = new Date().toISOString();

    const profile = {
      email,
      nombre_completo,
      telefono,
      ciudad: ciudad || 'Olavarría',
      rol: 'cliente',
      estado_prof: esProfesional ? 'pendiente' : 'no_aplica',
      matricula: esProfesional ? matricula : null,
      especialidad: esProfesional ? especialidad : null,
      creado_en: now
    };

    await setDoc(doc(db, COLS.PERFILES, uid), profile);

    if (esProfesional) {
      await setDoc(doc(db, COLS.PROF_REQUESTS, `req-${uid}`), {
        usuario_id: uid,
        nombre_completo,
        email,
        telefono,
        ciudad: ciudad || 'Olavarría',
        especialidad,
        matricula,
        estado: 'pendiente',
        fecha_solicitud: now
      });
    }

    return { id: uid, ...profile };
  }

  async signIn({ email, password }) {
    await signInWithEmailAndPassword(auth, email, password);
    return await this.getCurrentProfile();
  }

  async signOut() {
    await fbSignOut(auth);
  }

  async getCatalogForRole(profile) {
    const isAdmin = isAdminRole(profile);
    const isApprovedProf = isApprovedProfRole(profile);

    const q = query(collection(db, COLS.PRODUCTOS), orderBy('orden_catalogo', 'asc'));
    const snap = await getDocs(q);
    const all = snap.docs.map(d => ({ id: d.id, ...d.data() }));

    const withAvailable = (p) => ({
      ...p,
      stock_disponible: Math.max(0, Number(p.stock_actual ?? 0) - Number(p.stock_reservado ?? 0))
    });

    if (isAdmin) return all.map(withAvailable);
    if (isApprovedProf) return all.filter(p => p.publicado).map(withAvailable);

    return all
      .filter(p => p.publicado && !p.exclusivo_profesional && p.precio_publico !== null)
      .map(p => {
        const { precio_profesional, precio_promocional_prof, ...safePublic } = p;
        return withAvailable(safePublic);
      });
  }

  async saveProduct(productPayload, actorProfile) {
    if (!isAdminRole(actorProfile)) {
      throw new Error('No autorizado para modificar el catálogo.');
    }

    const now = new Date().toISOString();
    const docId = productPayload.id || `prod-${productPayload.codigo_sku}`;
    const ref = doc(db, COLS.PRODUCTOS, docId);
    const prevSnap = await getDoc(ref);

    const precioPub =
      productPayload.precio_publico === '' || productPayload.precio_publico === null || productPayload.precio_publico === undefined
        ? null
        : Number(productPayload.precio_publico);

    const data = {
      ...productPayload,
      id: docId,
      precio_publico: precioPub,
      precio_profesional: Number(productPayload.precio_profesional),
      stock_actual: prevSnap.exists()
        ? prevSnap.data().stock_actual
        : Number(productPayload.stock_inicial || 0),
      stock_reservado: prevSnap.exists() ? (prevSnap.data().stock_reservado ?? 0) : 0,
      stock_minimo_alerta: prevSnap.exists() ? (prevSnap.data().stock_minimo_alerta ?? 4) : 4,
      actualizado_en: now
    };

    await setDoc(ref, data, { merge: true });
    await this._logAudit(
      actorProfile,
      prevSnap.exists() ? 'EDITAR_PRODUCTO' : 'CREAR_PRODUCTO',
      COLS.PRODUCTOS,
      productPayload.codigo_sku,
      prevSnap.exists() ? prevSnap.data() : null,
      data
    );
    return docId;
  }

  async adjustStock({ producto_id, tipo, cantidad, motivo, observaciones }, actorProfile) {
    if (!isAdminRole(actorProfile)) {
      throw new Error('No autorizado para modificar inventario.');
    }

    const delta = Number(cantidad);
    const prodRef = doc(db, COLS.PRODUCTOS, producto_id);
    const logRef = doc(collection(db, COLS.STOCK_LOGS));

    return await runTransaction(db, async (tx) => {
      const snap = await tx.get(prodRef);
      if (!snap.exists()) throw new Error('Producto no encontrado');

      const prod = snap.data();
      const actual = Number(prod.stock_actual ?? 0);
      const siguiente = actual + delta;
      if (siguiente < 0) throw new Error(`Stock insuficiente (actual: ${actual})`);

      const minimo = Number(prod.stock_minimo_alerta ?? 4);
      const estadoDisp = computeAvailabilityStatus(prod.estado_disp, siguiente, minimo);
      const now = new Date().toISOString();

      tx.update(prodRef, {
        stock_actual: siguiente,
        estado_disp: estadoDisp,
        actualizado_en: now
      });

      tx.set(logRef, {
        producto_id,
        codigo_sku: prod.codigo_sku,
        producto_nombre: prod.nombre,
        tipo,
        cantidad: delta,
        stock_anterior: actual,
        stock_resultante: siguiente,
        usuario: actorProfile.nombre_completo || 'Sistema',
        motivo,
        observaciones: observaciones || '',
        creado_en: now
      });

      return siguiente;
    });
  }

  async createOrder(orderInput, actorProfile) {
    const isProf = isApprovedProfRole(actorProfile);
    const canMutateStock = isAdminRole(actorProfile);
    const orderNum = 'AL-' + String(Math.floor(100000 + Math.random() * 900000));
    const orderRef = doc(collection(db, COLS.PEDIDOS));

    return await runTransaction(db, async (tx) => {
      const now = new Date().toISOString();

      // 1. Lecturas previas (requisito de Firestore transactions)
      const loadedItems = [];
      for (const item of orderInput.items) {
        const prodRef = doc(db, COLS.PRODUCTOS, item.id);
        const snap = await tx.get(prodRef);
        if (!snap.exists()) throw new Error('Producto no encontrado');

        const prod = snap.data();
        if (!prod.publicado) throw new Error(`Producto no disponible: ${prod.nombre}`);
        if (prod.exclusivo_profesional && !isProf) {
          throw new Error(`Producto exclusivo profesional: ${prod.nombre}`);
        }

        const actual = Number(prod.stock_actual ?? 0);
        const reservado = Number(prod.stock_reservado ?? 0);
        const disp = actual - reservado;
        if (disp < item.qty && !prod.preventa_habilitada) {
          throw new Error(`Stock insuficiente para ${prod.nombre} (disponible: ${disp})`);
        }

        loadedItems.push({ item, prodRef, prod, actual });
      }

      // 2. Cálculos y escrituras
      let subtotal = 0;
      const detailLines = [];

      for (const { item, prodRef, prod, actual } of loadedItems) {
        const unitPrice = isProf
          ? (prod.precio_promocional_prof ?? prod.precio_profesional)
          : (prod.precio_promocional_publico ?? prod.precio_publico);

        const siguiente = Math.max(0, actual - item.qty);
        const minimo = Number(prod.stock_minimo_alerta ?? 4);
        const estadoDisp = computeAvailabilityStatus(prod.estado_disp, siguiente, minimo);

        if (canMutateStock) {
          tx.update(prodRef, {
            stock_actual: siguiente,
            estado_disp: estadoDisp,
            actualizado_en: now
          });

          tx.set(doc(collection(db, COLS.STOCK_LOGS)), {
            producto_id: prodRef.id,
            codigo_sku: prod.codigo_sku,
            producto_nombre: prod.nombre,
            tipo: 'egreso',
            cantidad: -item.qty,
            stock_anterior: actual,
            stock_resultante: siguiente,
            usuario: actorProfile?.nombre_completo || orderInput.comprador_nombre || 'Distribuidora',
            motivo: `Pedido ${orderNum}`,
            observaciones: '',
            creado_en: now
          });
        }

        subtotal += unitPrice * item.qty;
        detailLines.push({
          producto_id: prodRef.id,
          codigo_sku_historico: prod.codigo_sku,
          nombre_producto_historico: prod.nombre,
          presentacion_historico: prod.presentacion,
          cantidad: item.qty,
          precio_unitario_historico: unitPrice,
          subtotal_linea: unitPrice * item.qty
        });
      }

      const payload = {
        numero_pedido: orderNum,
        usuario_id: actorProfile?.id || null,
        tipo_comprador: isProf ? 'profesional' : 'cliente',
        comprador_nombre: orderInput.comprador_nombre,
        comprador_email: orderInput.comprador_email,
        comprador_telefono: orderInput.comprador_telefono,
        zona_envio: orderInput.zona_envio,
        transporte: orderInput.transporte,
        direccion_entrega: orderInput.direccion_entrega,
        subtotal,
        importe_total: subtotal,
        estado: 'pendiente',
        stock_descontado: canMutateStock,
        medio_pago: orderInput.medio_pago,
        notas_cliente: orderInput.notas_cliente || '',
        creado_en: now,
        items: detailLines
      };

      tx.set(orderRef, payload);
      return { id: orderRef.id, ...payload };
    });
  }

  async getAdminData() {
    const [reqsSnap, logsSnap, ordersSnap, auditSnap] = await Promise.all([
      getDocs(query(collection(db, COLS.PROF_REQUESTS), orderBy('fecha_solicitud', 'desc'))),
      getDocs(query(collection(db, COLS.STOCK_LOGS), orderBy('creado_en', 'desc'), limit(60))),
      getDocs(query(collection(db, COLS.PEDIDOS), orderBy('creado_en', 'desc'))),
      getDocs(query(collection(db, COLS.AUDIT_LOGS), orderBy('creado_en', 'desc'), limit(50)))
    ]);

    return {
      profRequests: reqsSnap.docs.map(d => ({ id: d.id, ...d.data() })),
      stockLogs: logsSnap.docs.map(d => ({ id: d.id, ...d.data() })),
      orders: ordersSnap.docs.map(d => ({ id: d.id, ...d.data() })),
      auditLogs: auditSnap.docs.map(d => ({ id: d.id, ...d.data() }))
    };
  }

  async resolveProfRequest(reqId, newStatus, motivo, actorProfile) {
    if (!isAdminRole(actorProfile)) {
      throw new Error('No autorizado para resolver solicitudes profesionales.');
    }

    const reqRef = doc(db, COLS.PROF_REQUESTS, reqId);
    const snap = await getDoc(reqRef);
    if (!snap.exists()) return;

    const reqData = snap.data();
    const now = new Date().toISOString();

    await updateDoc(reqRef, {
      estado: newStatus,
      motivo_resolucion: motivo || '',
      fecha_resolucion: now
    });

    if (reqData.usuario_id) {
      await updateDoc(doc(db, COLS.PERFILES, reqData.usuario_id), {
        rol: newStatus === 'aprobado' ? 'profesional' : 'cliente',
        estado_prof: newStatus
      });
    }

    await this._logAudit(actorProfile, 'RESOLVER_PROFESIONAL', COLS.PROF_REQUESTS, reqId, null, {
      estado: newStatus
    });
  }

 async updateOrderStatus(orderId, newStatus, actorProfile) {
    if (!isAdminRole(actorProfile)) {
      throw new Error('No autorizado para cambiar el estado de pedidos.');
    }

    const orderRef = doc(db, COLS.PEDIDOS, orderId);
    const shouldDeduct = ['confirmado', 'en_preparacion', 'despachado', 'entregado'].includes(newStatus);
    const now = new Date().toISOString();

    const numPedido = await runTransaction(db, async (tx) => {
      const orderSnap = await tx.get(orderRef);
      if (!orderSnap.exists()) throw new Error('Pedido no encontrado');

      const order = orderSnap.data();
      const reads = [];

      if (shouldDeduct && !order.stock_descontado) {
        for (const item of (order.items || [])) {
          if (!item.producto_id) continue;
          const prodRef = doc(db, COLS.PRODUCTOS, item.producto_id);
          const prodSnap = await tx.get(prodRef);
          if (prodSnap.exists()) {
            reads.push({ item, prodRef, prod: prodSnap.data() });
          }
        }
      }

      for (const { item, prodRef, prod } of reads) {
        const qty = Number(item.cantidad ?? 0);
        const actual = Number(prod.stock_actual ?? 0);
        const siguiente = Math.max(0, actual - qty);
        const minimo = Number(prod.stock_minimo_alerta ?? 4);
        const estadoDisp = computeAvailabilityStatus(prod.estado_disp, siguiente, minimo);

        tx.update(prodRef, {
          stock_actual: siguiente,
          estado_disp: estadoDisp,
          actualizado_en: now
        });

        tx.set(doc(collection(db, COLS.STOCK_LOGS)), {
          producto_id: prodRef.id,
          codigo_sku: prod.codigo_sku,
          producto_nombre: prod.nombre,
          tipo: 'egreso',
          cantidad: -qty,
          stock_anterior: actual,
          stock_resultante: siguiente,
          usuario: actorProfile.nombre_completo || 'Distribuidora',
          motivo: `Pedido ${order.numero_pedido} (${newStatus})`,
          observaciones: '',
          creado_en: now
        });
      }

      tx.update(orderRef, {
        estado: newStatus,
        stock_descontado: order.stock_descontado || (shouldDeduct && reads.length > 0),
        actualizado_en: now
      });

      return order.numero_pedido || orderId;
    });

    await this._logAudit(actorProfile, 'CAMBIO_ESTADO_PEDIDO', COLS.PEDIDOS, numPedido, null, {
      estado: newStatus
    });
  }

  async _logAudit(actor, accion, entidad, entidad_id, _prev, next) {
    const ref = doc(collection(db, COLS.AUDIT_LOGS));
    await setDoc(ref, {
      usuario: actor?.nombre_completo || 'Sistema',
      accion,
      entidad,
      entidad_id,
      datos_nuevos: next,
      creado_en: new Date().toISOString()
    });
  }

  async seedIfEmpty() {
    const snap = await getDocs(query(collection(db, COLS.PRODUCTOS), limit(1)));
    if (!snap.empty) return;

    const now = new Date().toISOString();
    for (let i = 0; i < defaultProductsDatabase.length; i++) {
      const p = defaultProductsDatabase[i];
      const id = `prod-${p.code}`;
      await setDoc(doc(db, COLS.PRODUCTOS, id), {
        id,
        codigo_sku: p.code,
        nombre: p.title,
        categoria_nombre: p.category,
        marca: 'ZINÉ Laboratorios',
        presentacion: p.presentation,
        variantes: [],
        descripcion: p.desc,
        modo_uso: p.usage || '',
        principios_activos: p.ingredients || [],
        biotipos: p.biotipo || [],
        imagen_principal: `img/productos/${p.code}.png`,
        imagenes_galeria: [],
        exclusivo_profesional: Boolean(p.exclusiveProf),
        destacado: i < 6,
        publicado: true,
        estado_disp: 'disponible',
        preventa_habilitada: false,
        orden_catalogo: i + 1,
        precio_publico: p.pricePublico,
        precio_profesional: p.priceProfesional,
        precio_promocional_publico: null,
        precio_promocional_prof: null,
        stock_actual: 15,
        stock_reservado: 0,
        stock_minimo_alerta: 4,
        actualizado_en: now
      });
    }
  }
}