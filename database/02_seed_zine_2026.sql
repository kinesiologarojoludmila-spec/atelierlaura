-- ============================================================================
-- SEMILLA INICIAL DEL CATÁLOGO CENTRALIZADO ZINÉ LABORATORIOS (2026)
-- ============================================================================
DO $$
DECLARE v_prod_id UUID;
BEGIN

  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9810', 'Emulsión de Limpieza No Lipídica', 'HIGIENE', '120 ml', 'Emulsión liviana para higiene de todo tipo de piel, inclusive sensibles. Desmaquilla productos waterproof sin irritar.', 'Domicilio: Colocar sobre piel seca, emulsionar con dedos humedecidos y enjuagar. Gabinete: Ideal para desmaquillado o mezclada con Polvo Abrasivo.',
    ARRAY['Betaína','Tensioactivo Anfótero']::TEXT[], ARRAY['seco','sensible','mixto','madura']::TEXT[], 'img/productos/9810.png', FALSE, TRUE, 1
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 30800, 15600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9990', 'Emulsión de Limpieza No Lipídica (Prof.)', 'HIGIENE', '300 ml', 'Presentación exclusiva profesional de emulsión liviana desmaquillante e higienizante para todo biotipo cutáneo.', 'Uso en gabinete: Paso de higiene superficial y desmaquillado. Puede combinarse con Polvo Abrasivo en pieles secas.',
    ARRAY['Betaína','Tensioactivo Anfótero']::TEXT[], ARRAY['seco','sensible','mixto','madura']::TEXT[], 'img/productos/9990.png', TRUE, TRUE, 2
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 27300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9961', 'Agua Micelar Skin Sensitive', 'HIGIENE', '120 ml', 'Micelas que atrapan impurezas y restos de maquillaje. Limpia, desmaquilla y humecta sin necesidad de enjuague. Vegano, Sin T.A.C.C.', 'Domicilio y Gabinete: Embeber un algodón y deslizar suavemente sobre piel seca hasta retirar impurezas. No requiere enjuague.',
    ARRAY['Betaína','Siliconas Solubles']::TEXT[], ARRAY['sensible','seco','mixto','graso']::TEXT[], 'img/productos/9961.png', FALSE, TRUE, 3
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 27200, 13700)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9962', 'Agua Micelar Skin Sensitive (Prof.)', 'HIGIENE', '350 ml', 'Envase rendimiento profesional. Higiene fresca y suavizante para pieles sensibles sin enjuague.', 'Uso en gabinete: Paso de desmaquillado e higiene superficial con algodones embebidos.',
    ARRAY['Betaína','Siliconas Solubles']::TEXT[], ARRAY['sensible','seco','mixto','graso']::TEXT[], 'img/productos/9962.png', TRUE, TRUE, 4
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 24800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '95011', 'Gel Espuma de Tilo', 'HIGIENE', '340 ml', 'Gel espumígeno de pH 5,5 igual al de la piel. Retira productos siliconados sin agredir. Apto uso facial, corporal y capilar.', 'Domicilio: Aplicar como jabón líquido diario y enjuagar. Gabinete: Maniobrar sobre piel seca de 30 seg a 1 min y enjuagar.',
    ARRAY['Betaína','LSS']::TEXT[], ARRAY['graso','mixto','seco','sensible']::TEXT[], 'img/productos/95011.png', FALSE, TRUE, 5
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 32000, 17400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9501', 'Gel Espuma Manzanas Verdes', 'HIGIENE', '340 ml', 'Gel espumígeno de pH fisiológico 5,5 con fresco aroma a manzanas verdes. Buen poder detersivo no agresivo.', 'Domicilio y Gabinete: Aplicar en rostro, cuerpo o cuero cabelludo, masajear y enjuagar con abundante agua.',
    ARRAY['Betaína','LSS']::TEXT[], ARRAY['graso','mixto','seco','sensible']::TEXT[], 'img/productos/9501.png', FALSE, TRUE, 6
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 32000, 17400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10071', 'Gel Espuma Marino', 'HIGIENE', '340 ml', 'Gel espumígeno pH 5,5 fragancia marina. Limpieza profunda facial, corporal y capilar respetando el manto cutáneo.', 'Domicilio y Gabinete: Aplicar sobre piel húmeda o seca, emulsionar y enjuagar con agua.',
    ARRAY['Betaína','LSS']::TEXT[], ARRAY['graso','mixto','seco','sensible']::TEXT[], 'img/productos/10071.png', FALSE, TRUE, 7
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 32000, 17400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9909', 'Glico Clean', 'HIGIENE', '120 ml', 'Producto de higiene profunda (pH 4) que barre impurezas mientras recompone la barrera cutánea con ceramidas.', 'Domicilio: Solo bajo supervisión profesional, 1 vez por día. Gabinete: Emulsionar sobre piel seca o con brocha y enjuagar bien.',
    ARRAY['Glicolato de Amonio 10%','Ceramidas III']::TEXT[], ARRAY['graso','mixto','madura']::TEXT[], 'img/productos/9909.png', FALSE, TRUE, 8
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 32200, 16200)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9991', 'Glico Clean (Prof.)', 'HIGIENE', '300 ml', 'Presentación exclusiva profesional. Higieniza en profundidad pieles normales, grasas, acneicas o envejecidas.', 'Uso en gabinete: Paso de higiene profunda previo a protocolos renovadores. Evitar contacto con ojos y mucosas.',
    ARRAY['Glicolato de Amonio 10%','Ceramidas III']::TEXT[], ARRAY['graso','mixto','madura']::TEXT[], 'img/productos/9991.png', TRUE, TRUE, 9
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 28600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9872', 'Solución de Vitamina C 10%', 'VITAMINA C', '50 ml', 'Shock antioxidante que induce la síntesis de colágeno, aporta luminosidad y acción despigmentante (pH 4). Apto electroporación y dermapen.', 'Domicilio: Aplicar día y noche sobre piel seca tecleando hasta absorber. Gabinete: En paso de corrección o enriqueciendo máscaras.',
    ARRAY['Vitamina C (Ascorbic Acid 10%)']::TEXT[], ARRAY['seco','graso','mixto','madura']::TEXT[], 'img/productos/9872.png', FALSE, TRUE, 10
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 47000, 24800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10006', 'Solución de Vitamina C 10% (Prof.)', 'VITAMINA C', '200 ml', 'Presentación gabinete 200 ml. Ácido ascórbico al 10% antioxidante, fotoprotector y estimulante de colágeno.', 'Uso en gabinete: Paso de corrección tópico o con aparatología (EP/DP).',
    ARRAY['Vitamina C (Ascorbic Acid 10%)']::TEXT[], ARRAY['seco','graso','mixto','madura']::TEXT[], 'img/productos/10006.png', TRUE, TRUE, 11
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 38400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10037', 'Vitamina C en Crema', 'VITAMINA C', '70 gr', 'Crema antioxidante e iluminadora con vitamina C estabilizada. Ideal para climas secos al evitar la pérdida transepidérmica de agua.', 'Domicilio: Aplicar de día y de noche. Gabinete: Como máscara en corrección o sellador en protección.',
    ARRAY['Vitamina C (Ascorbil Glucósido 5%)']::TEXT[], ARRAY['seco','mixto','madura','sensible']::TEXT[], 'img/productos/10037.png', FALSE, TRUE, 12
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 49700, 26100)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10026', 'Booster Vit C y Vit E', 'VITAMINA C', '30 ml', 'Serum liposomado oil-free, sin fragancia, de rápida absorción. Combate el estrés oxidativo y uniforma el tono incluso en pieles sensibles.', 'Domicilio: Primer cosmético de día y/o noche. Gabinete: Activo en paso de corrección o bajo máscara de gasa.',
    ARRAY['Vitamina C Liposomada','Vitamina E 7%']::TEXT[], ARRAY['seco','graso','mixto','sensible','madura']::TEXT[], 'img/productos/10026.png', FALSE, TRUE, 13
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 59000, 29200)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9871', 'Hialurónico en Solución', 'HIALURONICO', '50 ml', 'Ácido hialurónico lineal higroscópico que capta agua y genera un film tensor que atenúa arrugas superficiales.', 'Domicilio: Hasta 2 veces al día sobre piel limpia. Gabinete: Paso de corrección o cierre hidratante.',
    ARRAY['Ácido Hialurónico 0','03%','Siliconas']::TEXT[], ARRAY['seco','graso','mixto','sensible','madura']::TEXT[], 'img/productos/9871.png', FALSE, TRUE, 14
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 47000, 24800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10007', 'Hialurónico en Solución (Prof.)', 'HIALURONICO', '200 ml', 'Presentación exclusiva profesional 200 ml. Hidratante pasivo de gran poder con efecto film tensor.', 'Uso en gabinete: Paso de corrección solo, sinergizado o enriqueciendo máscaras.',
    ARRAY['Ácido Hialurónico 0','03%','Siliconas']::TEXT[], ARRAY['seco','graso','mixto','sensible','madura']::TEXT[], 'img/productos/10007.png', TRUE, TRUE, 15
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 38500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10027', 'Booster Hialuronic', 'HIALURONICO', '30 ml', 'Gel ligero de rápida absorción con nanoesferas que penetran profundamente logrando efecto relleno instantáneo y suavidad.', 'Domicilio: 1 o 2 veces al día con rostro limpio y seco. Gabinete: Al final del tratamiento como último producto.',
    ARRAY['Ácido Hialurónico Nanoesferas 2%','Gluconolactona 3%']::TEXT[], ARRAY['seco','graso','mixto','sensible','madura']::TEXT[], 'img/productos/10027.png', FALSE, TRUE, 16
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 60800, 30500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9915', 'Hialuronic Thermal', 'HIALURONICO', '45 gr', 'Multirecharge Cream de textura ligera y efecto fresco/balsámico. Sella microgrietas de la capa córnea sin dejar residuo graso.', 'Domicilio: Uso diurno y/o nocturno. Gabinete: En corrección o como producto sellador en protección.',
    ARRAY['Ácido Hialurónico','Colágeno Hidrolizado']::TEXT[], ARRAY['seco','mixto','sensible','madura']::TEXT[], 'img/productos/9915.png', FALSE, TRUE, 17
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 46000, 24300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9832', 'Oxi C+ Serum', 'ANTIOXIDANTES', '50 gr', 'Serum efecto seda con biocronodisponibilidad (liberación progresiva por 8 horas). Apto también para párpados y labios.', 'Domicilio: Mañana y noche luego de la higiene como último producto sellador. Gabinete: Paso final de protección.',
    ARRAY['Vitamina C 1%','Glucosaminoglicanos','Avena Sativa']::TEXT[], ARRAY['seco','mixto','sensible','madura']::TEXT[], 'img/productos/9832.png', FALSE, TRUE, 18
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 56600, 34100)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10029', 'Solución de Resveratrol 1%', 'ANTIOXIDANTES', '50 ml', 'Antioxidante epigenético que activa sirtuinas, calma pieles sensibles y protege frente a radiación UV y polución.', 'Domicilio: De día luego de la higiene. Gabinete: Paso de corrección tópico o con electroporador/dermapen.',
    ARRAY['Resveratrol 1%']::TEXT[], ARRAY['sensible','seco','mixto','madura']::TEXT[], 'img/productos/10029.png', FALSE, TRUE, 19
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 46500, 23500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10035', 'Resveratrol y Ceramidas Crema', 'ANTIOXIDANTES', '70 gr', 'Reestructura la barrera epidérmica evitando la pérdida de agua, mientras combate el envejecimiento y calma rojeces.', 'Domicilio: De día luego de la higiene. Gabinete: Como mascarilla o sellador en protección.',
    ARRAY['Resveratrol 1%','Ceramidas']::TEXT[], ARRAY['seco','sensible','madura']::TEXT[], 'img/productos/10035.png', FALSE, TRUE, 20
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 49700, 24800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10040', 'Solución de Niacinamida 10%', 'ANTIOXIDANTES', '50 ml', 'Serum fluido multifunción: seborregulador, antiinflamatorio, antiglicante, despigmentante y reparador de la función barrera.', 'Domicilio: Sobre piel seca teclear hasta absorber. Gabinete: Primer activo en paso de corrección.',
    ARRAY['Niacinamida 10%']::TEXT[], ARRAY['graso','mixto','sensible','madura']::TEXT[], 'img/productos/10040.png', FALSE, TRUE, 21
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 58300, 29800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10051', 'Niacinamida & Zinc', 'ANTIOXIDANTES', '70 gr', 'Emulsión ligera matificante para pieles involutivas con base seborreica o tendencia acneica. Previene lesiones y manchas.', 'Domicilio: De día y de noche. Gabinete: Paso de corrección en tratamientos seborreicos o despigmentantes.',
    ARRAY['Niacinamida 5%','Zinc Gluconato 5%']::TEXT[], ARRAY['graso','mixto','madura']::TEXT[], 'img/productos/10051.png', FALSE, TRUE, 22
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 50300, 24800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9975', 'Polvo Abrasivo', 'ABRASIVOS', '100 gr', 'Exfoliante químico y físico queratoplástico facial y corporal. Uso exclusivo profesional.', 'Uso en gabinete: Mezclar con soluciones, lociones, geles o cremas en higiene profunda. Dejar actuar 5 a 10 min.',
    ARRAY['Sílice Mineral','Ácido Salicílico','Azufre']::TEXT[], ARRAY['graso','mixto','madura']::TEXT[], 'img/productos/9975.png', TRUE, TRUE, 23
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 13000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10057', 'Perfect Rice Scrub', 'ABRASIVOS', '200 gr', 'Emulsión exfoliante natural con microesferas de cascarilla de arroz y vitamina C de kiwi. Minimiza poros y uniforma el tono.', 'Domicilio: 1 vez por semana masajeando suavemente sobre piel húmeda y retirando con esponja/agua. Gabinete: Higiene profunda.',
    ARRAY['Polvo de Arroz (Oryza Sativa)','Extracto de Kiwi']::TEXT[], ARRAY['seco','graso','mixto','sensible','madura']::TEXT[], 'img/productos/10057.png', FALSE, TRUE, 24
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 50300, 24800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9867', 'Bruma Malva + Caléndula', 'DESCONGESTIVOS', '160 ml', 'Bruma descongestiva, emoliente y reparadora. Ideal como post-solar, hidratante para pieles sensibles y para calmar rojeces.', 'Domicilio: Vaporizar las veces necesarias por día sobre piel limpia o maquillada. Gabinete: Tonificación o pre-extracciones.',
    ARRAY['Malva','Caléndula']::TEXT[], ARRAY['sensible','seco','mixto','graso']::TEXT[], 'img/productos/9867.png', FALSE, TRUE, 25
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 32900, 16700)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9992', 'Loción Malva + Caléndula (Prof.)', 'DESCONGESTIVOS', '300 ml', 'Presentación profesional 300 ml. Solución calmante y reconstitutiva para todo tipo de piel.', 'Uso en gabinete: Tonificación, emoliente pre-extracciones o para embeber máscaras.',
    ARRAY['Malva','Caléndula']::TEXT[], ARRAY['sensible','seco','mixto','graso']::TEXT[], 'img/productos/9992.png', TRUE, TRUE, 26
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 27300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9994', 'Loción Hamamelis (Prof.)', 'DESCONGESTIVOS', '300 ml', 'Loción emoliente, descongestiva y astringente. Protege contra los daños de la Luz Azul (Blue Light).', 'Uso en gabinete: Tonificación y descongestión, especialmente indicada en pieles grasas.',
    ARRAY['Hamamelis Virginiana']::TEXT[], ARRAY['graso','mixto','sensible']::TEXT[], 'img/productos/9994.png', TRUE, TRUE, 27
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 28600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9851', 'Gel Ultrasensitive (Aloe Vera + Avena)', 'DESCONGESTIVOS', '200 ml', 'Gel descongestivo calmante y humectante. Excelente post-solar, post-depilación y post-extracciones.', 'Domicilio: Aplicar las veces necesarias para calmar y humectar. Gabinete: Post-extracciones o previo al protector solar.',
    ARRAY['Aloe Vera','Avena Sativa']::TEXT[], ARRAY['sensible','graso','mixto','seco']::TEXT[], 'img/productos/9851.png', FALSE, TRUE, 28
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 59000, 29800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10046', 'Tea Tree Lotion', 'DESCONGESTIVOS', '150 ml', 'Loción antiséptica natural, antimicrobiana, seborreguladora y antiinflamatoria. Ideal para acné, seborrea y rosácea.', 'Domicilio: Brumizar sobre piel limpia las veces necesarias. Gabinete: Antiséptico post-extracciones.',
    ARRAY['Tea Tree Oil','Niacinamida']::TEXT[], ARRAY['graso','mixto','sensible']::TEXT[], 'img/productos/10046.png', FALSE, TRUE, 29
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 50300, 24800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9964', 'Skin Sensitive Crema', 'ACNE Y PIELES SENSIBLES', '70 gr', 'Crema con péptidos biomiméticos para piel sensible y rosácea. Calma la sensación de dolor, reduce el enrojecimiento y restaura la barrera.', 'Domicilio: Uso diurno y/o nocturno. Gabinete: Finalizar en paso de protección antes del solar.',
    ARRAY['Telangyn','Delisens']::TEXT[], ARRAY['sensible','seco']::TEXT[], 'img/productos/9964.png', FALSE, TRUE, 30
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 43400, 21700)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9977', 'Skin Sensitive Emulsión', 'ACNE Y PIELES SENSIBLES', '160 ml', 'Emulsión fluida sin colorantes ni perfume que reduce eritema, inflamación y picor post-peeling, láser o extracciones.', 'Domicilio: Cortos períodos bajo supervisión profesional. Gabinete: Post-extracciones o protección.',
    ARRAY['Telangyn']::TEXT[], ARRAY['sensible','mixto','graso']::TEXT[], 'img/productos/9977.png', FALSE, TRUE, 31
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 60800, 30500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9971', 'Marine Control Loción Tratante', 'ACNE Y PIELES SENSIBLES', '120 ml', 'Loción nocturna antiseborreica, antimicrobiana y queratolítica que descongestiona ostiums y previene brotes sin sensibilizar.', 'Domicilio: Uso nocturno como último cosmético. Gabinete: Para ablandar lesiones antes de extracciones.',
    ARRAY['Ácido Glicólico 3','5%','Ácido Salicílico 0','7%','Citobiol Iris A2','Romero']::TEXT[], ARRAY['graso','mixto']::TEXT[], 'img/productos/9971.png', FALSE, TRUE, 32
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 33000, 16700)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9972', 'Marine Control Gel Purificante', 'ACNE Y PIELES SENSIBLES', '70 gr', 'Gel de uso diario matificante y descongestivo que reduce el brillo y mejora la textura de poros en pieles seborreicas.', 'Domicilio: Uso diurno y/o nocturno. Gabinete: Finalizar paso de protección antes del protector solar.',
    ARRAY['Citobiol Iris A2','Matmarine','Azufre','Salicilato de Sodio']::TEXT[], ARRAY['graso','mixto']::TEXT[], 'img/productos/9972.png', FALSE, TRUE, 33
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 33000, 16700)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9973', 'Control Matt Crema', 'ACNE Y PIELES SENSIBLES', '70 gr', 'Crema matificante toque seco anti-imperfecciones. Regula el sebo con efecto seda ideal previo al maquillaje.', 'Domicilio: Uso diurno y/o nocturno. Gabinete: Finalizar paso de protección antes del solar.',
    ARRAY['Citobiol Iris A2','Retinil Palmitato','Zinc Sulfato']::TEXT[], ARRAY['graso','mixto']::TEXT[], 'img/productos/9973.png', FALSE, TRUE, 34
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 41600, 26000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10081', 'Control Matt Crema con Color', 'ACNE Y PIELES SENSIBLES', '70 gr', 'Crema matificante con color unificador del tono y acción anti-imperfecciones para pieles oleosas o mixtas.', 'Domicilio: Uso diurno para matificar y unificar tono. Gabinete: Cierre de protocolo antes del protector solar.',
    ARRAY['Citobiol Iris A2','Zinc Sulfato','Pigmentos Minerales']::TEXT[], ARRAY['graso','mixto']::TEXT[], 'img/productos/10081.png', FALSE, TRUE, 35
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 44800, 29200)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10072', 'Niacinamida 10% + TXA 3% Solución', 'ACNE Y PIELES SENSIBLES', '50 ml', 'Solución despigmentante y antiangiogénica que reduce manchas y mejora visiblemente pieles con rosácea.', 'Domicilio: Uso diurno y/o nocturno. Gabinete: En el paso de corrección.',
    ARRAY['Niacinamida 10%','Ácido Tranexámico 3%']::TEXT[], ARRAY['sensible','mixto','graso','seco']::TEXT[], 'img/productos/10072.png', FALSE, TRUE, 36
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 42200, 22400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10073', 'Face Cream Niacinamida 10% + TXA 3%', 'ACNE Y PIELES SENSIBLES', '45 gr', 'Emulsión despigmentante y unificadora del tono con efecto antiinflamatorio ideal para pieles sensibles o con rosácea.', 'Domicilio: Preferentemente por la noche como último producto. Gabinete: Último paso del tratamiento.',
    ARRAY['Niacinamida 10%','Ácido Tranexámico 3%']::TEXT[], ARRAY['sensible','seco','mixto']::TEXT[], 'img/productos/10073.png', FALSE, TRUE, 37
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 47200, 24800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10018', 'Extreme Protect Emulsión Dermoprotectora', 'PIELES CON AFECCIONES SISTEMICAS', '200 ml', 'Fórmula libre de fragancias y colorantes para pieles secas en tratamientos oncológicos, diabéticos o tiroideos. Humectación 24 hs.', 'Domicilio: Diurno y/o nocturno como último cosmético. Gabinete: Como mascarilla o sellador en protección.',
    ARRAY['Malva','Caléndula','Avena','Alantoína']::TEXT[], ARRAY['seco','sensible','madura']::TEXT[], 'img/productos/10018.png', FALSE, TRUE, 38
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 62100, 31000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10031', 'Pool Multi Corrector', 'PIELES CON AFECCIONES SISTEMICAS', '200 ml', 'Solución de aceites vegetales puros ricos en ácidos grasos esenciales sin residuo oleoso. Repara y sella microgrietas.', 'Domicilio: Diurno y/o nocturno en rostro, cuerpo o cabello. Gabinete: Mascarilla oclusiva o protección.',
    ARRAY['Aceite de Argán 33','25%','Jojoba 33','25%','Rosa Mosqueta 33','25%']::TEXT[], ARRAY['seco','sensible','madura']::TEXT[], 'img/productos/10031.png', FALSE, TRUE, 39
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 65700, 33000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10021', 'Hibiscus Solución', 'PIELES CON AFECCIONES SISTEMICAS', '50 ml', 'Solución antioxidante, mineralizante, vitaminizante, hidratante y despigmentante para todo tipo de piel y clima.', 'Domicilio: Preferentemente de día sobre piel limpia. Gabinete: Paso de corrección tópico o con aparatología.',
    ARRAY['Hibiscus Sabdariffa 3%','Arbutina']::TEXT[], ARRAY['seco','mixto','sensible','madura']::TEXT[], 'img/productos/10021.png', FALSE, TRUE, 40
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 25500, 13600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10022', 'Hedera Solución', 'PIELES CON AFECCIONES SISTEMICAS', '50 ml', 'Desedematizante, reafirmante y mejorador de la microcirculación periférica y drenaje linfático.', 'Domicilio: Solo bajo estricta supervisión profesional. Gabinete: Paso de corrección solo o sinergizado.',
    ARRAY['Hedera Helix Leaf Extract']::TEXT[], ARRAY['sensible','seco','mixto']::TEXT[], 'img/productos/10022.png', FALSE, TRUE, 41
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 29400, 17200)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10023', 'Salistine Solución', 'PIELES CON AFECCIONES SISTEMICAS', '50 ml', 'Antioxidante universal, antiglicante y deglicante que protege el colágeno y el ADN ante la radiación UV.', 'Domicilio: Preferentemente de día sobre piel limpia. Gabinete: Paso de corrección tópico o aparatología.',
    ARRAY['Alistin® (Decarboxicarnosina)']::TEXT[], ARRAY['seco','mixto','sensible','madura']::TEXT[], 'img/productos/10023.png', FALSE, TRUE, 42
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 41600, 22400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10024', 'Equinácea Solución', 'PIELES CON AFECCIONES SISTEMICAS', '50 ml', 'Loción activadora del sistema inmune cutáneo, antiséptica, antiinflamatoria e hidratante.', 'Domicilio: Preferentemente de día sobre piel limpia. Gabinete: Paso de corrección o enriqueciendo máscaras.',
    ARRAY['Equinácea Angustifolia']::TEXT[], ARRAY['sensible','seco','graso','mixto']::TEXT[], 'img/productos/10024.png', FALSE, TRUE, 43
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 25500, 13600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9857', 'Ácido Glicólico 10%', 'ACIDOS RENOVADORES CELULARES', '50 ml', 'Renovador epidérmico y exfoliante químico (pH 3,8) para peeling cosmético en pieles involutivas o fotoenvejecidas.', 'Uso exclusivo en gabinete: Paso de higiene profunda o peeling en corrección según criterio profesional.',
    ARRAY['Ácido Glicólico 10% Libre']::TEXT[], ARRAY['madura','mixto','graso']::TEXT[], 'img/productos/9857.png', TRUE, TRUE, 44
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 27300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9855', 'Ácido Mandélico 10% (50 ml)', 'ACIDOS RENOVADORES CELULARES', '50 ml', 'Exfoliante químico (pH 3,5) ideal para pieles sensibles, con acné o hiperpigmentadas. Acción antiséptica y despigmentante.', 'Gabinete: Peeling en corrección o mezclado con polvo de higiene. Domicilio: Solo bajo indicación profesional.',
    ARRAY['Ácido Mandélico 10% Libre']::TEXT[], ARRAY['sensible','graso','mixto','madura']::TEXT[], 'img/productos/9855.png', FALSE, TRUE, 45
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 74200, 37300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10014', 'Ácido Mandélico 10% (Prof. 100 ml)', 'ACIDOS RENOVADORES CELULARES', '100 ml', 'Presentación exclusiva profesional 100 ml para protocolos de peeling suave y despigmentante.', 'Uso en gabinete: Aplicar capas necesarias según criterio profesional y neutralizar/retirar.',
    ARRAY['Ácido Mandélico 10% Libre']::TEXT[], ARRAY['sensible','graso','mixto','madura']::TEXT[], 'img/productos/10014.png', TRUE, TRUE, 46
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 42900)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9520', 'Ácido Salicílico 2%', 'ACIDOS RENOVADORES CELULARES', '50 ml', 'Exfoliante químico queratolítico y antiinflamatorio (pH 3,7) para pieles oleosas y acneicas. Uso exclusivo gabinete.', 'Uso en gabinete: Paso de peeling en corrección o higiene profunda.',
    ARRAY['Ácido Salicílico 2%']::TEXT[], ARRAY['graso','mixto']::TEXT[], 'img/productos/9520.png', TRUE, TRUE, 47
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 22400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9929', 'Solución Pro Retinol 1%', 'ACIDOS RENOVADORES CELULARES', '50 ml', 'Renovador celular epidérmico y seborregulador ideal para fotoenvejecimiento y cicatrices atróficas.', 'Domicilio: De noche en épocas de baja radiación solar. Gabinete: Como activo o peeling en corrección.',
    ARRAY['Retinol 1%']::TEXT[], ARRAY['madura','graso','mixto']::TEXT[], 'img/productos/9929.png', FALSE, TRUE, 48
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 58300, 29200)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9965', 'Ácido Lactobiónico 10% (50 ml)', 'ACIDOS RENOVADORES CELULARES', '50 ml', 'Polihidroxiácido hidratante, antiglicante y renovador suave (pH 3,5), apto incluso para párpados, labios y pieles sensibles.', 'Domicilio: En pieles seleccionadas por el profesional. Gabinete: Peeling hidratante y antioxidante.',
    ARRAY['Ácido Lactobiónico 10%']::TEXT[], ARRAY['sensible','seco','madura']::TEXT[], 'img/productos/9965.png', FALSE, TRUE, 49
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 57100, 41600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10015', 'Ácido Lactobiónico 10% (Prof. 100 ml)', 'ACIDOS RENOVADORES CELULARES', '100 ml', 'Presentación gabinete 100 ml de ácido lactobiónico al 10%.', 'Uso en gabinete: Peeling suave en todo biotipo y fototipo cutáneo.',
    ARRAY['Ácido Lactobiónico 10%']::TEXT[], ARRAY['sensible','seco','madura']::TEXT[], 'img/productos/10015.png', TRUE, TRUE, 50
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 49700)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9881', 'Action Bromelina Peel', 'ACIDOS RENOVADORES CELULARES', '60 ml / 100 gr', 'Renovador celular enzimático en polvo apto todo el año, pieles sensibles y embarazadas. Uso exclusivo gabinete.', 'Uso en gabinete: Preparación extemporánea en higiene profunda sola o mezclada con polvo abrasivo.',
    ARRAY['Bromelina 2%']::TEXT[], ARRAY['sensible','seco','graso','mixto','madura']::TEXT[], 'img/productos/9881.png', TRUE, TRUE, 51
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 24200)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10058', 'Bakuchiol 2% (Retinol Vegano)', 'ACIDOS RENOVADORES CELULARES', '50 ml', 'Alternativa vegetal al retinol no fotosensible y no irritante. Mejora firmeza, líneas de expresión, manchas y seborrea todo el año.', 'Domicilio: Día y noche luego de la higiene durante todo el año. Gabinete: Protocolos antiage o peeling.',
    ARRAY['Bakuchiol 2%','Caléndula','Aloe Vera']::TEXT[], ARRAY['sensible','seco','graso','mixto','madura']::TEXT[], 'img/productos/10058.png', FALSE, TRUE, 52
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 81300, 48400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10060', 'Tratamiento Piel Sensible (Blend)', 'ACIDOS RENOVADORES CELULARES', '50 ml', 'Blend renovador exclusivo profesional para pieles reactivas y sensibles. Exfolia suavemente aportando luminosidad.', 'Uso en gabinete: Aplicar 1 vez por semana en paso de corrección según criterio profesional.',
    ARRAY['Ácido Mandélico 10%','Gluconolactona 10%','Ácido Láctico 5%']::TEXT[], ARRAY['sensible','seco']::TEXT[], 'img/productos/10060.png', TRUE, TRUE, 53
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 32300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10061', 'Tratamiento Manchas (Blend)', 'ACIDOS RENOVADORES CELULARES', '50 ml', 'Poderoso blend renovador despigmentante exclusivo profesional para discromías y máculas.', 'Uso en gabinete: Aplicar 1 vez por semana en paso de corrección.',
    ARRAY['Mandélico 10%','Uva Ursi 5%','Lactobiónico 5%','Emblica 2%','Kójico 1%']::TEXT[], ARRAY['seco','mixto','graso','sensible']::TEXT[], 'img/productos/10061.png', TRUE, TRUE, 54
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 33500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10062', 'Tratamiento Fotoenvejecimiento (Blend)', 'ACIDOS RENOVADORES CELULARES', '50 ml', 'Blend renovador exclusivo profesional que estimula colágeno y ácido hialurónico combatiendo la flacidez dérmica.', 'Uso en gabinete: Aplicar 1 vez por semana en paso de corrección.',
    ARRAY['Ácido Glicólico 10%','Ácido Láctico 10%','Ácido Lactobiónico 5%']::TEXT[], ARRAY['madura','seco','mixto']::TEXT[], 'img/productos/10062.png', TRUE, TRUE, 55
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 32300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10063', 'Tratamiento Acné (Blend)', 'ACIDOS RENOVADORES CELULARES', '50 ml', 'Sinergia ácido-enzimática exclusiva profesional para pieles acneicas y seborreicas.', 'Uso en gabinete: Aplicar 1 vez por semana en paso de corrección.',
    ARRAY['Mandélico 10%','Extracto de Papaya 10%','Láctico 5%','Salicílico 2%']::TEXT[], ARRAY['graso','mixto']::TEXT[], 'img/productos/10063.png', TRUE, TRUE, 56
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 33500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9917', 'Mandelic 10 Crema', 'RENOVADORES CELULARES EN CREMA', '120 gr', 'Renovador celular nocturno (pH 4,2) apto todo el año. Despigmentante, descongestivo, seborregulador e iluminador.', 'Domicilio: Todas las noches con piel limpia. Gabinete: Mezclado con polvos de higiene o en máscaras.',
    ARRAY['Ácido Mandélico 10%']::TEXT[], ARRAY['sensible','graso','mixto','madura']::TEXT[], 'img/productos/9917.png', FALSE, TRUE, 57
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 47200, 23600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9910', 'Glico Cream', 'RENOVADORES CELULARES EN CREMA', '120 gr', 'Crema renovadora que mejora tono y textura minimizando arrugas e imperfecciones.', 'Domicilio: De noche en temporadas de baja radiación solar. Gabinete: En corrección o higiene profunda.',
    ARRAY['Ácido Glicólico 5%','Cera de Jojoba 3%','Rosa Mosqueta 0','4%']::TEXT[], ARRAY['madura','seco','mixto']::TEXT[], 'img/productos/9910.png', FALSE, TRUE, 58
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 44700, 22400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10048', 'Bio Peel Cream', 'RENOVADORES CELULARES EN CREMA', '70 gr', 'Peeling biológico con péptido biomimético PP3 que afina la capa córnea sin irritar. Apto verano y pieles muy sensibles.', 'Domicilio: Todas las noches sobre piel limpia. Gabinete: En higiene profunda o corrección.',
    ARRAY['Ácido Mandélico','Perfection Peptide 3','Emogreen']::TEXT[], ARRAY['sensible','seco','mixto','madura']::TEXT[], 'img/productos/10048.png', FALSE, TRUE, 59
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 54600, 27300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9858', 'Clari Peel Suero Aclarante', 'DESPIGMENTANTES', '25 gr', 'Suero blanqueador inhibidor competitivo de la tirosinasa para atenuar manchas melánicas en rostro y cuerpo.', 'Domicilio: Uso nocturno sobre piel limpia. Gabinete: Activo puntual en paso de corrección.',
    ARRAY['Arbutina 6%','Ácido Láctico 0','4%']::TEXT[], ARRAY['seco','graso','mixto','sensible','madura']::TEXT[], 'img/productos/9858.png', FALSE, TRUE, 60
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 32000, 15600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9897', 'Ácido Kójico 1% Solución', 'DESPIGMENTANTES', '50 ml', 'Solución despigmentante quelante del cobre que inhibe la síntesis de melanina.', 'Domicilio: Uso nocturno sobre piel limpia. Gabinete: Paso de corrección tópico o con dermapen.',
    ARRAY['Ácido Kójico 1%']::TEXT[], ARRAY['seco','graso','mixto','sensible','madura']::TEXT[], 'img/productos/9897.png', FALSE, TRUE, 61
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 51500, 26000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9542', 'Ampollas Nut Colágeno', 'AREAS ESPECIALES', '4 x 5 ml', 'Loción en ampollas que aumenta tonicidad y elasticidad en párpados y zona peribucal.', 'Domicilio: Diurno y/o nocturno en contorno de ojos y labios. Gabinete: Activo en corrección o radiofrecuencia.',
    ARRAY['Colágeno Hidrolizado','Urea','Ácido Láctico']::TEXT[], ARRAY['seco','madura','sensible']::TEXT[], 'img/productos/9542.png', FALSE, TRUE, 62
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 39300, 22400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9572', 'Eye Perfection', 'AREAS ESPECIALES', '25 gr', 'Serum emulsionado reparador intensivo de bolsas y ojeras. Efecto relleno y descongestivo inmediato.', 'Domicilio: Diurno y/o nocturno en contorno de ojos. Gabinete: Protección ocular o máscara voluminizadora de labios.',
    ARRAY['Colágeno Hidrolizado','Ácido Hialurónico','Ácido Alfa Lipoico','Soja y Arroz']::TEXT[], ARRAY['seco','mixto','sensible','madura']::TEXT[], 'img/productos/9572.png', FALSE, TRUE, 63
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 39800, 19900)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10049', 'Booster Anti-Aging Células Madre', 'AREAS ESPECIALES', '30 ml', 'Serum hidratante y descongestivo epigenético que protege la longevidad celular y previene el envejecimiento prematuro.', 'Domicilio: Cualquier momento del día con piel limpia. Gabinete: Primer producto en paso de corrección.',
    ARRAY['Células Madre Malus Domestica 2%','Aquaxyl','Manzanilla 2%']::TEXT[], ARRAY['seco','sensible','mixto','madura']::TEXT[], 'img/productos/10049.png', FALSE, TRUE, 64
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 50200, 24800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10050', 'Booster Energetic Vit C + Cafeína', 'AREAS ESPECIALES', '30 ml', 'Serum para contorno de ojos que drena bolsas por retención hídrica o lipídica y atenúa líneas de expresión.', 'Domicilio: Aplicación diaria en zona palpebral. Gabinete: Paso de corrección.',
    ARRAY['Cafeína 3%','Vitamina C Nanosferizada 0','4%']::TEXT[], ARRAY['seco','graso','mixto','madura']::TEXT[], 'img/productos/10050.png', FALSE, TRUE, 65
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 53500, 27300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10056', 'Lip Maximizer', 'AREAS ESPECIALES', '15 gr', 'Bálsamo labial voluminizador, humectante y emoliente que repara labios agrietados sin irritar.', 'Domicilio y Gabinete: Aplicar sobre labios las veces necesarias durante el día o noche.',
    ARRAY['Ácido Hialurónico 0','2%']::TEXT[], ARRAY['seco','sensible','madura']::TEXT[], 'img/productos/10056.png', FALSE, TRUE, 66
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 38500, 22400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9825', 'Vit Alpha Max', 'ANTI AGE', '70 gr', 'Crema-serum antienvejecimiento de uso diurno que afirma, hidrata y atenúa arrugas con toque seco.', 'Domicilio: Uso diurno. Gabinete: Paso de protección antes del protector solar.',
    ARRAY['Pool de AHAs en Microesferas','Proteína de Trigo','Filtros Solares']::TEXT[], ARRAY['madura','seco','mixto']::TEXT[], 'img/productos/9825.png', FALSE, TRUE, 67
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 44700, 23700)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9834', 'Flexy Day Serum', 'ANTI AGE', '60 ml / 70 gr', 'Serum nutritivo anti-age con elastina biovectorizada para párpados, cuello, escote y rostro en climas secos.', 'Domicilio: Diurno y/o nocturno. Gabinete: Paso de corrección o sellador.',
    ARRAY['Hidrolizado de Elastina']::TEXT[], ARRAY['seco','madura']::TEXT[], 'img/productos/9834.png', FALSE, TRUE, 68
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 47700, 30500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9925', 'New Olive Complejo Reparador', 'ANTI AGE', '120 gr', 'Lipo-complejo anti-age de alto poder antioxidante (superior a Vit C + E) que nutre y repara la barrera cutánea.', 'Domicilio: Diurno y/o nocturno. Gabinete: Máscara o sellador en protección.',
    ARRAY['Olivatos (Olea Europaea)','Vitamina E']::TEXT[], ARRAY['seco','madura']::TEXT[], 'img/productos/9925.png', FALSE, TRUE, 69
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 48000, 24200)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9988', 'Crema Nutritiva con Vitamina A', 'ANTI AGE', '350 gr', 'Emulsión facial y corporal de gran cuerpo que activa la renovación epidérmica y reepitelización.', 'Domicilio: Diurno y/o nocturno. Gabinete: Máscara o sellador en protección.',
    ARRAY['Palmitato de Retinilo 0','1%']::TEXT[], ARRAY['seco','madura']::TEXT[], 'img/productos/9988.png', FALSE, TRUE, 70
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 51500, 26000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10047', 'CICA Cream', 'ANTI AGE', '70 gr', 'Crema cicatrizante, regeneradora y reparadora con tecnología de cristales líquidos. Ideal para cicatrices, estrías y post-solar.', 'Domicilio: 1 vez al día preferentemente de noche. Gabinete: Máscara o sellador en protección.',
    ARRAY['Centella Asiática 5%','Pantenol 5%','Vitamina A 0','1%','Niacinamida']::TEXT[], ARRAY['seco','sensible','madura']::TEXT[], 'img/productos/10047.png', FALSE, TRUE, 71
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 51500, 26000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10053', 'Booster AH Antiage', 'ANTI AGE', '30 ml', 'Booster antiglicante y deglicante de hidratación constante que protege el colágeno dérmico.', 'Domicilio: Preferentemente por la noche. Gabinete: Primer producto en paso de corrección.',
    ARRAY['Ácido Hialurónico 10%','Alistin® 1','5%']::TEXT[], ARRAY['seco','mixto','madura']::TEXT[], 'img/productos/10053.png', FALSE, TRUE, 72
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 54600, 27300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10054', 'Booster Total Glow', 'ANTI AGE', '30 ml', 'Booster emulsión toque seco con ácidos grasos esenciales cicatrizantes y antiinflamatorios.', 'Domicilio: Durante el día como último producto. Gabinete: Como sellador final.',
    ARRAY['Aceite de Jojoba 1%','Argán 1%','Rosa Mosqueta 1%']::TEXT[], ARRAY['seco','sensible','madura']::TEXT[], 'img/productos/10054.png', FALSE, TRUE, 73
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 51500, 26000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9914', 'Bio Cell Premium', 'CELULAS MADRE', '45 gr', 'Tratamiento antiage concentrado con células madre de manzana roja suiza que fortalece dermis y epidermis.', 'Domicilio: Diurno y/o nocturno. Gabinete: Máscara o sellador en protección.',
    ARRAY['Células Madre Malus Domestica']::TEXT[], ARRAY['madura','seco','mixto']::TEXT[], 'img/productos/9914.png', FALSE, TRUE, 74
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 54000, 27300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9911', 'Bio Cell Stem Cells Crema', 'CELULAS MADRE', '70 gr', 'Crema regeneradora y citoprotectora que mejora textura y firmeza frente al estrés climático.', 'Domicilio: Aplicar sobre piel limpia las veces necesarias. Gabinete: Protección diurna/nocturna.',
    ARRAY['Células Madre Malus Domestica']::TEXT[], ARRAY['madura','seco','sensible']::TEXT[], 'img/productos/9911.png', FALSE, TRUE, 75
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 54600, 32300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9998', 'Loción de Células Madre (Prof.)', 'CELULAS MADRE', '300 ml', 'Presentación exclusiva profesional 300 ml. Loción renovadora, antioxidante y antiflacidez dérmica.', 'Uso en gabinete: Tonificación, máscara embebida en gasa o electroporación.',
    ARRAY['Células Madre Malus Domestica']::TEXT[], ARRAY['madura','seco','sensible','mixto']::TEXT[], 'img/productos/9998.png', TRUE, TRUE, 76
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 27300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9907', 'Hidromax Intense Crema Gel', 'HIDRATANTES', '70 gr', 'Crema gel altamente hidratante que incrementa elasticidad y turgencia. Excelente post-solar y pre-makeup.', 'Domicilio: Diurno y/o nocturno antes del protector solar. Gabinete: Activo o sellador.',
    ARRAY['Ácido Hialurónico','Lecitina de Soja','Mucopolisacáridos']::TEXT[], ARRAY['seco','graso','mixto','sensible']::TEXT[], 'img/productos/9907.png', FALSE, TRUE, 77
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 46500, 23500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9906', 'Hidromax Intense Suero Spray', 'HIDRATANTES', '150 ml', 'Bruma filmógena tensora e hidratante activa de práctico uso pre y post maquillaje.', 'Domicilio: Primer cosmético de día o noche. Gabinete: Activo o máscara de gasa.',
    ARRAY['Ácido Hialurónico','Caesalpinia Spinosa','Rosa Mosqueta']::TEXT[], ARRAY['seco','graso','mixto','sensible']::TEXT[], 'img/productos/9906.png', FALSE, TRUE, 78
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 47200, 23500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9920', 'Hydra Plus', 'HIDRATANTES', '120 gr', 'Crema-gel facial y corporal con alto poder de retención hídrica y efecto seda.', 'Domicilio: Diario de día y noche. Gabinete: Máscara ocluida o protección.',
    ARRAY['Ácido Hialurónico','Glucosaminoglicanos','Pectinas']::TEXT[], ARRAY['seco','mixto','madura']::TEXT[], 'img/productos/9920.png', FALSE, TRUE, 79
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 48000, 24200)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9922', 'Hydra Collagen (120 gr)', 'HIDRATANTES', '120 gr', 'Crema reparadora facial y corporal para pieles deshidratadas, alípicas y climas secos.', 'Domicilio: Diurno y/o nocturno como último cosmético. Gabinete: Máscara o protección.',
    ARRAY['Colágeno Hidrolizado']::TEXT[], ARRAY['seco','madura']::TEXT[], 'img/productos/9922.png', FALSE, TRUE, 80
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 34200, 17400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9987', 'Hydra Collagen (350 gr)', 'HIDRATANTES', '350 gr', 'Presentación rendimiento 350 gr. Humectación profunda que devuelve flexibilidad y luminosidad.', 'Domicilio y Gabinete: Facial y corporal en pieles secas o involutivas.',
    ARRAY['Colágeno Hidrolizado']::TEXT[], ARRAY['seco','madura']::TEXT[], 'img/productos/9987.png', FALSE, TRUE, 81
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 48400, 24200)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9927', 'TensAge Cream', 'TENSORES', '70 gr', 'Crema reafirmante facial y corporal para flacidez muscular y dérmica. Aplicar en tercio inferior del rostro (evitar contorno labial).', 'Domicilio: Mañana y noche en tercio inferior del rostro y cuello. Gabinete: Máscara o sellador.',
    ARRAY['DMAE 4%','Piruvato Sódico 0','5%']::TEXT[], ARRAY['madura','seco','mixto']::TEXT[], 'img/productos/9927.png', FALSE, TRUE, 82
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 38400, 19300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10052', 'Booster Tensor Plus', 'TENSORES', '30 ml', 'Serum tensor muscular, antiglicante y reestructurante dérmico que mejora el tono del óvalo facial, cuello y escote.', 'Domicilio: Mañana y noche en mitad inferior del rostro, cuello y escote. Gabinete: Primer activo en corrección.',
    ARRAY['DMAE 5%','Silicio Orgánico 5%','Vitamina E 5%']::TEXT[], ARRAY['madura','seco','mixto']::TEXT[], 'img/productos/10052.png', FALSE, TRUE, 83
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 60800, 30300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9886', 'DMAE + Alfa Lipoico Solución', 'TENSORES', '50 ml', 'Molécula reafirmante muscular de alta concentración para recuperar el óvalo facial, cuello y escote.', 'Gabinete: Primer activo en paso de corrección (EP/DP/US). No aplicar alrededor de los labios.',
    ARRAY['DMAE 10%','Ácido Alfa Lipoico','Avena']::TEXT[], ARRAY['madura','mixto','seco']::TEXT[], 'img/productos/9886.png', FALSE, TRUE, 84
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 43400, 21700)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10044', 'BTX Eye Complex Light Cream', 'BTX EFECTO BOTOX', '20 gr', 'Crema fluida con neuropéptido relajante muscular para arrugas de expresión en ojos, frente y boca. Prolonga el efecto de toxina botulínica.', 'Domicilio: 2 veces al día sobre zona periocular, interciliar y frontal. Gabinete: Primer producto sobre piel limpia.',
    ARRAY['Syn-Ake® 2%']::TEXT[], ARRAY['madura','seco','mixto','sensible']::TEXT[], 'img/productos/10044.png', FALSE, TRUE, 85
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 83200, 41600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10045', 'BTX Serum Ultra Concentrado', 'BTX EFECTO BOTOX', '30 ml', 'Serum concentrado efecto tensor inmediato para arrugas dinámicas del tercio superior del rostro.', 'Domicilio: 2 veces al día en frente, entrecejo y contorno ocular. Gabinete: Tópico o con aparatología.',
    ARRAY['Syn-Ake® 2%','Hibiscus (Myoxinol) 3%']::TEXT[], ARRAY['madura','seco','mixto','graso']::TEXT[], 'img/productos/10045.png', FALSE, TRUE, 86
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 67000, 33500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9868', 'Ceramidas Tipo III Solución', 'ACTIVOS EN SOLUCION', '50 ml', 'Reparador de barrera epidérmica que evita la pérdida transepidérmica de agua y devuelve suavidad.', 'Domicilio: Sobre otros activos con suaves movimientos. Gabinete: Sellador previo al protector solar.',
    ARRAY['Ceramidas Tipo III 0','05%']::TEXT[], ARRAY['seco','sensible','madura']::TEXT[], 'img/productos/9868.png', FALSE, TRUE, 87
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 41000, 20500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9870', 'Coenzima Q10 Solución', 'ACTIVOS EN SOLUCION', '50 ml', 'Serum emulsionado energizante celular y antioxidante liposoluble (pH 6,5).', 'Domicilio: De día sobre piel limpia como paso sellador. Gabinete: Paso de corrección.',
    ARRAY['Coenzima Q10 0','20%']::TEXT[], ARRAY['madura','seco','mixto']::TEXT[], 'img/productos/9870.png', FALSE, TRUE, 88
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 43400, 21700)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9898', 'Rosa Mosqueta Solución', 'ACTIVOS EN SOLUCION', '50 ml', 'Reestructurante cutáneo, cicatrizante y regenerador de tejidos fotodañados.', 'Domicilio: Preferentemente por la noche sobre piel limpia. Gabinete: Corrección o máscaras.',
    ARRAY['Rosa Canina 2%']::TEXT[], ARRAY['seco','madura','sensible']::TEXT[], 'img/productos/9898.png', FALSE, TRUE, 89
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 43400, 21700)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9884', 'Quínoa Serum Fluido (50 ml)', 'ACTIVOS EN SOLUCION', '50 ml', 'Bálsamo descongestivo y desensibilizante ideal para pieles alérgicas o intolerantes.', 'Domicilio: Varias veces al día sobre piel seca. Gabinete: Corrección o emulsionante de peeling enzimático.',
    ARRAY['Quínoa 2','5%','Avena']::TEXT[], ARRAY['sensible','seco','mixto']::TEXT[], 'img/productos/9884.png', FALSE, TRUE, 90
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 57100, 28500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10016', 'Quínoa Emulsión Balsámica (Prof.)', 'ACTIVOS EN SOLUCION', '200 ml', 'Presentación exclusiva profesional 200 ml para pieles reactivas y sensibilizadas.', 'Uso en gabinete: Paso de corrección o vehículo calmante.',
    ARRAY['Quínoa 2','5%','Avena']::TEXT[], ARRAY['sensible','seco','mixto']::TEXT[], 'img/productos/10016.png', TRUE, TRUE, 91
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 41600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9899', 'N-Furfuryl Adenina (Kinetina)', 'ACTIVOS EN SOLUCION', '50 ml', 'Factor de crecimiento vegetal que revierte el fotodaño, atenúa arrugas e hiperpigmentación.', 'Domicilio: De día sobre piel limpia. Gabinete: Primer activo en corrección.',
    ARRAY['N-Furfuril Adenina 10%','Urea 0','20%']::TEXT[], ARRAY['madura','seco','mixto']::TEXT[], 'img/productos/9899.png', FALSE, TRUE, 92
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 50300, 24800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9896', 'Silicio Orgánico Solución (50 ml)', 'ACTIVOS EN SOLUCION', '50 ml', 'Reestructurante dermoepidérmico, antiglicante y reafirmante facial, corporal y capilar.', 'Domicilio: De día sobre piel limpia. Gabinete: Corrección tópico o aparatología.',
    ARRAY['Manuronato de Metilsilanol 5%']::TEXT[], ARRAY['madura','seco','mixto','graso']::TEXT[], 'img/productos/9896.png', FALSE, TRUE, 93
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 47200, 23600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10017', 'Silicio Orgánico Solución (Prof. 200 ml)', 'ACTIVOS EN SOLUCION', '200 ml', 'Presentación exclusiva profesional 200 ml.', 'Uso en gabinete: Protocolos reafirmantes y antiage.',
    ARRAY['Manuronato de Metilsilanol 5%']::TEXT[], ARRAY['madura','seco','mixto','graso']::TEXT[], 'img/productos/10017.png', TRUE, TRUE, 94
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 34800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9989', 'Ultra Collagen (Colágeno al 8%)', 'ACTIVOS EN SOLUCION', '50 ml', 'Suero concentrado con efecto tensor inmediato para párpados, zona peribucal y pieles deshidratadas.', 'Domicilio: Hasta 2 veces al día sobre piel limpia. Gabinete: Corrección o para alivianar máscaras.',
    ARRAY['Colágeno Hidrolizado 8%','Urea','Sorbitol','Ácido Láctico']::TEXT[], ARRAY['seco','madura']::TEXT[], 'img/productos/9989.png', FALSE, TRUE, 95
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 46700, 23500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9930', 'Extreme Repair Mask', 'MASCARAS CREMOSAS', '120 gr', 'Máscara cremosa anti-aging que devuelve luminosidad y vitalidad a pieles desvitalizadas.', 'Gabinete: Paso de corrección o protección. Domicilio: Como crema nutritiva antiage.',
    ARRAY['Células Madre Malus Domestica','N-Furfuriladenina','Glutamato de Cobre']::TEXT[], ARRAY['madura','seco']::TEXT[], 'img/productos/9930.png', FALSE, TRUE, 96
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 31600, 14900)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9931', 'Antioxidante Mask', 'MASCARAS CREMOSAS', '120 gr', 'Máscara cremosa de gran cuerpo antioxidante y reafirmante para pieles secas o climas extremos.', 'Gabinete: Dejar actuar 10 min en corrección. Domicilio: Último paso de skincare nocturno o zonas resecas.',
    ARRAY['Vitaminas A','C y E','Ácido Hialurónico','Silicio']::TEXT[], ARRAY['seco','madura']::TEXT[], 'img/productos/9931.png', FALSE, TRUE, 97
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 31700, 16000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9932', 'Equilibrante / Desensibilizante Mask', 'MASCARAS CREMOSAS', '120 gr', 'Máscara cremosa descongestiva que aporta confort y frescura inmediata a pieles sensibles.', 'Gabinete: Corrección o protección. Domicilio: Protección diaria en pieles sensibles y secas.',
    ARRAY['Quínoa','Aloe Vera','Hamamelis']::TEXT[], ARRAY['sensible','seco']::TEXT[], 'img/productos/9932.png', FALSE, TRUE, 98
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 31600, 14900)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10030', 'Máscara Ghassoul de Marruecos (Prof.)', 'MASCARAS DE ARCILLA', '100 gr', 'Mineralizante 100% natural certificada ECOCERT. Remoción suave sin alterar pH ni microbiota. Uso exclusivo profesional.', 'Uso en gabinete: Hidratar con agua mineral 30 min antes y utilizar en higiene profunda.',
    ARRAY['Arcilla Volcánica Ghassoul (ECOCERT)']::TEXT[], ARRAY['sensible','graso','mixto','seco']::TEXT[], 'img/productos/10030.png', TRUE, TRUE, 99
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 24200)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9982', 'Máscara de Silicatos (Prof.)', 'MASCARAS DE ARCILLA', '150 gr', 'Máscara caolínica lista para usar, calmante, mineralizante y tensora física. Uso exclusivo profesional.', 'Uso en gabinete: Higiene profunda o máscara en paso de corrección.',
    ARRAY['Bentonita','Caolín','Óxido de Zinc','Colágeno','Manzanilla']::TEXT[], ARRAY['sensible','mixto','madura']::TEXT[], 'img/productos/9982.png', TRUE, TRUE, 100
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 12400)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9981', 'Máscara Dermo Clear (Prof.)', 'MASCARAS DE ARCILLA', '100 gr', 'Máscara en polvo despigmentante y clarificante desde la primera aplicación. Uso exclusivo profesional.', 'Uso en gabinete: Preparar con loción/agua, dejar actuar 10-15 min y retirar con abundante agua.',
    ARRAY['Caolín','Bentonita','Perborato de Sodio','Alcanfor']::TEXT[], ARRAY['graso','mixto','madura']::TEXT[], 'img/productos/9981.png', TRUE, TRUE, 101
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 18000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10008', 'DMAE Reafirmante Corporal (Prof.)', 'PRODUCTOS CORPORALES', '300 ml', 'Activo concentrado corporal reafirmante y tensor apto aparatología (EP/RF/US). Uso exclusivo profesional.', 'Uso en gabinete: Aplicar en zona corporal afectada manualmente o con aparatología.',
    ARRAY['DMAE 10%']::TEXT[], ARRAY['madura','seco','mixto']::TEXT[], 'img/productos/10008.png', TRUE, TRUE, 102
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 27300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9564', 'Anticelulítica Centella y Hedera (Prof.)', 'PRODUCTOS CORPORALES', '500 gr', 'Crema para masajes corporales drenante, venotónica y reductora de edemas. Uso exclusivo profesional.', 'Uso en gabinete: Masajear en la zona corporal a tratar.',
    ARRAY['Centella Asiática','Hedera Helix','Mentol','Alcanfor','Rosa Mosqueta']::TEXT[], ARRAY['mixto','seco','graso']::TEXT[], 'img/productos/9564.png', TRUE, TRUE, 103
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 19900)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10067', 'Splash Facial Hialurónico', 'SPLASH FACIAL', '100 ml', 'Bruma facial hidratante con efecto film tensor que atenúa arrugas superficiales al instante.', 'Domicilio y Gabinete: Brumizar sobre piel limpia hasta 2 veces al día.',
    ARRAY['Ácido Hialurónico 0','03%','Siliconas']::TEXT[], ARRAY['seco','graso','mixto','sensible','madura']::TEXT[], 'img/productos/10067.png', FALSE, TRUE, 104
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 57100, 28500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10068', 'Splash Facial Vitamina C', 'SPLASH FACIAL', '100 ml', 'Splash facial antioxidante, iluminador y despigmentante para uso diario.', 'Domicilio y Gabinete: Vaporizar sobre piel seca y teclear hasta absorber.',
    ARRAY['Ascorbil Glucósido 10%']::TEXT[], ARRAY['seco','graso','mixto','madura']::TEXT[], 'img/productos/10068.png', FALSE, TRUE, 105
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 57100, 28500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10069', 'Splash Facial Malva y Caléndula', 'SPLASH FACIAL', '100 ml', 'Splash descongestivo, calmante y post-solar para reducir rojeces al instante.', 'Domicilio y Gabinete: Vaporizar las veces necesarias por día.',
    ARRAY['Malva','Caléndula']::TEXT[], ARRAY['sensible','seco','mixto','graso']::TEXT[], 'img/productos/10069.png', FALSE, TRUE, 106
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 41000, 20500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10070', 'Splash Facial de Células Madre', 'SPLASH FACIAL', '100 ml', 'Splash renovador, antioxidante y antiflacidez dérmica de uso práctico diario.', 'Domicilio y Gabinete: Brumizar sobre piel limpia o sobre otros productos.',
    ARRAY['Células Madre Malus Domestica']::TEXT[], ARRAY['madura','seco','sensible','mixto']::TEXT[], 'img/productos/10070.png', FALSE, TRUE, 107
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 48400, 24200)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10074', 'Azelaic Cleanser', 'LINEA AZELAIC', '100 gr / 100 ml', 'Gel espuma limpiador antioxidante, despigmentante, seborregulador y desensibilizante apto los 365 días del año.', 'Domicilio y Gabinete: Higiene facial mañana y noche.',
    ARRAY['Potassium Azeloyl Diglycinate 1%','Niacinamida 1%','Centella 1%','Papaya 1%','Té Verde 1%']::TEXT[], ARRAY['graso','mixto','sensible']::TEXT[], 'img/productos/10074.png', FALSE, TRUE, 108
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 49700, 31000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10075', 'Azelaic Booster', 'LINEA AZELAIC', '30 gr / 30 ml', 'Serum iluminador y unificador del tono con complejo triple antioxidante. Protege frente a luz azul.', 'Domicilio: Día y noche como último producto (sellar en climas secos). Gabinete: Corrección.',
    ARRAY['Potassium Azeloyl Diglycinate 4%','Niacinamida 1%','Hialurónico 1%','Salicílico 0','5%']::TEXT[], ARRAY['graso','mixto','sensible','seco']::TEXT[], 'img/productos/10075.png', FALSE, TRUE, 109
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 57100, 34800)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10076', 'Azelaic Cream', 'LINEA AZELAIC', '70 gr', 'Emulsión correctora de cristales líquidos que unifica el tono, calma rojeces y regula la seborrea todo el año.', 'Domicilio: Día y noche. Gabinete: Paso de corrección.',
    ARRAY['Potassium Azeloyl Diglycinate 2%','Regaliz 1%','Niacinamida 1%','Salicílico 0','5%']::TEXT[], ARRAY['graso','mixto','sensible','seco']::TEXT[], 'img/productos/10076.png', FALSE, TRUE, 110
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 52700, 33500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10077', 'Azelaic Mask (Prof.)', 'LINEA AZELAIC', '200 gr', 'Máscara multifunción exclusiva profesional despigmentante, calmante y equilibrante de barrera.', 'Uso exclusivo en gabinete: En el paso de protección de cualquier protocolo.',
    ARRAY['Potassium Azeloyl Diglycinate 4%','Ceramidas 2%','Niacinamida 2%','Aloe 1%','Regaliz 1%']::TEXT[], ARRAY['graso','mixto','sensible','seco']::TEXT[], 'img/productos/10077.png', TRUE, TRUE, 111
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 28600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10078', 'Centella Cleansing Oil', 'LINEA CENTELLA', '100 ml', 'Aceite desmaquillante ligero para doble limpieza. Retira maquillaje y protectores solares incluso en pieles acneicas.', 'Domicilio y Gabinete: Paso 1 de doble limpieza masajeando sobre piel seca y retirando con esponja húmeda.',
    ARRAY['Aceite de Centella 5%','Jojoba 1%','Rosa Mosqueta 1%','Oliva 1%']::TEXT[], ARRAY['seco','graso','mixto','sensible']::TEXT[], 'img/productos/10078.png', FALSE, TRUE, 112
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 56600, 33500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10079', 'Centella Booster', 'LINEA CENTELLA', '30 ml', 'Serum efecto glow iluminador, antioxidante y protector frente a luz azul de alta energía.', 'Domicilio: Hasta 2 veces al día. Gabinete: Paso de corrección.',
    ARRAY['Niacinamida 10%','Centella Asiática 2%','Ácido Tranexámico 2%','Ceramidas 0','5%']::TEXT[], ARRAY['sensible','mixto','graso','seco']::TEXT[], 'img/productos/10079.png', FALSE, TRUE, 113
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 52200, 33000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10080', 'Centella Cream', 'LINEA CENTELLA', '70 gr', 'Complejo reparador antioxidante con cristales líquidos. Cicatrizante, antiinflamatorio y protector luz azul.', 'Domicilio: Hasta 2 veces al día como último paso. Gabinete: Último paso de corrección/protección.',
    ARRAY['Niacinamida 10%','Centella Asiática 3%','Cafeína 0','5%','Pantenol','Escualano']::TEXT[], ARRAY['sensible','seco','mixto','madura']::TEXT[], 'img/productos/10080.png', FALSE, TRUE, 114
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 62600, 32300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10082', 'Centella Mask (Prof.)', 'LINEA CENTELLA', '200 gr', 'Máscara reparadora reestructurante exclusiva profesional.', 'Uso exclusivo en gabinete: En el paso de protección.',
    ARRAY['Centella Asiática 5%','Niacinamida 2%','D-Pantenol 2%','Ceramidas 2%']::TEXT[], ARRAY['sensible','seco','mixto','graso']::TEXT[], 'img/productos/10082.png', TRUE, TRUE, 115
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 26700)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10083', 'Protector Solar en Crema FPS 30+', 'PROTECCION SOLAR', '190 gr', 'Alta protección solar UVA/UVB toque seco para prevención del fotodaño.', 'Domicilio y Gabinete: Aplicar sobre piel expuesta y reponer cada 120 minutos.',
    ARRAY['Filtros UVA/UVB Químicos y Físicos (Dry Touch)']::TEXT[], ARRAY['seco','graso','mixto','sensible','madura']::TEXT[], 'img/productos/10083.png', FALSE, TRUE, 116
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 45500, 35000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10084', 'Protector Solar en Crema FPS 30+ Color', 'PROTECCION SOLAR', '190 gr', 'Alta protección solar toque seco con pigmentos naturales que brindan una delicada base bronce.', 'Domicilio y Gabinete: Cierre de tratamiento diurno y reposición cada 2 horas.',
    ARRAY['Filtros UVA/UVB','Pigmentos Tono Bronce']::TEXT[], ARRAY['seco','graso','mixto','sensible','madura']::TEXT[], 'img/productos/10084.png', FALSE, TRUE, 117
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 48100, 37000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '9852', 'NP Loción Solar Spray', 'PROTECCION SOLAR', '160 ml', 'Loción solar en spray de fácil aplicación facial y corporal con efecto calmante de aloe vera.', 'Domicilio: Aplicar en rostro y cuerpo cada 2 horas.',
    ARRAY['Filtros UV Orgánicos','Aloe Vera']::TEXT[], ARRAY['seco','graso','mixto','sensible','madura']::TEXT[], 'img/productos/9852.png', FALSE, TRUE, 118
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 72000, 36000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10059', 'NP Color Pocket SPF 30+', 'PROTECCION SOLAR', '30 gr', 'Protector solar facial toque seco con color en envase pocket práctico para llevar.', 'Domicilio: Reponer cada 120 minutos.',
    ARRAY['Filtros UVA/UVB','Pigmentos Bronce']::TEXT[], ARRAY['seco','graso','mixto','sensible','madura']::TEXT[], 'img/productos/10059.png', FALSE, TRUE, 119
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 46500, 23500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10085', 'Retinal DROP Serum Facial', 'LINEA RETINAL', '30 ml', 'Serum renovador antiage con espículas bio-microneedle que crean microcanales para potenciar la penetración de activos.', 'Domicilio: Aplicar 2 o 3 gotas como último paso nocturno (evitar contorno de ojos). Usar protector solar de día.',
    ARRAY['Retinal 0','1%','Niacinamida 4%','Escualano 3%','Ginseng 0','1%','Espículas 0','1%']::TEXT[], ARRAY['madura','graso','mixto','seco']::TEXT[], 'img/productos/10085.png', FALSE, TRUE, 120
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 50800, 31300)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10086', 'Retinal SHOT Crema Reafirmante', 'LINEA RETINAL', '30 ml', 'Crema reafirmante de precisión efecto botox-like con retinaldehído y espículas de esponja.', 'Domicilio: 2 o 3 gotas de noche en tercio superior del rostro y alrededor de labios. Usar solar de día.',
    ARRAY['Retinal 0','15%','Argireline® 3%','Niacinamida 3%','Pantenol 1%','Espículas 0','1%']::TEXT[], ARRAY['madura','mixto','seco']::TEXT[], 'img/productos/10086.png', FALSE, TRUE, 121
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 56200, 34600)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10093', 'Vial NAD+ 2% Coenzima de Longevidad (Prof.)', 'CODIGO 2', '10 ml (Caja x 10 unid.)', 'Energizador celular que activa sirtuinas y protege frente a luz azul. Uso exclusivo gabinete con dermapen o electroporador.', 'Uso exclusivo en gabinete: Aplicar 2 a 3 gotas con dermapen o electroporador.',
    ARRAY['NAD+ 2%']::TEXT[], ARRAY['madura','seco','mixto']::TEXT[], 'img/productos/10093.png', TRUE, TRUE, 122
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 22000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10091', 'Vial Salistine Antiglicante (Prof.)', 'CODIGO 2', '10 ml (Caja x 10 unid.)', 'Vial antioxidante, antiglicante y deglicante para gabinete.', 'Uso en gabinete: Paso de corrección tópico o aparatología.',
    ARRAY['Alistin® (Decarboxicarnosina)']::TEXT[], ARRAY['madura','seco','sensible']::TEXT[], 'img/productos/10091.png', TRUE, TRUE, 123
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 22000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10094', 'Código 2 - Dúo Energía & Reversión (Prof.)', 'CODIGO 2', 'Caja Dúo (Salistine + NAD+)', 'Protocolo dúo profesional energizante celular y antiglicante de máxima potencia para gabinete.', 'Uso exclusivo en gabinete: Aplicar según protocolo Código 2 tópico o con aparatología.',
    ARRAY['Alistin® (Decarboxicarnosina)','NAD+ 2%']::TEXT[], ARRAY['madura','seco','mixto']::TEXT[], 'img/productos/10094.png', TRUE, TRUE, 124
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 41000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10095', 'Vial Exosomas Vegetales 3% (Prof.)', 'CODIGO 3', '10 ml (Caja x 10 unid.)', 'Mensajeros celulares regeneradores que aceleran la reparación tisular y redensifican la matriz dérmica.', 'Uso exclusivo en gabinete: Tópico, electroporación o microneedling.',
    ARRAY['Exosomas de Centella Asiática 3%']::TEXT[], ARRAY['madura','seco','sensible','mixto']::TEXT[], 'img/productos/10095.png', TRUE, TRUE, 125
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 26500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10096', 'Vial PDRN Salmón 2% Regenerador (Prof.)', 'CODIGO 3', '10 ml (Caja x 10 unid.)', 'Bioestimulador celular profundo que mejora elasticidad, cicatrización y luminosidad en pieles involutivas o sensibilizadas.', 'Uso exclusivo en gabinete: Protocolos regeneradores intensivos.',
    ARRAY['Polidesoxirribonucleótido (PDRN) 2%','Ácido Hialurónico']::TEXT[], ARRAY['madura','seco','sensible']::TEXT[], 'img/productos/10096.png', TRUE, TRUE, 126
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, NULL, 28000)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10087', 'GHK-Cu Serum Péptidos de Cobre', 'LINEA GHK-CU', '30 ml', 'Serum reparador y redensificante azul natural que estimula colágeno, elastina y glicosaminoglicanos con acción calmante.', 'Domicilio: Aplicar mañana y noche sobre piel limpia antes de la crema hidratante. Gabinete: Paso de corrección antiage.',
    ARRAY['Tripéptido de Cobre (GHK-Cu) 1%','Ácido Hialurónico','Pantenol']::TEXT[], ARRAY['madura','seco','sensible','mixto']::TEXT[], 'img/productos/10087.png', FALSE, TRUE, 127
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 61500, 36500)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;


  INSERT INTO public.productos (
    codigo_sku, nombre, categoria_nombre, presentacion, descripcion, modo_uso,
    principios_activos, biotipos, imagen_principal, exclusivo_profesional, publicado, orden_catalogo
  ) VALUES (
    '10088', 'GHK-Cu Crema Reparadora Celular', 'LINEA GHK-CU', '50 gr', 'Emulsión nutritiva de alta biotecnología que recupera firmeza, mejora cicatrización y fortalece la barrera cutánea.', 'Domicilio: Uso diario diurno y/o nocturno. Gabinete: Cierre de protocolos regeneradores.',
    ARRAY['Tripéptido de Cobre (GHK-Cu) 1%','Ceramidas','Escualano']::TEXT[], ARRAY['madura','seco','sensible']::TEXT[], 'img/productos/10088.png', FALSE, TRUE, 128
  )
  ON CONFLICT (codigo_sku) DO UPDATE SET nombre = EXCLUDED.nombre
  RETURNING id INTO v_prod_id;

  INSERT INTO public.precios_productos (producto_id, precio_publico, precio_profesional)
  VALUES (v_prod_id, 64800, 38200)
  ON CONFLICT (producto_id) DO NOTHING;

  INSERT INTO public.inventario (producto_id, stock_actual, stock_minimo_alerta)
  VALUES (v_prod_id, 15, 4)
  ON CONFLICT (producto_id) DO NOTHING;

END $$;