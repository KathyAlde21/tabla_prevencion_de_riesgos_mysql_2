/*
-- Query: SELECT
  c.idcapacitacion,
  c.lugar,
  c.duracion,
  c.dia,
  c.hora,
  COUNT(a.idasistentes) AS asistentes_registrados
FROM capacitacion AS c
JOIN asistentes AS a
  ON a.capacitacion_idcapacitacion = c.idcapacitacion
GROUP BY
  c.idcapacitacion, 
  c.lugar, 
  c.duracion, 
  c.dia, 
  c.hora
HAVING COUNT(a.idasistentes) > 3
LIMIT 0, 1000

-- Date: 2025-08-11 02:56
*/
