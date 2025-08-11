/*
-- Query: SELECT
  SUBSTRING_INDEX(a.nombres, ' ', -1)    AS apellido,
  SUBSTRING_INDEX(a.nombres, ' ',  1)    AS nombre,
  c.rutcliente,
  c.lugar,
  c.duracion
FROM asistentes AS a
JOIN capacitacion AS c
  ON c.idcapacitacion = a.capacitacion_idcapacitacion
ORDER BY apellido, nombre
LIMIT 0, 1000

-- Date: 2025-08-11 02:47
*/
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Contreras','Paula','33445566-K','Ñuñoa',120);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Fernández','Ignacio','66778899-7','Puente Alto',55);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Fuentes','Matías','44556677-3','Maipú',75);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('González','Camila','11223344-5','Las Condes',90);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Herrera','Luis','98765432-K','Providencia',45);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('López','María','22334455-4','Peñalolén',40);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Martínez','Jorge','11223344-5','Las Condes',90);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Muñoz','Carlos','12345678-9','Santiago Centro',60);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Pérez','Rodrigo','55667788-2','La Florida',30);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Pizarro','Claudia','66778899-7','Puente Alto',55);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Rojas','Valentina','98765432-K','Providencia',45);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Silva','Andrés','33445566-K','Ñuñoa',120);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Soto','Fernanda','12345678-9','Santiago Centro',60);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Torres','Daniela','77889900-1','Vitacura',50);
INSERT INTO `` (`apellido`,`nombre`,`rutcliente`,`lugar`,`duracion`) VALUES ('Vega','Sebastián','99887766-K','San Bernardo',110);
