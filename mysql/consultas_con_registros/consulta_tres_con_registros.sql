/*
-- Query: SELECT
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
HAVING c.cantidadasistentes <> COUNT(a.idasistentes)
LIMIT 0, 1000

-- Date: 2025-08-11 02:48
*/
INSERT INTO `` (`idcapacitacion`,`rutcliente`,`dia`,`hora`,`lugar`,`cantidad_en_capacitacion`,`cantidad_en_asistentes`) VALUES (1,'12345678-9','Lunes','09:00','Santiago Centro',25,2);
INSERT INTO `` (`idcapacitacion`,`rutcliente`,`dia`,`hora`,`lugar`,`cantidad_en_capacitacion`,`cantidad_en_asistentes`) VALUES (2,'98765432-K','Martes','10:30','Providencia',15,2);
INSERT INTO `` (`idcapacitacion`,`rutcliente`,`dia`,`hora`,`lugar`,`cantidad_en_capacitacion`,`cantidad_en_asistentes`) VALUES (3,'11223344-5','Miércoles','14:00','Las Condes',40,2);
INSERT INTO `` (`idcapacitacion`,`rutcliente`,`dia`,`hora`,`lugar`,`cantidad_en_capacitacion`,`cantidad_en_asistentes`) VALUES (4,'55667788-2','Jueves','16:15','La Florida',12,1);
INSERT INTO `` (`idcapacitacion`,`rutcliente`,`dia`,`hora`,`lugar`,`cantidad_en_capacitacion`,`cantidad_en_asistentes`) VALUES (5,'33445566-K','Viernes','08:45','Ñuñoa',60,2);
INSERT INTO `` (`idcapacitacion`,`rutcliente`,`dia`,`hora`,`lugar`,`cantidad_en_capacitacion`,`cantidad_en_asistentes`) VALUES (6,'77889900-1','Sábado','11:00','Vitacura',20,1);
INSERT INTO `` (`idcapacitacion`,`rutcliente`,`dia`,`hora`,`lugar`,`cantidad_en_capacitacion`,`cantidad_en_asistentes`) VALUES (7,'44556677-3','Domingo','15:30','Maipú',18,1);
INSERT INTO `` (`idcapacitacion`,`rutcliente`,`dia`,`hora`,`lugar`,`cantidad_en_capacitacion`,`cantidad_en_asistentes`) VALUES (8,'22334455-4','Lunes','13:00','Peñalolén',8,1);
INSERT INTO `` (`idcapacitacion`,`rutcliente`,`dia`,`hora`,`lugar`,`cantidad_en_capacitacion`,`cantidad_en_asistentes`) VALUES (9,'99887766-K','Miércoles','09:45','San Bernardo',35,1);
INSERT INTO `` (`idcapacitacion`,`rutcliente`,`dia`,`hora`,`lugar`,`cantidad_en_capacitacion`,`cantidad_en_asistentes`) VALUES (10,'66778899-7','Viernes','17:00','Puente Alto',22,2);
