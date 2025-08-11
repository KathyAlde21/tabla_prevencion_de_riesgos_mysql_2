-- 2) Listado de asistentes con apellido, nombre, RUT del cliente, lugar y duración
-- (Separamos nombre y apellido desde asistentes.nombres con SUBSTRING_INDEX.)
-- Si tus asistentes tienen nombres compuestos múltiples, esta separación es básica
-- (primer token como nombre y último token como apellido).
SELECT
  SUBSTRING_INDEX(a.nombres, ' ', -1)    AS apellido,
  SUBSTRING_INDEX(a.nombres, ' ',  1)    AS nombre,
  c.rutcliente,
  c.lugar,
  c.duracion
FROM asistentes AS a
JOIN capacitacion AS c
  ON c.idcapacitacion = a.capacitacion_idcapacitacion
ORDER BY apellido, nombre;
