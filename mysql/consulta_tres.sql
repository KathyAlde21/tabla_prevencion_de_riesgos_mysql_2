-- 3) Capacitaciones donde no coincide cantidadasistentes con los registrados en asistentes,
-- LEFT JOIN para contar 0 cuando no existan asistentes;
-- el HAVING filtra las discrepancias.
SELECT
  c.idcapacitacion,
  c.rutcliente,
  c.dia,
  c.hora,
  c.lugar,
  c.cantidadasistentes            AS cantidad_en_capacitacion,
  COUNT(a.idasistentes)           AS cantidad_en_asistentes
FROM capacitacion AS c
LEFT JOIN asistentes AS a
  ON a.capacitacion_idcapacitacion = c.idcapacitacion
GROUP BY
  c.idcapacitacion, c.rutcliente, c.dia, c.hora, c.lugar, c.cantidadasistentes
HAVING c.cantidadasistentes <> COUNT(a.idasistentes);