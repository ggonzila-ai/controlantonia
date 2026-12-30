-- ══════════════════════════════════════════════════════════════════
-- 020 · ANT5011 es la BATOLA DE TIRAS SATIN IRIS, no la batola de tiras
--
-- Decidido por Laura el 29 dic 2026. YA APLICADO por la API ese día: este archivo es el
-- registro de lo que se hizo, la comprobación y el rollback. No hace falta pegarlo.
--
-- El Excel de codificación (hoja FORMATO) dice ANTS5011 = "BATOLA DE TIRAS SATIN IRIS",
-- $44.900, línea 7042-SATIN, con los mismos códigos de barras que Feria usa para ANT5011.
-- La batola de tiras de verdad es ANT5110 ($35.900). Feria reutilizó el código: en
-- diciembre 2025 ANT5011 era una batola de tiras de $28.900 (6 uds en La Ermita).
--
-- Efecto: 69 uds de Feria (1 nov – 24 dic 2026, $3.084.630) pasan de BATOLA TIRAS a
-- BATOLA EN SATIN IRIS al leerse. Ninguna tabla guarda ventas, despachos, conteos ni
-- inventario inicial con el nombre de la satín, así que no se mueve ningún saldo guardado.
-- Las 6 uds de diciembre 2025 (app_config.ventas_ref_2025_12) también se leen como satín
-- porque se mapean por código: es solo el histórico de la proyección de diciembre.
-- ══════════════════════════════════════════════════════════════════

UPDATE codigos_sku SET referencia = 'BATOLA EN SATIN IRIS', descripcion = 'BATOLA DE TIRAS SATIN IRIS'
 WHERE codigo = 'ANT5011' AND referencia = 'BATOLA TIRAS';
UPDATE productos SET referencia_inventario = 'BATOLA EN SATIN IRIS', nombre = 'BATOLA DE TIRAS SATIN IRIS'
 WHERE referencia_base = 'ANT5011' AND referencia_inventario = 'BATOLA TIRAS';

-- Comprobación: las dos filas deben decir BATOLA EN SATIN IRIS
SELECT codigo, referencia, descripcion FROM codigos_sku WHERE codigo = 'ANT5011';
SELECT referencia_base, nombre, referencia_inventario, precio_venta FROM productos WHERE referencia_base = 'ANT5011';

-- ROLLBACK:
--   UPDATE codigos_sku SET referencia = 'BATOLA TIRAS', descripcion = 'BATOLA DE TIRAS' WHERE codigo = 'ANT5011';
--   UPDATE productos SET referencia_inventario = 'BATOLA TIRAS', nombre = 'BATOLA DE TIRAS' WHERE referencia_base = 'ANT5011';
