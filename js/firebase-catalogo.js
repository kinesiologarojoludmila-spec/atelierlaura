import { db } from './firebase.js';
import {
  collection,
  doc,
  getDoc,
  getDocs,
  setDoc,
  updateDoc,
  writeBatch,
  serverTimestamp
} from 'https://www.gstatic.com/firebasejs/10.12.2/firebase-firestore.js';

const COLECCION_PRODUCTOS = 'productos';
const LOCAL_PRODUCTS_KEY = 'al_central_products_v2';

export function normalizarBiotipos(raw) {
  const arr = Array.isArray(raw) ? raw : (raw ? [raw] : []);
  return [...new Set(arr.map(v => String(v).trim().toLowerCase()).filter(Boolean))];
}

export function normalizarCondiciones(raw) {
  const arr = Array.isArray(raw) ? raw : (raw ? [raw] : []);
  return [...new Set(arr.map(v => String(v).trim().toLowerCase()).filter(Boolean))];
}

function armarDocumentoProducto(payload, existing = null) {
  const sku = String(payload.codigo_sku || existing?.codigo_sku || '').trim();
  const docId = String(payload.id || existing?.id || sku || `prod-${Date.now()}`).trim();

  const biotipos_recomendados = normalizarBiotipos(
    payload.biotipos_recomendados ?? payload.biotipos ?? payload.biotipo ?? existing?.biotipos_recomendados ?? existing?.biotipos
  );
  const subcategorias_condiciones = normalizarCondiciones(
    payload.subcategorias_condiciones ?? payload.condiciones ?? existing?.subcategorias_condiciones
  );

  const precioPublico =
    payload.precio_publico === '' || payload.precio_publico === null || payload.precio_publico === undefined
      ? null
      : Number(payload.precio_publico);

  const precioProfesional =
    payload.precio_profesional === '' || payload.precio_profesional === null || payload.precio_profesional === undefined
      ? (existing?.precio_profesional ?? null)
      : Number(payload.precio_profesional);

  const stockActual = existing
    ? Number(existing.stock_actual ?? 0)
    : Number(payload.stock_inicial ?? payload.stock_actual ?? 0);

  return {
    id: docId,
    codigo_sku: sku,
    nombre: String(payload.nombre ?? existing?.nombre ?? '').trim(),
    categoria_nombre: String(payload.categoria_nombre ?? existing?.categoria_nombre ?? '').trim().toUpperCase(),
    marca: payload.marca || existing?.marca || 'ZINÉ Laboratorios',
    presentacion: String(payload.presentacion ?? existing?.presentacion ?? '').trim(),
    descripcion: String(payload.descripcion ?? existing?.descripcion ?? '').trim(),
    modo_uso: String(payload.modo_uso ?? existing?.modo_uso ?? '').trim(),
    principios_activos: Array.isArray(payload.principios_activos)
      ? payload.principios_activos
      : (existing?.principios_activos || []),
    biotipos_recomendados,
    biotipos: biotipos_recomendados, // compatibilidad con filtros existentes
    subcategorias_condiciones,
    imagen_principal: String(payload.imagen_principal ?? existing?.imagen_principal ?? '').trim(),
    exclusivo_profesional: Boolean(payload.exclusivo_profesional ?? existing?.exclusivo_profesional),
    publicado: payload.publicado !== undefined ? Boolean(payload.publicado) : Boolean(existing?.publicado ?? true),
    estado_disp: payload.estado_disp || existing?.estado_disp || 'disponible',
    preventa_habilitada: Boolean(payload.preventa_habilitada ?? existing?.preventa_habilitada),
    precio_publico: precioPublico,
    precio_profesional: precioProfesional,
    precio_promocional_publico: payload.precio_promocional_publico ?? existing?.precio_promocional_publico ?? null,
    precio_promocional_prof: payload.precio_promocional_prof ?? existing?.precio_promocional_prof ?? null,
    stock_actual: stockActual,
    stock_reservado: Number(existing?.stock_reservado ?? payload.stock_reservado ?? 0),
    stock_minimo_alerta: Number(existing?.stock_minimo_alerta ?? payload.stock_minimo_alerta ?? 4),
    creado_en: existing?.creado_en || serverTimestamp(),
    actualizado_en: serverTimestamp()
  };
}

export async function fetchProductsFromFirestore() {
  const snap = await getDocs(collection(db, COLECCION_PRODUCTOS));
  return snap.docs.map(d => {
    const data = d.data();
    const stockActual = Number(data.stock_actual ?? 0);
    const stockReservado = Number(data.stock_reservado ?? 0);
    return {
      id: d.id,
      ...data,
      biotipos_recomendados: normalizarBiotipos(data.biotipos_recomendados ?? data.biotipos),
      subcategorias_condiciones: normalizarCondiciones(data.subcategorias_condiciones),
      stock_actual: stockActual,
      stock_reservado: stockReservado,
      stock_disponible: Math.max(0, stockActual - stockReservado)
    };
  });
}

export async function saveProductToFirestore(payload) {
  const sku = String(payload.codigo_sku || '').trim();
  const docId = String(payload.id || sku || `prod-${Date.now()}`).trim();
  const ref = doc(db, COLECCION_PRODUCTOS, docId);
  const prevSnap = await getDoc(ref);
  const existing = prevSnap.exists() ? { id: prevSnap.id, ...prevSnap.data() } : null;

  const docData = armarDocumentoProducto({ ...payload, id: docId }, existing);
  await setDoc(ref, docData, { merge: true });
  return docData;
}

/**
 * Actualiza / migra a Firestore todos los productos previamente guardados
 * en localStorage (al_central_products_v2) o, si está vacío, el seed inicial.
 */
export async function syncLocalProductsToFirestore(fallbackSeed = []) {
  let localItems = [];
  try {
    localItems = JSON.parse(localStorage.getItem(LOCAL_PRODUCTS_KEY) || '[]');
  } catch {
    localItems = [];
  }

  const sourceList = localItems.length ? localItems : fallbackSeed;
  if (!sourceList.length) return { total: 0, origen: 'vacio' };

  const existingSnap = await getDocs(collection(db, COLECCION_PRODUCTOS));
  const existingMap = new Map(existingSnap.docs.map(d => [d.id, d.data()]));

  const CHUNK_SIZE = 400;
  let procesados = 0;

  for (let i = 0; i < sourceList.length; i += CHUNK_SIZE) {
    const batch = writeBatch(db);
    const slice = sourceList.slice(i, i + CHUNK_SIZE);

    for (const item of slice) {
      const sku = String(item.codigo_sku || item.code || '').trim();
      const docId = String(item.id || (sku ? `prod-${sku}` : `prod-${procesados}`)).trim();
      const prev = existingMap.get(docId) || null;

      const normalizedInput = {
        ...item,
        id: docId,
        codigo_sku: sku || prev?.codigo_sku || '',
        nombre: item.nombre ?? item.title ?? prev?.nombre ?? '',
        categoria_nombre: item.categoria_nombre ?? item.category ?? prev?.categoria_nombre ?? '',
        presentacion: item.presentacion ?? item.presentation ?? prev?.presentacion ?? '',
        descripcion: item.descripcion ?? item.desc ?? prev?.descripcion ?? '',
        modo_uso: item.modo_uso ?? item.usage ?? prev?.modo_uso ?? '',
        principios_activos: item.principios_activos ?? item.ingredients ?? prev?.principios_activos ?? [],
        imagen_principal: item.imagen_principal ?? item.imagen ?? prev?.imagen_principal ?? '',
        exclusivo_profesional: item.exclusivo_profesional ?? item.exclusiveProf ?? prev?.exclusivo_profesional ?? false,
        precio_publico: item.precio_publico ?? item.pricePublico ?? prev?.precio_publico ?? null,
        precio_profesional: item.precio_profesional ?? item.priceProfesional ?? prev?.precio_profesional ?? null,
        biotipos_recomendados: item.biotipos_recomendados ?? item.biotipos ?? item.biotipo ?? prev?.biotipos_recomendados,
        subcategorias_condiciones: item.subcategorias_condiciones ?? item.condiciones ?? prev?.subcategorias_condiciones
      };

      const docData = armarDocumentoProducto(normalizedInput, prev);
      batch.set(doc(db, COLECCION_PRODUCTOS, docId), docData, { merge: true });
      procesados++;
    }

    await batch.commit();
  }

  return {
    total: procesados,
    origen: localItems.length ? 'localStorage' : 'seed'
  };
}

export async function updateProductStockInFirestore(productoId, nuevoStock, estadoDisp) {
  const ref = doc(db, COLECCION_PRODUCTOS, String(productoId));
  await updateDoc(ref, {
    stock_actual: Number(nuevoStock),
    estado_disp: estadoDisp,
    actualizado_en: serverTimestamp()
  });
}