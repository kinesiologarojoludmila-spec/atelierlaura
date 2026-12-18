-- ============================================================================
-- ATELIER LAURA - DISTRIBUIDORA OFICIAL ZINE LABORATORIOS
-- ESQUEMA DE BASE DE DATOS POSTGRESQL / SUPABASE + SEGURIDAD RLS + RPC ATÓMICOS
-- ============================================================================

-- Extensiones necesarias
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ----------------------------------------------------------------------------
-- 1. ROLES, PERFILES Y VALIDACIÓN PROFESIONAL
-- ----------------------------------------------------------------------------
CREATE TYPE rol_usuario AS ENUM ('cliente', 'profesional', 'distribuidora', 'administrador');
CREATE TYPE estado_profesional AS ENUM ('no_aplica', 'pendiente', 'aprobado', 'rechazado', 'suspendido');
CREATE TYPE estado_disponibilidad AS ENUM (
  'disponible',
  'ultimas_unidades',
  'sin_stock',
  'proximamente',
  'discontinuado',
  'no_publicado'
);
CREATE TYPE tipo_movimiento_stock AS ENUM (
  'stock_inicial',
  'ingreso',
  'egreso',
  'venta_reservada',
  'venta_confirmada',
  'cancelacion_devolucion',
  'danado',
  'vencido',
  'ajuste_inventario'
);
CREATE TYPE estado_pedido AS ENUM (
  'pendiente',
  'confirmado',
  'en_preparacion',
  'despachado',
  'entregado',
  'cancelado',
  'reembolsado'
);

CREATE TABLE public.perfiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT UNIQUE NOT NULL,
  nombre_completo TEXT NOT NULL,
  telefono TEXT,
  ciudad TEXT DEFAULT 'Olavarría',
  rol rol_usuario NOT NULL DEFAULT 'cliente',
  estado_prof estado_profesional NOT NULL DEFAULT 'no_aplica',
  activo BOOLEAN NOT NULL DEFAULT TRUE,
  creado_en TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  actualizado_en TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE public.solicitudes_profesionales (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  usuario_id UUID NOT NULL REFERENCES public.perfiles(id) ON DELETE CASCADE,
  especialidad TEXT NOT NULL,
  matricula TEXT NOT NULL,
  institucion_emisor TEXT,
  documentacion_url TEXT,
  observaciones_solicitante TEXT,
  estado estado_profesional NOT NULL DEFAULT 'pendiente',
  motivo_resolucion TEXT,
  revisado_por UUID REFERENCES public.perfiles(id),
  fecha_solicitud TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  fecha_resolucion TIMESTAMPTZ,
  UNIQUE(usuario_id)
);

-- Trigger automático al registrar usuario en Supabase Auth
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  INSERT INTO public.perfiles (id, email, nombre_completo, rol, estado_prof)
  VALUES (
    NEW.id,
    NEW.email,
    COALESCE(NEW.raw_user_meta_data->>'nombre_completo', split_part(NEW.email, '@', 1)),
    'cliente',
    'no_aplica'
  );
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- ----------------------------------------------------------------------------
-- 2. CATÁLOGO CENTRALIZADO ÚNICO (PRODUCTOS, PRECIOS SEPARADOS, INVENTARIO)
-- ----------------------------------------------------------------------------
CREATE TABLE public.categorias (
  id SERIAL PRIMARY KEY,
  slug TEXT UNIQUE NOT NULL,
  nombre TEXT UNIQUE NOT NULL,
  grupo_menu TEXT NOT NULL DEFAULT 'Cuidado & Necesidades',
  orden INT NOT NULL DEFAULT 0,
  activa BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE public.productos (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  codigo_sku TEXT UNIQUE NOT NULL,
  nombre TEXT NOT NULL,
  categoria_id INT REFERENCES public.categorias(id) ON DELETE SET NULL,
  categoria_nombre TEXT NOT NULL,
  marca TEXT NOT NULL DEFAULT 'ZINÉ Laboratorios',
  presentacion TEXT NOT NULL,
  variantes JSONB NOT NULL DEFAULT '[]'::jsonb,
  descripcion TEXT NOT NULL,
  modo_uso TEXT,
  principios_activos TEXT[] NOT NULL DEFAULT '{}',
  biotipos TEXT[] NOT NULL DEFAULT '{}',
  imagen_principal TEXT,
  imagenes_galeria TEXT[] NOT NULL DEFAULT '{}',
  exclusivo_profesional BOOLEAN NOT NULL DEFAULT FALSE,
  destacado BOOLEAN NOT NULL DEFAULT FALSE,
  publicado BOOLEAN NOT NULL DEFAULT TRUE,
  estado_disp estado_disponibilidad NOT NULL DEFAULT 'disponible',
  preventa_habilitada BOOLEAN NOT NULL DEFAULT FALSE,
  orden_catalogo INT NOT NULL DEFAULT 100,
  creado_en TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  actualizado_en TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_productos_categoria ON public.productos(categoria_nombre);
CREATE INDEX idx_productos_publicado ON public.productos(publicado, exclusivo_profesional);
CREATE INDEX idx_productos_sku ON public.productos(codigo_sku);

-- Tabla separada de precios para proteger tarifas profesionales a nivel de RLS
CREATE TABLE public.precios_productos (
  producto_id UUID PRIMARY KEY REFERENCES public.productos(id) ON DELETE CASCADE,
  precio_publico NUMERIC(12,2) CHECK (precio_publico IS NULL OR precio_publico >= 0),
  precio_profesional NUMERIC(12,2) NOT NULL CHECK (precio_profesional >= 0),
  precio_promocional_publico NUMERIC(12,2) CHECK (precio_promocional_publico IS NULL OR precio_promocional_publico >= 0),
  precio_promocional_prof NUMERIC(12,2) CHECK (precio_promocional_prof IS NULL OR precio_promocional_prof >= 0),
  promo_vigente_hasta TIMESTAMPTZ,
  actualizado_por UUID REFERENCES public.perfiles(id),
  actualizado_en TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Inventario centralizado
CREATE TABLE public.inventario (
  producto_id UUID PRIMARY KEY REFERENCES public.productos(id) ON DELETE CASCADE,
  stock_actual INT NOT NULL DEFAULT 0 CHECK (stock_actual >= 0),
  stock_reservado INT NOT NULL DEFAULT 0 CHECK (stock_reservado >= 0),
  stock_minimo_alerta INT NOT NULL DEFAULT 5 CHECK (stock_minimo_alerta >= 0),
  actualizado_en TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Historial inmutable de movimientos de inventario
CREATE TABLE public.movimientos_stock (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  producto_id UUID NOT NULL REFERENCES public.productos(id) ON DELETE RESTRICT,
  tipo tipo_movimiento_stock NOT NULL,
  cantidad INT NOT NULL, -- Positivo para ingresos, negativo para egresos
  stock_anterior INT NOT NULL,
  stock_resultante INT NOT NULL,
  usuario_id UUID REFERENCES public.perfiles(id),
  motivo TEXT NOT NULL,
  observaciones TEXT,
  referencia_pedido_id UUID,
  creado_en TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_movimientos_producto ON public.movimientos_stock(producto_id, creado_en DESC);

-- ----------------------------------------------------------------------------
-- 3. PEDIDOS Y DETALLE HISTÓRICO DE VENTAS
-- ----------------------------------------------------------------------------
CREATE SEQUENCE public.seq_numero_pedido START 1001;

CREATE TABLE public.pedidos (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  numero_pedido TEXT UNIQUE NOT NULL DEFAULT ('AL-' || LPAD(nextval('public.seq_numero_pedido')::TEXT, 6, '0')),
  usuario_id UUID REFERENCES public.perfiles(id) ON DELETE SET NULL,
  tipo_comprador rol_usuario NOT NULL,
  comprador_nombre TEXT NOT NULL,
  comprador_email TEXT NOT NULL,
  comprador_telefono TEXT NOT NULL,
  zona_envio TEXT NOT NULL DEFAULT 'olavarria',
  transporte TEXT NOT NULL DEFAULT 'Via Cargo',
  direccion_entrega TEXT,
  subtotal NUMERIC(12,2) NOT NULL CHECK (subtotal >= 0),
  descuento_total NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (descuento_total >= 0),
  costo_envio NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (costo_envio >= 0),
  importe_total NUMERIC(12,2) NOT NULL CHECK (importe_total >= 0),
  estado estado_pedido NOT NULL DEFAULT 'pendiente',
  medio_pago TEXT NOT NULL DEFAULT 'Transferencia / Acordar por WhatsApp',
  notas_cliente TEXT,
  notas_internas TEXT,
  creado_en TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  actualizado_en TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE public.detalle_pedidos (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  pedido_id UUID NOT NULL REFERENCES public.pedidos(id) ON DELETE CASCADE,
  producto_id UUID NOT NULL REFERENCES public.productos(id) ON DELETE RESTRICT,
  codigo_sku_historico TEXT NOT NULL,
  nombre_producto_historico TEXT NOT NULL,
  presentacion_historico TEXT NOT NULL,
  cantidad INT NOT NULL CHECK (cantidad > 0),
  precio_unitario_historico NUMERIC(12,2) NOT NULL CHECK (precio_unitario_historico >= 0),
  subtotal_linea NUMERIC(12,2) NOT NULL CHECK (subtotal_linea >= 0)
);

-- ----------------------------------------------------------------------------
-- 4. AUDITORÍA ADMINISTRATIVA Y CONFIGURACIÓN
-- ----------------------------------------------------------------------------
CREATE TABLE public.auditoria (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  usuario_id UUID REFERENCES public.perfiles(id),
  accion TEXT NOT NULL,
  entidad TEXT NOT NULL,
  entidad_id TEXT,
  datos_anteriores JSONB,
  datos_nuevos JSONB,
  creado_en TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE public.configuracion_tienda (
  clave TEXT PRIMARY KEY,
  valor TEXT NOT NULL,
  descripcion TEXT,
  actualizado_en TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO public.configuracion_tienda (clave, valor, descripcion) VALUES
  ('whatsapp_distribuidora', '5492284000000', 'Teléfono oficial WhatsApp de Atelier Laura'),
  ('envio_gratis_olavarria', '50000', 'Monto mínimo en ARS para envío gratis en Olavarría'),
  ('envio_gratis_pais', '300000', 'Monto mínimo en ARS para envío gratis al resto del país')
ON CONFLICT (clave) DO NOTHING;

-- ----------------------------------------------------------------------------
-- 5. FUNCIONES AUXILIARES DE AUTORIZACIÓN (SECURITY DEFINER)
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.es_admin_o_distribuidora()
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.perfiles
    WHERE id = auth.uid()
      AND activo = TRUE
      AND rol IN ('distribuidora', 'administrador')
  );
$$;

CREATE OR REPLACE FUNCTION public.es_profesional_aprobado()
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.perfiles
    WHERE id = auth.uid()
      AND activo = TRUE
      AND (
        rol IN ('distribuidora', 'administrador')
        OR (rol = 'profesional' AND estado_prof = 'aprobado')
      )
  );
$$;

-- ----------------------------------------------------------------------------
-- 6. ROW LEVEL SECURITY (RLS) - PROTECCIÓN ESTRICTA EN BASE DE DATOS
-- ----------------------------------------------------------------------------
ALTER TABLE public.perfiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.solicitudes_profesionales ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.categorias ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.productos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.precios_productos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.inventario ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.movimientos_stock ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pedidos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.detalle_pedidos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.auditoria ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.configuracion_tienda ENABLE ROW LEVEL SECURITY;

-- PERFILES: Cada usuario ve su perfil; admin/distribuidora ven todos.
-- Nadie puede auto-promoverse de rol desde el cliente.
CREATE POLICY "Ver propio perfil o admin" ON public.perfiles
  FOR SELECT USING (id = auth.uid() OR public.es_admin_o_distribuidora());

CREATE POLICY "Actualizar datos basicos propios sin cambiar rol" ON public.perfiles
  FOR UPDATE USING (id = auth.uid())
  WITH CHECK (
    id = auth.uid()
    AND rol = (SELECT p.rol FROM public.perfiles p WHERE p.id = auth.uid())
    AND estado_prof = (SELECT p.estado_prof FROM public.perfiles p WHERE p.id = auth.uid())
  );

CREATE POLICY "Admin gestiona perfiles" ON public.perfiles
  FOR ALL USING (public.es_admin_o_distribuidora());

-- SOLICITUDES PROFESIONALES
CREATE POLICY "Usuario ve o crea su solicitud profesional" ON public.solicitudes_profesionales
  FOR SELECT USING (usuario_id = auth.uid() OR public.es_admin_o_distribuidora());

CREATE POLICY "Usuario envia solicitud profesional" ON public.solicitudes_profesionales
  FOR INSERT WITH CHECK (usuario_id = auth.uid() AND estado = 'pendiente');

CREATE POLICY "Admin aprueba o rechaza solicitudes" ON public.solicitudes_profesionales
  FOR ALL USING (public.es_admin_o_distribuidora());

-- CATEGORIAS Y CONFIGURACIÓN PÚBLICA
CREATE POLICY "Lectura publica categorias" ON public.categorias
  FOR SELECT USING (activa = TRUE OR public.es_admin_o_distribuidora());
CREATE POLICY "Admin gestiona categorias" ON public.categorias
  FOR ALL USING (public.es_admin_o_distribuidora());

CREATE POLICY "Lectura publica configuracion" ON public.configuracion_tienda
  FOR SELECT USING (TRUE);
CREATE POLICY "Admin edita configuracion" ON public.configuracion_tienda
  FOR ALL USING (public.es_admin_o_distribuidora());

-- PRODUCTOS:
-- Visitantes/Clientes: solo publicados y NO exclusivos profesionales.
-- Profesionales aprobados: todos los publicados (incluyendo gabinete).
-- Distribuidora/Admin: todos (incluso no publicados).
CREATE POLICY "Lectura de productos segun rol" ON public.productos
  FOR SELECT USING (
    public.es_admin_o_distribuidora()
    OR (
      publicado = TRUE
      AND (exclusivo_profesional = FALSE OR public.es_profesional_aprobado())
    )
  );

CREATE POLICY "Solo distribuidora modifica productos" ON public.productos
  FOR ALL USING (public.es_admin_o_distribuidora());

-- PRECIOS:
-- REGLA CRÍTICA: La tabla precios_productos NO permite SELECT directo a visitantes ni clientes
-- para evitar que lean precio_profesional vía API REST.
-- Se expone precio_publico mediante una vista segura `catalogo_publico_view`.
CREATE POLICY "Solo profesionales aprobados y admin leen tabla precios" ON public.precios_productos
  FOR SELECT USING (public.es_profesional_aprobado());

CREATE POLICY "Solo distribuidora modifica precios" ON public.precios_productos
  FOR ALL USING (public.es_admin_o_distribuidora());

-- VISTA SEGURA PARA VISITANTES Y CLIENTES (Oculta físicamente precio_profesional)
CREATE OR REPLACE VIEW public.catalogo_publico_view AS
SELECT
  p.id,
  p.codigo_sku,
  p.nombre,
  p.categoria_nombre,
  p.marca,
  p.presentacion,
  p.variantes,
  p.descripcion,
  p.modo_uso,
  p.principios_activos,
  p.biotipos,
  p.imagen_principal,
  p.imagenes_galeria,
  p.exclusivo_profesional,
  p.destacado,
  p.estado_disp,
  p.preventa_habilitada,
  p.orden_catalogo,
  CASE
    WHEN pr.precio_promocional_publico IS NOT NULL
      AND (pr.promo_vigente_hasta IS NULL OR pr.promo_vigente_hasta > NOW())
    THEN pr.precio_promocional_publico
    ELSE pr.precio_publico
  END AS precio_publico,
  pr.precio_publico AS precio_lista_publico,
  (i.stock_actual - i.stock_reservado) AS stock_disponible
FROM public.productos p
JOIN public.precios_productos pr ON pr.producto_id = p.id
LEFT JOIN public.inventario i ON i.producto_id = p.id
WHERE p.publicado = TRUE
  AND p.exclusivo_profesional = FALSE
  AND pr.precio_publico IS NOT NULL;

GRANT SELECT ON public.catalogo_publico_view TO anon, authenticated;

-- INVENTARIO Y MOVIMIENTOS
CREATE POLICY "Lectura disponibilidad inventario" ON public.inventario
  FOR SELECT USING (TRUE);
CREATE POLICY "Solo distribuidora modifica inventario" ON public.inventario
  FOR ALL USING (public.es_admin_o_distribuidora());

CREATE POLICY "Solo distribuidora ve movimientos stock" ON public.movimientos_stock
  FOR SELECT USING (public.es_admin_o_distribuidora());
CREATE POLICY "Solo distribuidora inserta movimientos stock" ON public.movimientos_stock
  FOR INSERT WITH CHECK (public.es_admin_o_distribuidora());

-- PEDIDOS Y DETALLES
CREATE POLICY "Usuario ve sus pedidos y admin todos" ON public.pedidos
  FOR SELECT USING (usuario_id = auth.uid() OR public.es_admin_o_distribuidora());
CREATE POLICY "Admin actualiza pedidos" ON public.pedidos
  FOR UPDATE USING (public.es_admin_o_distribuidora());

CREATE POLICY "Usuario ve detalle de sus pedidos" ON public.detalle_pedidos
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM public.pedidos ped
      WHERE ped.id = pedido_id
        AND (ped.usuario_id = auth.uid() OR public.es_admin_o_distribuidora())
    )
  );

-- AUDITORÍA
CREATE POLICY "Solo admin lee auditoria" ON public.auditoria
  FOR SELECT USING (public.es_admin_o_distribuidora());

-- ----------------------------------------------------------------------------
-- 7. PROCEDIMIENTOS TRANSACCIONALES EN SERVIDOR (RPC)
-- ----------------------------------------------------------------------------

-- A) Aprobar / Rechazar solicitud profesional de forma segura y auditada
CREATE OR REPLACE FUNCTION public.resolver_solicitud_profesional(
  p_solicitud_id UUID,
  p_nuevo_estado estado_profesional,
  p_motivo TEXT DEFAULT NULL
)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_usuario_id UUID;
  v_rol_nuevo rol_usuario;
BEGIN
  IF NOT public.es_admin_o_distribuidora() THEN
    RAISE EXCEPTION 'Acceso denegado: se requiere rol Distribuidora o Administrador';
  END IF;

  SELECT usuario_id INTO v_usuario_id
  FROM public.solicitudes_profesionales
  WHERE id = p_solicitud_id FOR UPDATE;

  IF v_usuario_id IS NULL THEN
    RAISE EXCEPTION 'Solicitud profesional no encontrada';
  END IF;

  v_rol_nuevo := CASE WHEN p_nuevo_estado = 'aprobado' THEN 'profesional'::rol_usuario ELSE 'cliente'::rol_usuario END;

  UPDATE public.solicitudes_profesionales
  SET estado = p_nuevo_estado,
      motivo_resolucion = p_motivo,
      revisado_por = auth.uid(),
      fecha_resolucion = NOW()
  WHERE id = p_solicitud_id;

  UPDATE public.perfiles
  SET rol = v_rol_nuevo,
      estado_prof = p_nuevo_estado,
      actualizado_en = NOW()
  WHERE id = v_usuario_id;

  INSERT INTO public.auditoria (usuario_id, accion, entidad, entidad_id, datos_nuevos)
  VALUES (auth.uid(), 'RESOLVER_PROFESIONAL', 'solicitudes_profesionales', p_solicitud_id::TEXT,
          jsonb_build_object('usuario_id', v_usuario_id, 'estado', p_nuevo_estado, 'motivo', p_motivo));
END;
$$;

-- B) Registrar movimiento de stock con bloqueo transaccional y actualización automática de disponibilidad
CREATE OR REPLACE FUNCTION public.registrar_movimiento_stock(
  p_producto_id UUID,
  p_tipo tipo_movimiento_stock,
  p_cantidad INT,
  p_motivo TEXT,
  p_observaciones TEXT DEFAULT NULL
)
RETURNS INT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_stock_ant INT;
  v_stock_nuevo INT;
  v_minimo INT;
BEGIN
  IF NOT public.es_admin_o_distribuidora() THEN
    RAISE EXCEPTION 'Acceso denegado';
  END IF;

  SELECT stock_actual, stock_minimo_alerta
  INTO v_stock_ant, v_minimo
  FROM public.inventario
  WHERE producto_id = p_producto_id
  FOR UPDATE;

  IF v_stock_ant IS NULL THEN
    INSERT INTO public.inventario (producto_id, stock_actual) VALUES (p_producto_id, 0);
    v_stock_ant := 0;
    v_minimo := 5;
  END IF;

  v_stock_nuevo := v_stock_ant + p_cantidad;
  IF v_stock_nuevo < 0 THEN
    RAISE EXCEPTION 'Stock insuficiente para realizar el egreso (actual: %, delta: %)', v_stock_ant, p_cantidad;
  END IF;

  UPDATE public.inventario
  SET stock_actual = v_stock_nuevo,
      actualizado_en = NOW()
  WHERE producto_id = p_producto_id;

  INSERT INTO public.movimientos_stock (
    producto_id, tipo, cantidad, stock_anterior, stock_resultante, usuario_id, motivo, observaciones
  ) VALUES (
    p_producto_id, p_tipo, p_cantidad, v_stock_ant, v_stock_nuevo, auth.uid(), p_motivo, p_observaciones
  );

  -- Sincronizar automáticamente estado de disponibilidad del catálogo centralizado
  UPDATE public.productos
  SET estado_disp = CASE
        WHEN estado_disp IN ('discontinuado', 'no_publicado') THEN estado_disp
        WHEN v_stock_nuevo = 0 THEN 'sin_stock'::estado_disponibilidad
        WHEN v_stock_nuevo <= v_minimo THEN 'ultimas_unidades'::estado_disponibilidad
        ELSE 'disponible'::estado_disponibilidad
      END,
      actualizado_en = NOW()
  WHERE id = p_producto_id;

  RETURN v_stock_nuevo;
END;
$$;

-- C) Checkout Atómico Seguro:
-- Ignora precios enviados desde el navegador; calcula precios desde BD según rol real,
-- valida disponibilidad, bloquea inventario (FOR UPDATE) y congela precios históricos.
CREATE OR REPLACE FUNCTION public.crear_pedido_seguro(
  p_comprador_nombre TEXT,
  p_comprador_email TEXT,
  p_comprador_telefono TEXT,
  p_zona_envio TEXT,
  p_transporte TEXT,
  p_direccion_entrega TEXT,
  p_medio_pago TEXT,
  p_notas_cliente TEXT,
  p_items JSONB -- Array de { "producto_id": "uuid", "cantidad": 2 }
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_es_prof BOOLEAN;
  v_rol_comprador rol_usuario;
  v_pedido_id UUID;
  v_num_pedido TEXT;
  v_subtotal NUMERIC(12,2) := 0;
  v_item JSONB;
  v_prod RECORD;
  v_precio_aplicado NUMERIC(12,2);
  v_disp INT;
  v_cant INT;
BEGIN
  IF p_items IS NULL OR jsonb_array_length(p_items) = 0 THEN
    RAISE EXCEPTION 'El carrito está vacío';
  END IF;

  v_es_prof := public.es_profesional_aprobado();
  IF auth.uid() IS NULL THEN
    v_rol_comprador := 'cliente';
  ELSIF v_es_prof THEN
    v_rol_comprador := 'profesional';
  ELSE
    v_rol_comprador := 'cliente';
  END IF;

  INSERT INTO public.pedidos (
    usuario_id, tipo_comprador, comprador_nombre, comprador_email, comprador_telefono,
    zona_envio, transporte, direccion_entrega, subtotal, importe_total, medio_pago, notas_cliente
  ) VALUES (
    auth.uid(), v_rol_comprador, p_comprador_nombre, p_comprador_email, p_comprador_telefono,
    p_zona_envio, p_transporte, p_direccion_entrega, 0, 0, p_medio_pago, p_notas_cliente
  )
  RETURNING id, numero_pedido INTO v_pedido_id, v_num_pedido;

  FOR v_item IN SELECT * FROM jsonb_array_elements(p_items)
  LOOP
    v_cant := (v_item->>'cantidad')::INT;
    IF v_cant <= 0 THEN
      RAISE EXCEPTION 'Cantidad inválida en el pedido';
    END IF;

    SELECT
      p.id, p.codigo_sku, p.nombre, p.presentacion, p.publicado, p.exclusivo_profesional,
      p.estado_disp, p.preventa_habilitada,
      pr.precio_publico, pr.precio_profesional, pr.precio_promocional_publico, pr.precio_promocional_prof, pr.promo_vigente_hasta,
      i.stock_actual, i.stock_reservado, i.stock_minimo_alerta
    INTO v_prod
    FROM public.productos p
    JOIN public.precios_productos pr ON pr.producto_id = p.id
    JOIN public.inventario i ON i.producto_id = p.id
    WHERE p.id = (v_item->>'producto_id')::UUID
    FOR UPDATE OF i;

    IF v_prod.id IS NULL OR v_prod.publicado = FALSE THEN
      RAISE EXCEPTION 'Producto no disponible para la venta';
    END IF;

    IF v_prod.exclusivo_profesional = TRUE AND NOT v_es_prof THEN
      RAISE EXCEPTION 'El producto % es de uso exclusivo profesional', v_prod.nombre;
    END IF;

    v_disp := v_prod.stock_actual - v_prod.stock_reservado;
    IF v_disp < v_cant AND v_prod.preventa_habilitada = FALSE THEN
      RAISE EXCEPTION 'Stock insuficiente para % (disponible: %)', v_prod.nombre, v_disp;
    END IF;

    -- Determinación estricta de precio en servidor
    IF v_es_prof THEN
      v_precio_aplicado := COALESCE(
        CASE WHEN v_prod.promo_vigente_hasta IS NULL OR v_prod.promo_vigente_hasta > NOW()
             THEN v_prod.precio_promocional_prof ELSE NULL END,
        v_prod.precio_profesional
      );
    ELSE
      IF v_prod.precio_publico IS NULL THEN
        RAISE EXCEPTION 'Producto sin tarifa pública habilitada';
      END IF;
      v_precio_aplicado := COALESCE(
        CASE WHEN v_prod.promo_vigente_hasta IS NULL OR v_prod.promo_vigente_hasta > NOW()
             THEN v_prod.precio_promocional_publico ELSE NULL END,
        v_prod.precio_publico
      );
    END IF;

    INSERT INTO public.detalle_pedidos (
      pedido_id, producto_id, codigo_sku_historico, nombre_producto_historico,
      presentacion_historico, cantidad, precio_unitario_historico, subtotal_linea
    ) VALUES (
      v_pedido_id, v_prod.id, v_prod.codigo_sku, v_prod.nombre,
      v_prod.presentacion, v_cant, v_precio_aplicado, (v_precio_aplicado * v_cant)
    );

    -- Descuento transaccional de stock y movimiento auditado
    UPDATE public.inventario
    SET stock_actual = GREATEST(0, stock_actual - v_cant),
        actualizado_en = NOW()
    WHERE producto_id = v_prod.id;

    INSERT INTO public.movimientos_stock (
      producto_id, tipo, cantidad, stock_anterior, stock_resultante,
      usuario_id, motivo, referencia_pedido_id
    ) VALUES (
      v_prod.id, 'venta_confirmada', -v_cant, v_prod.stock_actual,
      GREATEST(0, v_prod.stock_actual - v_cant), auth.uid(),
      'Pedido ' || v_num_pedido, v_pedido_id
    );

    UPDATE public.productos
    SET estado_disp = CASE
          WHEN GREATEST(0, v_prod.stock_actual - v_cant) = 0 THEN 'sin_stock'::estado_disponibilidad
          WHEN GREATEST(0, v_prod.stock_actual - v_cant) <= v_prod.stock_minimo_alerta THEN 'ultimas_unidades'::estado_disponibilidad
          ELSE 'disponible'::estado_disponibilidad
        END,
        actualizado_en = NOW()
    WHERE id = v_prod.id;

    v_subtotal := v_subtotal + (v_precio_aplicado * v_cant);
  END LOOP;

  UPDATE public.pedidos
  SET subtotal = v_subtotal,
      importe_total = v_subtotal,
      actualizado_en = NOW()
  WHERE id = v_pedido_id;

  RETURN jsonb_build_object(
    'pedido_id', v_pedido_id,
    'numero_pedido', v_num_pedido,
    'subtotal', v_subtotal,
    'tipo_comprador', v_rol_comprador
  );
END;
$$;

GRANT EXECUTE ON FUNCTION public.crear_pedido_seguro TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.registrar_movimiento_stock TO authenticated;
GRANT EXECUTE ON FUNCTION public.resolver_solicitud_profesional TO authenticated;
