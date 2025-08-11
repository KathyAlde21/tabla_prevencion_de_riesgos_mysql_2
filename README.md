**_<h1 align="center">:vulcan_salute: Base de Datos Asesorias Prevencion Versión 2 :computer:</h1>_**


**<h3>:blue_book: Contexto de la Actividad:</h3>**

<p>Una empresa de asesorías en prevención de riesgos necesita contar con un sistema de información que le permita administrar los principales procesos que se llevan a cabo en ella día a día.</p>
<p>En la unidad anterior, una de las clases más reconocidas fue la clase “Capacitacion”, la que se podía estar asociada a uno o varios asistentes a la instancia. Un modelo de datos que representa esta realidad es el siguiente:</p>

<img src="./img/wireframes/wireframe_bbdd.jpg" alt="Wireframe Base de Datos" style="width: 80%;">

**<h3>:orange_book: Requerimientos:</h3>**

<p>Realice las siguientes consultas sobre la tabla:</p>
<ul>
    <li>Una consulta que despliegue todas las capacitaciones realizadas un lunes, que hayan durado menos de una hora y media.</li>
    <li>Una consulta que despliegue el listado de asistentes, mostrando el apellido y el nombre, y el RUT del cliente, lugar y duración de la capacitación a la que asistió.</li>
    <li>Una consulta que despliegue el listado de capacitaciones mostrando RUT del cliente, día y hora, tales que la cantidad de asistentes registrada en el campo cantasistentes no coincida con la cantidad existente en la tabla Asistentes.</li>
    <li>Una consulta que muestre el listado de capacitaciones que tengan más de tres asistentes registrados en la tabla respectiva. De la tabla de capacitaciones debe mostrar el lugar, la duración, el día y la hora.</li>
</ul>

**<h3>:green_book: Construcción de la Base de Datos:</h3>**

<p>Creando la base de datos con las tablas ventas y clientes:</p>

```SQL
CREATE TABLE capacitacion (
	idcapacitacion INT NOT NULL PRIMARY KEY,
  rutcliente VARCHAR(15) NOT NULL CHECK (rutcliente REGEXP '^[0-9]{7,8}-[1-9kK]{1}$'),
  dia VARCHAR(10) NOT NULL,
  hora CHAR(5) NOT NULL CHECK (hora REGEXP '^[0-2][0-9]:[0-5][0-9]'),
  lugar VARCHAR(50) NOT NULL,
  duracion INT NOT NULL,
  cantidadasistentes INT NOT NULL
);

CREATE TABLE asistentes (
	idasistentes INT NOT NULL PRIMARY KEY,
  nombres VARCHAR(100) NOT NULL,
  edad INT NOT NULL,
  capacitacion_idcapacitacion INT NOT NULL
);
    
ALTER TABLE asistentes
ADD CONSTRAINT asistentes_capacitacion_fk 
FOREIGN KEY ( capacitacion_idcapacitacion )
REFERENCES capacitacion ( idcapacitacion );
```

<p>Alimentando tabla capacitacion:</p>

```SQL
INSERT INTO capacitacion (idcapacitacion, rutcliente, dia, hora, lugar, duracion, cantidadasistentes) 
VALUES
	(1, '12345678-9', 'Lunes', '09:00', 'Santiago Centro', 60, 25),
	(2, '98765432-K', 'Martes', '10:30', 'Providencia', 45, 15),
	(3, '11223344-5', 'Miércoles', '14:00', 'Las Condes', 90, 40),
	(4, '55667788-2', 'Jueves', '16:15', 'La Florida', 30, 12),
	(5, '33445566-K', 'Viernes', '08:45', 'Ñuñoa', 120, 60),
	(6, '77889900-1', 'Sábado', '11:00', 'Vitacura', 50, 20),
	(7, '44556677-3', 'Domingo', '15:30', 'Maipú', 75, 18),
	(8, '22334455-4', 'Lunes', '13:00', 'Peñalolén', 40, 8),
	(9, '99887766-K', 'Miércoles', '09:45', 'San Bernardo', 110, 35),
	(10, '66778899-7', 'Viernes', '17:00', 'Puente Alto', 55, 22);
```

<p>Alimentando tabla asistentes:</p>

```SQL
INSERT INTO asistentes (idasistentes, nombres, edad, capacitacion_idcapacitacion) 
VALUES
	(1, 'Carlos Muñoz', 28, 1),
	(2, 'Fernanda Soto', 35, 1),
	(3, 'Luis Herrera', 42, 2),
	(4, 'Valentina Rojas', 31, 2),
	(5, 'Jorge Martínez', 27, 3),
	(6, 'Camila González', 24, 3),
	(7, 'Rodrigo Pérez', 39, 4),
	(8, 'Paula Contreras', 33, 5),
	(9, 'Andrés Silva', 29, 5),
	(10, 'Daniela Torres', 26, 6),
	(11, 'Matías Fuentes', 37, 7),
	(12, 'María López', 41, 8),
	(13, 'Sebastián Vega', 30, 9),
	(14, 'Claudia Pizarro', 34, 10),
	(15, 'Ignacio Fernández', 32, 10);
```

**<h3>📁 Estructura del Proyecto:</h3>**

```
📁asesorias_prevencion_riesgos_2
├── README.md
└── 📁img
│    ├── 📁wireframes
│    │   └── wireframe_bbdd.jpg
│    ├── consulta_uno.jpg
│    ├── consulta_dos.jpg
│    ├── consulta_tres.jpg
│    ├── consulta_cuatro.jpg
│    ├── consulta_cinco.jpg
│    └── eer_diagram.jpg
└── 📁mysql
    ├── 📁consultas
    │   ├── consulta_uno.sql
    │   ├── consulta_dos.sql
    │   ├── consulta_tres.sql
    │   ├── consulta_cuatro.sql
    │   └── consulta_cinco.sql
    ├── 📁tabla_capacitaciones
    │   ├── creando_tabla_capacitacion.sql
    │   └── ingresando_datos_tabla_capacitacion.sql
    └── 📁tabla_asistentes
        ├── creando_tabla_asistentes.sql
        └── ingresando_datos_tabla_asistentes.sql
```

**<h3>:blue_book: Consultas ejecutadas:</h3>**

1. Capacitaciones de lunes con duración < 90 min.

```SQL
SELECT idcapacitacion, rutcliente, dia, hora, lugar, duracion, cantidadasistentes
FROM capacitacion
WHERE dia = 'Lunes'
  AND duracion < 90;
```
<img src="./img/consulta_uno.jpg" alt="consulta uno" style="width: 80%;">


2. Listado de asistentes con apellido, nombre, RUT del cliente, lugar y duración
(Separamos nombre y apellido desde ```asistentes.nombres``` con ```SUBSTRING_INDEX.```).

```SQL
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
```
<img src="./img/consulta_dos.jpg" alt="consulta dos" style="width: 80%;">

3. Capacitaciones donde no coincide ```cantidadasistentes``` con los registrados en ```asistentes``` (```LEFT JOIN``` para contar 0 cuando no existan asistentes; el ```HAVING``` filtra las discrepancias).

```SQL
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
```
<img src="./img/consulta_tres.jpg" alt="consulta tres" style="width: 80%;">

4. Id del cliente más nombre completo de los que no tienen una dirección registrada.

```SQL
SELECT
  c.idcliente,
  CONCAT(c.nombres, ' ', c.apellidos) AS nombre_completo
FROM clientes c
WHERE c.direccion IS NULL OR c.direccion = '';
```
<img src="./img/consulta_cuatro.jpg" alt="consulta cuatro" style="width: 80%;">


**<h3>:book: EER Diagram:</h3>**

<img src="./img/eer_diagram.jpg" alt="EER Diagram" style="width: 40%;">
