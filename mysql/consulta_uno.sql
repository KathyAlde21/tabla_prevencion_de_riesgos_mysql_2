-- 1) Capacitaciones de lunes con duración < 90 min, filtra por el texto del día y por minutos de duración.
SELECT 
  idcapacitacion, rutcliente, dia, hora, lugar, duracion, cantidadasistentes
FROM capacitacion
WHERE dia = 'Lunes'
  AND duracion < 90;