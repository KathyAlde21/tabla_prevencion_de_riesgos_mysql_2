-- 4) Capacitaciones con más de 3 asistentes (mostrar lugar, duración, día y hora)
SELECT
  c.lugar,
  c.duracion,
  c.dia,
  c.hora,
  COUNT(a.idasistentes) AS asistentes_registrados
FROM capacitacion AS c
JOIN asistentes AS a
  ON a.capacitacion_idcapacitacion = c.idcapacitacion
GROUP BY
  c.lugar, c.duracion, c.dia, c.hora
HAVING COUNT(a.idasistentes) > 3;
