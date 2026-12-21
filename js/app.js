// ============================================================================
// CONTROLADOR PRINCIPAL DE INTERFAZ - ATELIER LAURA (DISTRIBUIDORA ZINE)
// ============================================================================
import { APP_CONFIG } from './config.js';
import { BackendService } from './supabase-service.js';
import { getFallbackProductImage, defaultProductsDatabase } from './catalog-data.js';
import { onAuthStateChanged } from 'https://www.gstatic.com/firebasejs/10.12.2/firebase-auth.js';
import { auth } from './firebase.js';
import {
  fetchProductsFromFirestore,
  saveProductToFirestore,
  syncLocalProductsToFirestore
} from './firebase-catalogo.js';

const BIOTIPOS_CONFIG = [
  { key: "normal", label: "Normal" },
  { key: "seca", label: "Seca" },
  { key: "mixta", label: "Mixta" },
  { key: "grasa", label: "Grasa" }
];

const CONDICIONES_CONFIG = [
  { key: "sensible_reactiva", label: "Sensible o Reactiva" },
  { key: "deshidratada", label: "Deshidratada" },
  { key: "acneica", label: "Acneica" },
  { key: "hiperpigmentada", label: "Hiperpigmentada" },
  { key: "crono_fotoenvejecida", label: "Crono/Fotoenvejecida" }
];

function leerPayloadProductoAdmin(form) {
  const biotipos_recomendados = [...form.querySelectorAll('input[name="biotipo"]:checked')]
    .map((el) => el.value);

  const subcategorias_condiciones = [...form.querySelectorAll('input[name="condicion"]:checked')]
    .map((el) => el.value);

  return {
    biotipos_recomendados,
    subcategorias_condiciones
  };
}

const backend = new BackendService();
window.backend = backend;

const state = {
  profile: { rol: 'visitante', estado_prof: 'no_aplica' },
  products: [],
  filteredProducts: [],
  cart: JSON.parse(localStorage.getItem('al_cart_v2') || '[]'),
  filters: { category: null, biotipo: null, ingredient: null, search: '', onlyAvailable: false },
  quiz: { step: 1, answers: {} },
  adminData: { profRequests: [], stockLogs: [], orders: [], auditLogs: [] }
};

const formatARS = (val) => {
  if (val === null || val === undefined) return 'Exclusivo Prof.';
  return '$' + Number(val).toLocaleString('es-AR', { minimumFractionDigits: 0, maximumFractionDigits: 0 });
};

function escapeAttr(value = '') {
  return String(value)
    .replace(/&/g, '&amp;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;');
}

function formatDateAR(iso) {
  if (!iso) return '—';
  const d = new Date(iso);
  return Number.isNaN(d.getTime()) ? '—' : d.toLocaleDateString('es-AR');
}

function formatDateTimeAR(iso) {
  if (!iso) return '—';
  const d = new Date(iso);
  return Number.isNaN(d.getTime()) ? '—' : d.toLocaleString('es-AR');
}

function attachImageFallback(container) {
  container.querySelectorAll('img[data-fallback]').forEach((img) => {
    img.addEventListener('error', () => {
      if (img.dataset.fallbackApplied) return;
      img.dataset.fallbackApplied = 'true';
      if (img.dataset.fallback) img.src = img.dataset.fallback;
    }, { once: true });
  });
}

function normalizarImagenProducto(valor, fallback = '') {
  if (!valor || typeof valor !== 'string') return fallback;

  let ruta = valor.trim();
  if (!ruta) return fallback;

  if (ruta.startsWith('http://') || ruta.startsWith('https://')) {
    try {
      ruta = new URL(ruta).pathname;
    } catch {
      ruta = ruta.replace(/^https?:\/\/[^/]+/i, '');
    }
  }

  // Quita barras iniciales duplicadas, asegura raíz / y normaliza .PNG -> .png
  ruta = '/' + ruta.replace(/^\/+/, '').replace(/\.png$/i, '.png');
  return ruta;
}

const isApprovedProfessional = () =>
  ['distribuidora', 'administrador'].includes(state.profile?.rol) ||
  (state.profile?.rol === 'profesional' && state.profile?.estado_prof === 'aprobado');

const isDistributorAdmin = () =>
  ['distribuidora', 'administrador'].includes(state.profile?.rol);

const canBuyProduct = (p) =>
  (p.estado_disp === 'disponible' || p.estado_disp === 'ultimas_unidades' || p.preventa_habilitada) &&
  (Number(p.stock_disponible ?? 0) > 0 || Boolean(p.preventa_habilitada));

const getActivePrice = (p, profMode) =>
  profMode
    ? (p.precio_promocional_prof ?? p.precio_profesional)
    : (p.precio_promocional_publico ?? p.precio_publico);

// ============================================================================
// INICIALIZACIÓN
// ============================================================================
document.addEventListener('DOMContentLoaded', () => {
  bindNavigationEvents();
  updateCartUI();

  onAuthStateChanged(auth, async () => {
    await refreshSessionAndCatalog();
  });
});

async function refreshSessionAndCatalog() {
  state.profile = await backend.getCurrentProfile();
 try {
    const firestoreProducts = await fetchProductsFromFirestore();
    state.products = firestoreProducts.length
      ? firestoreProducts
      : await backend.getCatalogForRole(state.profile);
  } catch (err) {
    console.warn('Fallback a catálogo local/backend:', err);
    state.products = await backend.getCatalogForRole(state.profile);
  }

  applyRoleVisualMode();
  applyAllFilters();

  if (isDistributorAdmin()) {
    state.adminData = await backend.getAdminData();
    renderAdminDashboard();
  }
}

// ============================================================================
// DIFERENCIACIÓN VISUAL Y FUNCIONAL DE LOS 3 MODOS
// ============================================================================
function applyRoleVisualMode() {
  const body = document.body;
  body.classList.remove('mode-public', 'mode-professional', 'mode-distributor');

  const btnAccount = document.getElementById('btnUserAccount');
  const btnAdminPanel = document.getElementById('btnOpenAdminPanel');
  const pillPub = document.getElementById('pillPublico');
  const pillProf = document.getElementById('pillProfesional');
  const pillDist = document.getElementById('pillDistribuidora');
  const helperText = document.getElementById('modeHelperText');
  const profStatusSpan = document.getElementById('profPillStatus');
  const adminWorkspace = document.getElementById('distributorWorkspace');

  pillPub.classList.remove('active');
  pillProf.classList.remove('active');
  pillDist.classList.remove('active');
  btnAdminPanel.style.display = 'none';
  adminWorkspace.style.display = 'none';

  const firstName = (state.profile?.nombre_completo || '').split(' ')[0];

  if (isDistributorAdmin()) {
    body.classList.add('mode-distributor');
    pillDist.classList.add('active');
    btnAdminPanel.style.display = 'inline-flex';
    adminWorkspace.style.display = 'block';
    btnAccount.innerHTML = `<i class="fa-solid fa-crown"></i> ${escapeAttr(firstName)} (Admin)`;
    profStatusSpan.textContent = '(Habilitado)';
    helperText.innerHTML = '<strong>MODO DISTRIBUIDORA ACTIVO:</strong> Gestión centralizada de catálogo, precios independientes, inventario auditado y pedidos.';
  } else if (isApprovedProfessional()) {
    body.classList.add('mode-professional');
    pillProf.classList.add('active');
    btnAccount.innerHTML = `<i class="fa-solid fa-user-check"></i> ${escapeAttr(firstName)} (Prof.)`;
    profStatusSpan.textContent = '(Aprobada)';
    helperText.innerHTML = '<strong>MODO PROFESIONAL VALIDADO:</strong> Visualizando tarifas preferenciales de gabinete y productos de uso exclusivo profesional.';
  } else if (state.profile?.estado_prof === 'pendiente') {
    body.classList.add('mode-public');
    pillPub.classList.add('active');
    btnAccount.innerHTML = `<i class="fa-solid fa-clock"></i> Solicitud en Revisión`;
    profStatusSpan.textContent = '(Pendiente de aprobación)';
    helperText.innerHTML = 'Tu matrícula está <strong>pendiente de validación</strong> por Atelier Laura. Mientras tanto visualizás el catálogo público.';
  } else {
    body.classList.add('mode-public');
    pillPub.classList.add('active');
    btnAccount.innerHTML = state.profile?.rol === 'cliente'
      ? `<i class="fa-solid fa-user"></i> ${escapeAttr(firstName)}`
      : `<i class="fa-solid fa-user-doctor"></i> Acceso / Profesionales`;
    profStatusSpan.textContent = '(Requiere Matrícula Aprobada)';
    helperText.textContent = 'Visualizando tienda pública oficial ZINE con precios al consumidor final.';
  }
}

// ============================================================================
// FILTROS, BÚSQUEDA Y RENDERIZADO DE CATÁLOGO CENTRALIZADO
// ============================================================================
function closeAllDropdowns() {
  document.querySelectorAll('.nav-item.dropdown.is-open').forEach(el => {
    el.classList.remove('is-open');
    const btn = el.querySelector('.nav-link');
    if (btn) btn.setAttribute('aria-expanded', 'false');
  });
}

function bindFilterGroup(selector, filterKey) {
  document.querySelectorAll(selector).forEach(el => {
    el.addEventListener('click', (e) => {
      e.preventDefault();
      state.filters = {
        category: null,
        biotipo: null,
        ingredient: null,
        search: state.filters.search,
        onlyAvailable: state.filters.onlyAvailable,
        [filterKey]: el.dataset[filterKey]
      };
      applyAllFilters();
      closeAllDropdowns();

      // Desplaza suavemente hacia las cremas filtradas
      const catalog = document.querySelector('.main-container');
      if (catalog) {
        catalog.scrollIntoView({ behavior: 'smooth', block: 'start' });
      }
    });
  });
}

function bindNavigationEvents() {
  bindFilterGroup('[data-category]', 'category');
  bindFilterGroup('[data-biotipo]', 'biotipo');
  bindFilterGroup('[data-ingredient]', 'ingredient');

  const searchInput = document.getElementById('globalSearch');
  const clearBtn = document.getElementById('clearSearchBtn');
  searchInput.addEventListener('input', (e) => {
    state.filters.search = e.target.value.trim().toLowerCase();
    clearBtn.style.display = state.filters.search ? 'block' : 'none';
    applyAllFilters();
  });

  clearBtn.addEventListener('click', () => {
    searchInput.value = '';
    state.filters.search = '';
    clearBtn.style.display = 'none';
    applyAllFilters();
  });

  document.getElementById('resetFilterBtn').addEventListener('click', resetAllFilters);
  document.getElementById('filterOnlyAvailable')?.addEventListener('change', (e) => {
    state.filters.onlyAvailable = e.target.checked;
    applyAllFilters();
  });

  // Abrir / cerrar desplegables de la barra fija (Líneas Zine, Biotipo, Ingredientes)
  document.querySelectorAll('.sub-navbar .nav-item.dropdown > .nav-link').forEach((btn) => {
    btn.addEventListener('click', (e) => {
      e.preventDefault();
      e.stopPropagation();
      const parent = btn.closest('.nav-item.dropdown');
      const wasOpen = parent.classList.contains('is-open');
      closeAllDropdowns();
      if (!wasOpen) {
        parent.classList.add('is-open');
        btn.setAttribute('aria-expanded', 'true');
      }
    });
  });

  // Cerrar desplegables al hacer clic afuera
  document.addEventListener('click', (e) => {
    if (!e.target.closest('.sub-navbar')) {
      closeAllDropdowns();
    }
  });
}

window.resetAllFilters = function () {
  state.filters = { category: null, biotipo: null, ingredient: null, search: '', onlyAvailable: false };
  const s = document.getElementById('globalSearch');
  if (s) s.value = '';
  const chk = document.getElementById('filterOnlyAvailable');
  if (chk) chk.checked = false;
  document.getElementById('clearSearchBtn').style.display = 'none';
  applyAllFilters();
};

function applyAllFilters() {
  const { category, biotipo, ingredient, search, onlyAvailable } = state.filters;
  let list = [...state.products];

  if (category) {
    list = list.filter(p => (p.categoria_nombre || '').toUpperCase() === category.toUpperCase());
  }
  if (biotipo) {
    list = list.filter(p => (p.biotipos || []).includes(biotipo));
  }
  if (ingredient) {
    const q = ingredient.toLowerCase();
    list = list.filter(p => (p.principios_activos || []).some(i => i.toLowerCase().includes(q)));
  }
  if (search) {
    list = list.filter(p =>
      (p.nombre || '').toLowerCase().includes(search) ||
      (p.codigo_sku || '').toLowerCase().includes(search) ||
      (p.categoria_nombre || '').toLowerCase().includes(search) ||
      (p.descripcion || '').toLowerCase().includes(search) ||
      (p.principios_activos || []).some(i => i.toLowerCase().includes(search))
    );
  }
  if (onlyAvailable) {
    list = list.filter(p => p.estado_disp === 'disponible' || p.estado_disp === 'ultimas_unidades');
  }

  state.filteredProducts = list;
  updateFilterHeaderLabel();
  renderProductsGrid(list);
}

function updateFilterHeaderLabel() {
  const labelEl = document.getElementById('currentFilterText');
  const resetBtn = document.getElementById('resetFilterBtn');
  const countEl = document.getElementById('productCount');

  const parts = [];
  if (state.filters.category) parts.push(`Línea: ${state.filters.category}`);
  if (state.filters.biotipo) parts.push(`Biotipo: ${state.filters.biotipo.toUpperCase()}`);
  if (state.filters.ingredient) parts.push(`Activo: ${state.filters.ingredient}`);
  if (state.filters.search) parts.push(`Búsqueda: "${state.filters.search}"`);
  if (state.filters.onlyAvailable) parts.push('En stock');

  labelEl.textContent = parts.length ? parts.join(' • ') : 'Catálogo Oficial Completo';
  resetBtn.style.display = parts.length ? 'inline-block' : 'none';
  countEl.textContent = state.filteredProducts.length;
}

function getAvailabilityBadge(prod) {
  const map = {
    disponible: { text: 'Disponible', cls: 'stock-ok' },
    ultimas_unidades: { text: 'Últimas unidades', cls: 'stock-low' },
    sin_stock: { text: 'Sin stock', cls: 'stock-out' },
    proximamente: { text: 'Próximamente', cls: 'stock-soon' },
    discontinuado: { text: 'Discontinuado', cls: 'stock-out' },
    no_publicado: { text: 'No publicado', cls: 'stock-out' }
  };
  return map[prod.estado_disp] || map.disponible;
}

function renderProductsGrid(products) {
  const container = document.getElementById('productsContainer');
  if (!products.length) {
    container.innerHTML = `
      <div class="empty-catalog-state">
        <i class="fa-solid fa-flask-vial"></i>
        <h3>No se encontraron productos con esos criterios</h3>
        <p>Probá restablecer los filtros o buscar por principio activo (ej: Hialurónico, Niacinamida, Mandélico).</p>
        <button type="button" class="btn-quiz" onclick="resetAllFilters()">Ver todo el catálogo</button>
      </div>`;
    return;
  }

  const profMode = isApprovedProfessional();
  const distMode = isDistributorAdmin();

  container.innerHTML = products.map(p => {
const fallback = getFallbackProductImage(p.nombre, p.categoria_nombre);
const imgSrc = normalizarImagenProducto(p.imagen_principal, fallback);    const stockBadge = getAvailabilityBadge(p);
    const canBuy = canBuyProduct(p);
    const activePrice = getActivePrice(p, profMode);
    const priceLabel = profMode ? 'Tarifa Profesional' : 'Precio Público';
    const secondaryAdminPrices = distMode
      ? `<div class="admin-dual-price">Púb: <strong>${formatARS(p.precio_publico)}</strong> | Prof: <strong>${formatARS(p.precio_profesional)}</strong> | Stock: <strong>${p.stock_actual}</strong></div>`
      : '';

    return `
      <article class="product-card ${!p.publicado ? 'card-unpublished' : ''}">
        <div class="product-badge-row">
          <span>Cód. ${escapeAttr(p.codigo_sku)}</span>
          <div style="display:flex; gap:4px; align-items:center;">
            ${p.exclusivo_profesional ? '<span class="badge-prof-only">Gabinete</span>' : ''}
            <span class="stock-pill ${stockBadge.cls}">${stockBadge.text}</span>
          </div>
        </div>
        <div class="product-img" onclick="openProductDetail('${escapeAttr(p.id)}')">
          <img
            src="${escapeAttr(imgSrc)}"
            data-fallback="${escapeAttr(fallback)}"
            alt="${escapeAttr(p.nombre)}"
            loading="lazy"
            decoding="async"
          >
          <span class="product-presentation-pill">${escapeAttr(p.presentacion || '')}</span>
        </div>
        <div class="product-info">
          <span class="product-cat">${escapeAttr(p.categoria_nombre)}</span>
          <h3 class="product-title" onclick="openProductDetail('${escapeAttr(p.id)}')">${escapeAttr(p.nombre)}</h3>
          <p class="product-desc">${escapeAttr(p.descripcion)}</p>
          <div class="product-tags">
            ${(p.principios_activos || []).slice(0, 3).map(ing => `<span class="tag">${escapeAttr(ing)}</span>`).join('')}
          </div>
          ${secondaryAdminPrices}
          <div class="product-footer">
            <div>
              <span class="price-role-hint">${priceLabel}</span>
              <div class="price">${formatARS(activePrice)}</div>
            </div>
            <div class="card-btn-group">
              <button type="button" class="btn-consult" onclick="openProductDetail('${escapeAttr(p.id)}')">Ficha</button>
              <button type="button" class="btn-add-cart" ${!canBuy ? 'disabled' : ''} onclick="addToCart('${escapeAttr(p.id)}')">
                <i class="fa-solid fa-cart-plus"></i> ${canBuy ? 'Agregar' : 'Sin stock'}
              </button>
            </div>
          </div>
        </div>
      </article>`;
  }).join('');

  attachImageFallback(container);
}

// ============================================================================
// DETALLE DE PRODUCTO
// ============================================================================
window.openProductDetail = function (productId) {
  const p = state.products.find(item => item.id === productId);
  if (!p) return;

  const fallback = getFallbackProductImage(p.nombre, p.categoria_nombre);
  const profMode = isApprovedProfessional();
  const activePrice = getActivePrice(p, profMode);

  document.getElementById('detailCategory').textContent = p.categoria_nombre;
  document.getElementById('detailTitle').textContent = p.nombre;
  document.getElementById('detailSubtitle').textContent = `${p.marca} • Presentación ${p.presentacion || '—'} • SKU ${p.codigo_sku}`;

  const imgEl = document.getElementById('detailImg');
  imgEl.dataset.fallbackApplied = '';
  imgEl.src = normalizarImagenProducto(p.imagen_principal, fallback);
  imgEl.onerror = () => {
    if (imgEl.dataset.fallbackApplied) return;
    imgEl.dataset.fallbackApplied = 'true';
    imgEl.src = fallback;
  };

  document.getElementById('detailExclusiveTag').style.display = p.exclusivo_profesional ? 'block' : 'none';
  document.getElementById('detailPresentation').innerHTML = `<i class="fa-solid fa-flask"></i> ${escapeAttr(p.presentacion || '—')}`;
  document.getElementById('detailCode').innerHTML = `<i class="fa-solid fa-barcode"></i> Cód. ${escapeAttr(p.codigo_sku)}`;
  document.getElementById('detailActives').textContent = (p.principios_activos || []).join(' • ') || 'Fórmula magistral ZINÉ';
  document.getElementById('detailDesc').textContent = p.descripcion;
  document.getElementById('detailUsage').textContent = p.modo_uso || 'Consultar protocolo profesional.';
  document.getElementById('detailPriceRole').textContent = profMode ? 'Tarifa Profesional Autorizada' : 'Precio Público';
  document.getElementById('detailPrice').textContent = formatARS(activePrice);
  document.getElementById('detailPriceNote').textContent = `Disponibilidad: ${getAvailabilityBadge(p).text}`;

  const addBtn = document.getElementById('detailAddCartBtn');
  addBtn.disabled = !canBuyProduct(p);
  addBtn.onclick = () => {
    addToCart(p.id);
    closeProductDetailModal();
  };

  document.getElementById('detailConsultBtn').onclick = () => {
    const wa = APP_CONFIG.DEFAULT_WHATSAPP;
    const msg = encodeURIComponent(`Hola Atelier Laura! Quisiera consultar por el producto ZINE: ${p.nombre} (Cód. ${p.codigo_sku} - ${p.presentacion || ''}).`);
    window.open(`https://wa.me/${wa}?text=${msg}`, '_blank');
  };

  document.getElementById('productDetailModal').style.display = 'block';
};

window.closeProductDetailModal = () => {
  document.getElementById('productDetailModal').style.display = 'none';
};

// ============================================================================
// CARRITO Y CHECKOUT TRANSACCIONAL SEGURO
// ============================================================================
window.addToCart = function (productId) {
  const prod = state.products.find(p => p.id === productId);
  if (!prod) return;

  const existing = state.cart.find(item => item.id === productId);
  const nextQty = (existing ? existing.qty : 0) + 1;
  if (prod.stock_disponible < nextQty && !prod.preventa_habilitada) {
    alert(`Stock máximo disponible alcanzado para ${prod.nombre} (${prod.stock_disponible} unid.).`);
    return;
  }

  if (existing) {
    existing.qty = nextQty;
  } else {
    state.cart.push({ id: prod.id, qty: 1 });
  }
  saveCart();
  updateCartUI();
  openCartDrawer();
};

window.changeCartQty = function (productId, delta) {
  const idx = state.cart.findIndex(i => i.id === productId);
  if (idx < 0) return;
  const prod = state.products.find(p => p.id === productId);
  const newQty = state.cart[idx].qty + delta;

  if (newQty <= 0) {
    state.cart.splice(idx, 1);
  } else if (prod && prod.stock_disponible < newQty && !prod.preventa_habilitada) {
    alert(`Solo hay ${prod.stock_disponible} unidades disponibles de ${prod.nombre}.`);
    return;
  } else {
    state.cart[idx].qty = newQty;
  }
  saveCart();
  updateCartUI();
};

window.clearCart = function () {
  state.cart = [];
  saveCart();
  updateCartUI();
};

function saveCart() {
  localStorage.setItem('al_cart_v2', JSON.stringify(state.cart));
}

window.openCartDrawer = function () {
  document.getElementById('cartOverlay').style.display = 'block';
  document.getElementById('cartDrawer').classList.add('open');
  updateCartUI();
};

window.closeCartDrawer = function () {
  document.getElementById('cartOverlay').style.display = 'none';
  document.getElementById('cartDrawer').classList.remove('open');
};

window.updateCartUI = function () {
  const profMode = isApprovedProfessional();
  const countBadge = document.getElementById('headerCartCount');
  const roleBadge = document.getElementById('cartRoleBadge');
  const listContainer = document.getElementById('cartItemsContainer');

  roleBadge.textContent = profMode ? 'Tarifa Profesional Activa' : 'Tarifa Público General';

  let totalUnits = 0;
  let subtotal = 0;
  const htmlRows = [];

  for (const item of state.cart) {
    const prod = state.products.find(p => p.id === item.id);
    if (!prod) continue;
    const unitPrice = getActivePrice(prod, profMode);
    if (unitPrice === null || unitPrice === undefined) continue;

    totalUnits += item.qty;
    subtotal += unitPrice * item.qty;
    const fallback = getFallbackProductImage(prod.nombre, prod.categoria_nombre);
    const imgSrc = normalizarImagenProducto(prod.imagen_principal, fallback);

    htmlRows.push(`
      <div class="cart-item">
        <img src="${escapeAttr(imgSrc)}" alt="${escapeAttr(prod.nombre)}" onerror="this.onerror=null;this.src='${escapeAttr(fallback)}';">
        <div class="cart-item-info">
          <div class="cart-item-title">${escapeAttr(prod.nombre)}</div>
          <div class="cart-item-meta">Cód. ${escapeAttr(prod.codigo_sku)} • ${formatARS(unitPrice)} c/u</div>
          <div class="cart-qty-controls">
            <button type="button" class="qty-btn" onclick="changeCartQty('${escapeAttr(prod.id)}', -1)">-</button>
            <span>${item.qty}</span>
            <button type="button" class="qty-btn" onclick="changeCartQty('${escapeAttr(prod.id)}', 1)">+</button>
          </div>
        </div>
        <strong>${formatARS(unitPrice * item.qty)}</strong>
      </div>`);
  }

  countBadge.textContent = totalUnits;
  listContainer.innerHTML = htmlRows.length
    ? htmlRows.join('')
    : '<p class="empty-cart-msg">Tu carrito está vacío. Explorá las líneas ZINÉ para agregar productos.</p>';

  const zone = document.getElementById('shippingZone').value;
  const carrier = document.getElementById('shippingCarrier').value;
  const rule = APP_CONFIG.SHIPPING_RULES[zone] || APP_CONFIG.SHIPPING_RULES.olavarria;
  const threshold = rule.freeThreshold;
  const pct = Math.min(100, Math.round((subtotal / threshold) * 100));
  const isFree = subtotal >= threshold && subtotal > 0;

  document.getElementById('shippingProgressFill').style.width = `${pct}%`;
  document.getElementById('cartCarrierLabel').textContent = carrier;
  document.getElementById('cartShippingCost').textContent = isFree ? 'GRATIS' : 'A coordinar';
  document.getElementById('shippingStatusMsg').textContent = isFree
    ? `¡Alcanzaste envío GRATIS para ${rule.label}!`
    : `Te faltan ${formatARS(Math.max(0, threshold - subtotal))} para envío gratis en ${rule.label}.`;

  document.getElementById('cartSubtotal').textContent = formatARS(subtotal);
  document.getElementById('cartGrandTotal').textContent = formatARS(subtotal);
};

window.handleSecureCheckout = async function (e) {
  e.preventDefault();
  if (!state.cart.length) {
    alert('Agregá al menos un producto antes de confirmar el pedido.');
    return;
  }

  const nombre = document.getElementById('chkNombre').value.trim();
  const email = document.getElementById('chkEmail').value.trim();
  const telefono = document.getElementById('chkTelefono').value.trim();
  const direccion = document.getElementById('chkDireccion').value.trim();
  const medioPago = document.getElementById('chkMedioPago').value;
  const zona = document.getElementById('shippingZone').value;
  const transporte = document.getElementById('shippingCarrier').value;

  try {
    const order = await backend.createOrder({
      comprador_nombre: nombre,
      comprador_email: email,
      comprador_telefono: telefono,
      zona_envio: zona,
      transporte,
      direccion_entrega: direccion,
      medio_pago: medioPago,
      notas_cliente: '',
      items: state.cart
    }, state.profile);

    const lines = state.cart.map(item => {
      const p = state.products.find(x => x.id === item.id);
      return `• ${item.qty}x ${p ? p.nombre : item.id} (Cód. ${p ? p.codigo_sku : ''})`;
    }).join('%0A');

    clearCart();
    closeCartDrawer();
    await refreshSessionAndCatalog();

    const total = order.importe_total ?? order.subtotal;
    alert(`¡Pedido ${order.numero_pedido} registrado correctamente por ${formatARS(total)}! El stock ha sido actualizado.`);
    const msg = `Hola Atelier Laura! Confirmé mi pedido *${order.numero_pedido}* (${order.tipo_comprador.toUpperCase()})%0A*Cliente:* ${encodeURIComponent(nombre)}%0A*Detalle:*%0A${lines}%0A*Total registrado:* ${formatARS(total)}%0A*Envío:* ${encodeURIComponent(transporte)} (${encodeURIComponent(zona)})`;
    window.open(`https://wa.me/${APP_CONFIG.DEFAULT_WHATSAPP}?text=${msg}`, '_blank');
  } catch (err) {
    alert('Error al procesar el pedido: ' + err.message);
  }
};

// ============================================================================
// AUTENTICACIÓN Y SOLICITUD DE ALTA PROFESIONAL
// ============================================================================
window.openAuthModal = function (defaultTab = 'login') {
  switchAuthTab(defaultTab);
  renderAccountModalView();
  document.getElementById('authModal').style.display = 'block';
};

window.closeAuthModal = () => {
  document.getElementById('authModal').style.display = 'none';
};

window.switchAuthTab = function (tab) {
  document.getElementById('tabLoginBtn').classList.toggle('active', tab === 'login');
  document.getElementById('tabRegisterBtn').classList.toggle('active', tab === 'register');
  document.getElementById('loginForm').style.display = tab === 'login' ? 'block' : 'none';
  document.getElementById('registerForm').style.display = tab === 'register' ? 'block' : 'none';
};

window.toggleProfFields = function () {
  const isProf = document.getElementById('regEsProfesional').checked;
  document.getElementById('profExtraFields').style.display = isProf ? 'grid' : 'none';
};

function renderAccountModalView() {
  const loggedIn = state.profile && state.profile.rol !== 'visitante';
  document.getElementById('loggedInProfileView').style.display = loggedIn ? 'block' : 'none';
  document.getElementById('guestAuthFormsView').style.display = loggedIn ? 'none' : 'block';

  if (loggedIn) {
    document.getElementById('profSessionName').textContent = state.profile.nombre_completo;
    document.getElementById('profSessionRole').textContent = state.profile.rol.toUpperCase();
    document.getElementById('profSessionStatus').textContent = state.profile.estado_prof.toUpperCase();
  }
}

window.handleLoginSubmit = async function (e) {
  e.preventDefault();
  try {
    const email = document.getElementById('loginEmail').value.trim();
    const password = document.getElementById('loginPassword').value;
    await backend.signIn({ email, password });
    closeAuthModal();
    await refreshSessionAndCatalog();
  } catch (err) {
    alert('Error de inicio de sesión: ' + err.message);
  }
};

window.handleRegisterSubmit = async function (e) {
  e.preventDefault();
  try {
    const esProfesional = document.getElementById('regEsProfesional').checked;
    const payload = {
      nombre_completo: document.getElementById('regNombre').value.trim(),
      email: document.getElementById('regEmail').value.trim(),
      password: document.getElementById('regPassword').value,
      telefono: document.getElementById('regTelefono').value.trim(),
      ciudad: document.getElementById('regCiudad').value.trim(),
      esProfesional,
      especialidad: document.getElementById('regEspecialidad').value,
      matricula: document.getElementById('regMatricula').value.trim()
    };
    await backend.signUp(payload);
    closeAuthModal();
    await refreshSessionAndCatalog();
    alert(
      esProfesional
        ? 'Solicitud profesional enviada. Tu cuenta quedó en estado PENDIENTE hasta que Atelier Laura verifique tu matrícula.'
        : 'Cuenta de cliente creada con éxito.'
    );
  } catch (err) {
    alert('Error en el registro: ' + err.message);
  }
};

window.handleLogout = async function () {
  await backend.signOut();
  closeAuthModal();
  await refreshSessionAndCatalog();
};

// ============================================================================
// PANEL DE CONTROL DE LA DISTRIBUIDORA
// ============================================================================
window.scrollToAdminPanel = function () {
  const el = document.getElementById('distributorWorkspace');
  if (el) el.scrollIntoView({ behavior: 'smooth' });
};

window.switchAdminTab = function (tabName) {
  document.querySelectorAll('.admin-tab-btn').forEach(b => b.classList.toggle('active', b.dataset.tab === tabName));
  document.querySelectorAll('.admin-tab-panel').forEach(p => p.classList.toggle('active', p.id === `adminTab-${tabName}`));
};

function renderAdminDashboard() {
  if (!isDistributorAdmin()) return;

  const totalProd = state.products.length;
  const publicados = state.products.filter(p => p.publicado).length;
  const sinStock = state.products.filter(p => p.stock_actual === 0).length;
  const pocasUnid = state.products.filter(p => p.stock_actual > 0 && p.stock_actual <= p.stock_minimo_alerta).length;
  const disponibles = state.products.filter(p => p.stock_actual > p.stock_minimo_alerta).length;
  const pedidosPend = state.adminData.orders.filter(o => o.estado === 'pendiente').length;
  const profPend = state.adminData.profRequests.filter(r => r.estado === 'pendiente').length;
  const ventasTotales = state.adminData.orders
    .filter(o => o.estado !== 'cancelado' && o.estado !== 'reembolsado')
    .reduce((acc, o) => acc + Number(o.importe_total || 0), 0);

  document.getElementById('kpiTotalProd').textContent = totalProd;
  document.getElementById('kpiPublicados').textContent = publicados;
  document.getElementById('kpiDisponibles').textContent = disponibles;
  document.getElementById('kpiPocasUnid').textContent = pocasUnid;
  document.getElementById('kpiSinStock').textContent = sinStock;
  document.getElementById('kpiPedidosTotal').textContent = state.adminData.orders.length;
  document.getElementById('kpiPedidosPend').textContent = pedidosPend;
  document.getElementById('kpiProfPend').textContent = profPend;
  document.getElementById('kpiVentasTotales').textContent = formatARS(ventasTotales);

  renderAdminProductsTable();
  renderAdminStockLogs();
  renderAdminProfRequests();
  renderAdminOrdersTable();
}

function renderAdminProductsTable() {
  const tbody = document.getElementById('adminProductsTbody');
  const q = (document.getElementById('adminProdSearch')?.value || '').toLowerCase();
  const rows = state.products.filter(p =>
    p.nombre.toLowerCase().includes(q) ||
    p.codigo_sku.toLowerCase().includes(q) ||
    p.categoria_nombre.toLowerCase().includes(q)
  );

  tbody.innerHTML = rows.map(p => {
    const badge = getAvailabilityBadge(p);
    return `
      <tr>
        <td><strong>${escapeAttr(p.codigo_sku)}</strong></td>
        <td>${escapeAttr(p.nombre)}<br><small>${escapeAttr(p.categoria_nombre)} • ${escapeAttr(p.presentacion || '—')}</small></td>
        <td>${p.precio_publico !== null ? formatARS(p.precio_publico) : '<em>Solo Prof.</em>'}</td>
        <td><strong>${formatARS(p.precio_profesional)}</strong></td>
        <td><span class="stock-pill ${badge.cls}">${p.stock_actual} unid. (${badge.text})</span></td>
        <td>${p.publicado ? 'Publicado' : 'Oculto'}</td>
        <td>
          <button type="button" class="btn-table-sm" onclick="openEditProductModal('${escapeAttr(p.id)}')"><i class="fa-solid fa-pen"></i> Editar</button>
          <button type="button" class="btn-table-sm btn-stock-sm" onclick="openStockAdjustModal('${escapeAttr(p.id)}')"><i class="fa-solid fa-boxes-stacked"></i> Stock</button>
        </td>
      </tr>`;
  }).join('');
}

window.filterAdminProducts = () => renderAdminProductsTable();

window.openEditProductModal = function (productId = null) {
  const form = document.getElementById('adminProductForm');
  form.reset();
  document.getElementById('editProdId').value = '';

  // Limpiar siempre biotipos y condiciones antes de cargar
  form.querySelectorAll('input[name="biotipo"]').forEach(el => { el.checked = false; });
  form.querySelectorAll('input[name="condicion"]').forEach(el => { el.checked = false; });

  if (productId) {
    const p = state.products.find(x => x.id === productId);
    if (!p) return;
    document.getElementById('prodModalHeading').textContent = `Editar Producto (${p.codigo_sku})`;
    document.getElementById('editProdId').value = p.id;
    document.getElementById('editProdSku').value = p.codigo_sku;
    document.getElementById('editProdNombre').value = p.nombre;
    document.getElementById('editProdCategoria').value = p.categoria_nombre;
    document.getElementById('editProdPresentacion').value = p.presentacion || '';
    document.getElementById('editProdPrecioPub').value = p.precio_publico ?? '';
    document.getElementById('editProdPrecioProf').value = p.precio_profesional ?? '';
    document.getElementById('editProdImagen').value = p.imagen_principal || '';
    document.getElementById('editProdActivos').value = (p.principios_activos || []).join(', ');
    document.getElementById('editProdDesc').value = p.descripcion;
    document.getElementById('editProdUso').value = p.modo_uso || '';
    document.getElementById('editProdEstadoDisp').value = p.estado_disp;
    document.getElementById('editProdExclusivo').checked = Boolean(p.exclusivo_profesional);
    document.getElementById('editProdPublicado').checked = Boolean(p.publicado);
    document.getElementById('stockInicialGroup').style.display = 'none';

    // Compatibilidad por si algún producto viejo solo tenía `biotipo` en singular
    const biotiposGuardados = Array.isArray(p.biotipos_recomendados) && p.biotipos_recomendados.length
      ? p.biotipos_recomendados.map(v => String(v).toLowerCase())
      : (p.biotipo ? [String(p.biotipo).toLowerCase()] : []);

    const condicionesGuardadas = Array.isArray(p.subcategorias_condiciones)
      ? p.subcategorias_condiciones.map(v => String(v).toLowerCase())
      : [];

    form.querySelectorAll('input[name="biotipo"]').forEach(el => {
      el.checked = biotiposGuardados.includes(el.value.toLowerCase());
    });
    form.querySelectorAll('input[name="condicion"]').forEach(el => {
      el.checked = condicionesGuardadas.includes(el.value.toLowerCase());
    });
  } else {
    document.getElementById('prodModalHeading').textContent = 'Nuevo Producto en Catálogo Centralizado';
    document.getElementById('editProdPublicado').checked = true;
    document.getElementById('stockInicialGroup').style.display = 'block';
  }
  document.getElementById('adminProductModal').style.display = 'block';
};

window.closeEditProductModal = () => {
  document.getElementById('adminProductModal').style.display = 'none';
};

window.handleSaveAdminProduct = async function (e) {
  e.preventDefault();
  try {
    const form = document.getElementById('adminProductForm');
    const { biotipos_recomendados, subcategorias_condiciones } = leerPayloadProductoAdmin(form);

    const payload = {
      id: document.getElementById('editProdId').value || undefined,
      codigo_sku: document.getElementById('editProdSku').value.trim(),
      nombre: document.getElementById('editProdNombre').value.trim(),
      categoria_nombre: document.getElementById('editProdCategoria').value.trim().toUpperCase(),
      presentacion: document.getElementById('editProdPresentacion').value.trim(),
      precio_publico: document.getElementById('editProdPrecioPub').value,
      precio_profesional: document.getElementById('editProdPrecioProf').value,
      imagen_principal: document.getElementById('editProdImagen').value.trim(),
      principios_activos: document.getElementById('editProdActivos').value.split(',').map(s => s.trim()).filter(Boolean),
      descripcion: document.getElementById('editProdDesc').value.trim(),
      modo_uso: document.getElementById('editProdUso').value.trim(),
      estado_disp: document.getElementById('editProdEstadoDisp').value,
      exclusivo_profesional: document.getElementById('editProdExclusivo').checked,
      publicado: document.getElementById('editProdPublicado').checked,
      stock_inicial: document.getElementById('editProdStockInicial').value || 0,
      biotipos_recomendados,
      subcategorias_condiciones
    };

    await saveProductToFirestore(payload);
    closeEditProductModal();
    await refreshSessionAndCatalog();
    alert('Producto y precios guardados y sincronizados en toda la plataforma.');
  } catch (err) {
    alert('Error al guardar producto: ' + err.message);
  }
};

window.handleSyncProductsToFirestore = async function () {
  try {
    const res = await syncLocalProductsToFirestore(defaultProductsDatabase);
    await refreshSessionAndCatalog();
    alert(`Sincronizados ${res.total} productos desde ${res.origen} hacia Firestore.`);
  } catch (err) {
    alert('Error al sincronizar a Firestore: ' + err.message);
  }
};

window.openStockAdjustModal = function (productId) {
  const p = state.products.find(x => x.id === productId);
  if (!p) return;
  document.getElementById('stockProdId').value = p.id;
  document.getElementById('stockProdTitle').textContent = `${p.nombre} (Cód. ${p.codigo_sku}) — Stock actual: ${p.stock_actual}`;
  document.getElementById('stockAdjustModal').style.display = 'block';
};

window.closeStockAdjustModal = () => {
  document.getElementById('stockAdjustModal').style.display = 'none';
};

window.handleStockAdjustSubmit = async function (e) {
  e.preventDefault();
  try {
    const tipo = document.getElementById('stockMoveType').value;
    let qty = Math.abs(Number(document.getElementById('stockMoveQty').value));
    if (['egreso', 'danado', 'vencido'].includes(tipo)) qty = -qty;

    await backend.adjustStock({
      producto_id: document.getElementById('stockProdId').value,
      tipo,
      cantidad: qty,
      motivo: document.getElementById('stockMoveReason').value.trim(),
      observaciones: document.getElementById('stockMoveObs').value.trim()
    }, state.profile);

    closeStockAdjustModal();
    await refreshSessionAndCatalog();
    alert('Movimiento de inventario registrado y auditado.');
  } catch (err) {
    alert('Error de inventario: ' + err.message);
  }
};

function renderAdminStockLogs() {
  const tbody = document.getElementById('adminStockLogsTbody');
  tbody.innerHTML = state.adminData.stockLogs.map(m => `
    <tr>
      <td>${formatDateTimeAR(m.creado_en)}</td>
      <td>${escapeAttr(m.productos?.nombre || m.producto_nombre)} (${escapeAttr(m.productos?.codigo_sku || m.codigo_sku)})</td>
      <td><strong>${escapeAttr(m.tipo.toUpperCase())}</strong></td>
      <td style="color:${m.cantidad >= 0 ? '#15803d' : '#b91c1c'}; font-weight:700;">${m.cantidad >= 0 ? '+' + m.cantidad : m.cantidad}</td>
      <td>${m.stock_anterior} → <strong>${m.stock_resultante}</strong></td>
      <td>${escapeAttr(m.motivo)}</td>
    </tr>`).join('') || '<tr><td colspan="6">Sin movimientos registrados aún.</td></tr>';
}

function renderAdminProfRequests() {
  const tbody = document.getElementById('adminProfTbody');
  tbody.innerHTML = state.adminData.profRequests.map(r => {
    const cls = r.estado === 'aprobado' ? 'stock-ok' : (r.estado === 'pendiente' ? 'stock-low' : 'stock-out');
    return `
      <tr>
        <td><strong>${escapeAttr(r.perfiles?.nombre_completo || r.nombre_completo)}</strong><br><small>${escapeAttr(r.perfiles?.email || r.email)}</small></td>
        <td>${escapeAttr(r.especialidad)}<br><small>Mat: <strong>${escapeAttr(r.matricula)}</strong></small></td>
        <td>${escapeAttr(r.perfiles?.ciudad || r.ciudad || 'Olavarría')}</td>
        <td><span class="stock-pill ${cls}">${escapeAttr(r.estado.toUpperCase())}</span></td>
        <td>
          <button type="button" class="btn-table-sm" onclick="resolveProf('${escapeAttr(r.id)}', 'aprobado')">Aprobar</button>
          <button type="button" class="btn-table-sm btn-stock-sm" onclick="resolveProf('${escapeAttr(r.id)}', 'rechazado')">Rechazar</button>
        </td>
      </tr>`;
  }).join('') || '<tr><td colspan="5">No hay solicitudes profesionales registradas.</td></tr>';
}

window.resolveProf = async function (reqId, status) {
  try {
    await backend.resolveProfRequest(reqId, status, `Resuelto por ${state.profile.nombre_completo}`, state.profile);
    await refreshSessionAndCatalog();
    alert(`Solicitud actualizada a: ${status.toUpperCase()}`);
  } catch (err) {
    alert(err.message);
  }
};

function renderAdminOrdersTable() {
  const tbody = document.getElementById('adminOrdersTbody');
  const statuses = ['pendiente', 'confirmado', 'en_preparacion', 'despachado', 'entregado', 'cancelado', 'reembolsado'];
  tbody.innerHTML = state.adminData.orders.map(o => `
    <tr>
      <td><strong>${escapeAttr(o.numero_pedido)}</strong><br><small>${formatDateAR(o.creado_en)}</small></td>
      <td>${escapeAttr(o.comprador_nombre)}<br><small>${escapeAttr(o.comprador_telefono)}</small></td>
      <td><span class="tag">${escapeAttr(o.tipo_comprador.toUpperCase())}</span></td>
      <td><strong>${formatARS(o.importe_total)}</strong></td>
      <td>
        <select onchange="changeOrderStatus('${escapeAttr(o.id)}', this.value)">
          ${statuses.map(st => `<option value="${st}" ${o.estado === st ? 'selected' : ''}>${st.toUpperCase()}</option>`).join('')}
        </select>
      </td>
    </tr>`).join('') || '<tr><td colspan="5">Sin pedidos registrados aún.</td></tr>';
}

window.changeOrderStatus = async function (orderId, status) {
  try {
    await backend.updateOrderStatus(orderId, status, state.profile);
    await refreshSessionAndCatalog();
  } catch (err) {
    alert(err.message);
  }
};

// ============================================================================
// TEST DE BIOTIPO Y FOTOTIPO (FITZPATRICK)
// ============================================================================
window.openQuizModal = () => {
  state.quiz = { step: 1, answers: {} };
  updateQuizStepUI();
  document.getElementById('quizModal').style.display = 'block';
};
window.closeQuizModal = () => { document.getElementById('quizModal').style.display = 'none'; };

window.selectQuizOption = function (qKey, val, cardEl) {
  state.quiz.answers[qKey] = val;
  cardEl.parentElement.querySelectorAll('.option-card').forEach(c => c.classList.remove('selected'));
  cardEl.classList.add('selected');
  document.getElementById('btnQuizNext').disabled = false;
};

window.nextQuizStep = function () {
  if (state.quiz.step < 3) {
    state.quiz.step++;
    updateQuizStepUI();
  } else {
    showQuizResults();
  }
};

window.prevQuizStep = function () {
  if (state.quiz.step > 1) {
    state.quiz.step--;
    updateQuizStepUI();
  }
};

function updateQuizStepUI() {
  for (let i = 1; i <= 3; i++) {
    document.getElementById(`quizStep${i}`).classList.toggle('active', state.quiz.step === i);
  }
  document.getElementById('quizResultStep').classList.remove('active');
  document.getElementById('progressBar').style.width = `${state.quiz.step * 33}%`;
  document.getElementById('btnQuizPrev').style.display = state.quiz.step > 1 ? 'inline-block' : 'none';
  const nextBtn = document.getElementById('btnQuizNext');
  nextBtn.style.display = 'inline-block';
  nextBtn.disabled = !state.quiz.answers[`q${state.quiz.step}`];
  nextBtn.innerHTML = state.quiz.step === 3
    ? 'Ver Diagnóstico <i class="fa-solid fa-sparkles"></i>'
    : 'Siguiente <i class="fa-solid fa-arrow-right"></i>';
}

function showQuizResults() {
  for (let i = 1; i <= 3; i++) {
    document.getElementById(`quizStep${i}`).classList.remove('active');
  }
  document.getElementById('quizResultStep').classList.add('active');
  document.getElementById('progressBar').style.width = '100%';
  document.getElementById('btnQuizNext').style.display = 'none';

  const bio = (state.quiz.answers.q1 || 'mixto').toLowerCase();
  const goal = (state.quiz.answers.q2 || 'antiage').toLowerCase();
  const foto = (state.quiz.answers.q3 || 'fototipo2').toLowerCase();

  const bioNames = {
    seco: 'Piel Seca / Alípica',
    graso: 'Piel Grasa / Seborreica',
    mixto: 'Piel Mixta',
    sensible: 'Piel Sensible / Rosácea'
  };
  const fotoNames = {
    fototipo1: 'Fototipo I (Muy Clara)',
    fototipo2: 'Fototipo II (Clara)',
    fototipo3: 'Fototipo III (Intermedia)'
  };

  document.getElementById('resBiotipo').textContent = bioNames[bio] || bio;
  document.getElementById('resFototipo').textContent = fotoNames[foto] || foto;

  const canSeeProfOnly = isApprovedProfessional();
  const goalKeywords = {
    antiage: ['hialur', 'péptid', 'ghk', 'dmae', 'retin', 'tensor', 'anti age', 'colágeno'],
    manchas: ['vitamina c', 'despigment', 'mandélic', 'azelaic', 'niacinamid', 'arbutin'],
    acne: ['salicílic', 'azelaic', 'sebo', 'acné', 'centella', 'descongest']
  };
  const keywords = goalKeywords[goal] || [];

  const scored = state.products
    .filter(p => p.publicado && (canSeeProfOnly || !p.exclusivo_profesional))
    .map(p => {
      const cat = (p.categoria_nombre || '').toUpperCase();
      const biotipos = (p.biotipos || []).map(b => String(b).toLowerCase());
      const haystack = `${p.nombre} ${cat} ${p.descripcion || ''} ${(p.principios_activos || []).join(' ')}`.toLowerCase();

      let score = 0;
      if (biotipos.includes(bio)) score += 5;
      if (keywords.some(k => haystack.includes(k))) score += 4;
      if (foto === 'fototipo1' && (cat.includes('PROTECCION') || cat.includes('DESCONGEST'))) score += 3;
      if (p.estado_disp === 'disponible' || p.stock_disponible > 0) score += 2;

      return { p, score, cat };
    })
    .filter(item => item.score > 0)
    .sort((a, b) => b.score - a.score);

  const picked = [];
  const usedIds = new Set();
  const stageMatchers = [
    c => c.includes('HIGIENE') || c.includes('SPLASH'),
    c => c.includes('VITAMINA') || c.includes('HIALUR') || c.includes('ACIDO') || c.includes('RETINAL') || c.includes('AZELAIC') || c.includes('ACTIVOS'),
    c => c.includes('HIDRAT') || c.includes('CREMA') || c.includes('MASCARA') || c.includes('TENSOR'),
    c => c.includes('PROTECCION') || c.includes('SOLAR')
  ];

  for (const matchStage of stageMatchers) {
    const found = scored.find(item => !usedIds.has(item.p.id) && matchStage(item.cat));
    if (found) {
      picked.push(found.p);
      usedIds.add(found.p.id);
    }
  }

  for (const item of scored) {
    if (picked.length >= 4) break;
    if (!usedIds.has(item.p.id)) {
      picked.push(item.p);
      usedIds.add(item.p.id);
    }
  }

  const grid = document.getElementById('quizRecommendedGrid');
  grid.innerHTML = picked.map(p => {
    const fallback = getFallbackProductImage(p.nombre, p.categoria_nombre);
    const imgSrc = normalizarImagenProducto(p.imagen_principal, fallback);
    return `
      <div class="product-card" style="padding:12px;">
        <div class="product-img" style="height:140px; margin-bottom:8px;" onclick="openProductDetail('${escapeAttr(p.id)}'); closeQuizModal();">
          <img src="${escapeAttr(imgSrc)}" data-fallback="${escapeAttr(fallback)}" alt="${escapeAttr(p.nombre)}" loading="lazy" decoding="async">
        </div>
        <small class="product-cat">${escapeAttr(p.categoria_nombre)}</small>
        <h5 style="font-size:1rem; margin:4px 0;">${escapeAttr(p.nombre)}</h5>
        <p style="font-size:0.76rem; color:#555;">${escapeAttr(p.presentacion || '')}</p>
        <button type="button" class="btn-add-cart" style="margin-top:8px;" onclick="addToCart('${escapeAttr(p.id)}'); closeQuizModal();">Agregar</button>
      </div>`;
  }).join('');

  attachImageFallback(grid);
}