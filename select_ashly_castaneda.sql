/*1. mostrar los datos de las regiones*/
SELECT
	*
FROM
	regiones;
	
/*2. mostrar datos de municipios*/
SELECT
	*
FROM
	municipios;
	
/*3. Mostrar todos los municipios ordenados por código de departamento*/
SELECT
	*
FROM
	municipios
ORDER BY cod_depto ASC;

/*4. Listar los datos de todos los departamentos que pertenecen a la región con nombre SurOriental*/
SELECT
	d.*
FROM
	departamentos d
INNER JOIN regiones r 
ON d.cod_region = r.cod_region
WHERE
	r.nombre = 'SurOriental';
	
/*5. seleccionar a los ciudadanos que pertenecen al municipio con nombre Quetzaltenango, y mostrar los siguientes datos: dpi, nombre, apellido, direccion y telefono movil*/
SELECT 
	m.nombre_municipio, c.dpi, CONCAT(c.apellido, ', ', c.nombre) AS nombre_completo, c.direccion, c.tel_movil
FROM
	ciudadanos c
INNER JOIN municipios m
ON c.cod_muni = m.cod_muni
WHERE
	m.nombre_municipio = 'Quetzaltenango';
	
/*6. Mostrar todos los datos de los ciudadanos que tiene el apellido Pérez*/
SELECT
	*
FROM
	ciudadanos 
WHERE 
	apellido LIKE '%Perez%' OR apellido LIKE '%Pérez%';
	
/*7. Listar a todos los departamentos ordenados por código de región*/
SELECT 
	*
FROM
	departamentos
ORDER BY cod_region ASC;

/*8. Mostrar los datos de todos los ciudadanos que pertenecen al departamento Escuintla, ordenar
los datos por código de municipio y apellido*/
SELECT
	c.*
FROM
	ciudadanos c
INNER JOIN municipios m 
ON c.cod_muni = m.cod_muni
INNER JOIN departamentos d
ON m.cod_depto = d.cod_depto
WHERE
	d.nombre_depto = 'Escuintla'
ORDER BY
	c.cod_muni ASC, c.apellido ASC;

/*9. Obtener todos los municipios que finalizan con la letra z*/
SELECT
	*
FROM
	municipios
WHERE
	nombre_municipio LIKE '%z';
	
/*10. 10. Mostrar dpi, nombre completo (concatenar nombre y apellido) y teléfono móvil de los
ciudadanos del municipio Mixco, ordenar los datos por apellido de forma descendente*/
SELECT
	m.nombre_municipio, dpi, CONCAT(apellido,', ', nombre) AS nombre_completo, tel_movil
FROM
	ciudadanos c
INNER JOIN municipios m
ON c.cod_muni = m.cod_muni
WHERE 
	m.nombre_municipio = 'Mixco'
ORDER BY
	c.apellido DESC;

/*11. Mostrar todos los ciudadanos que poseen nivel Maestría y pertenecen al departamento
Guatemala, ordenar los datos por código de municipio y apellido*/
SELECT
	c.*
FROM
	ciudadanos c
INNER JOIN nivelesacademicos n
ON c.cod_nivel_acad = n.cod_nivel_acad
INNER JOIN municipios m
ON c.cod_muni = m.cod_muni
INNER JOIN departamentos d
ON m.cod_depto = d.cod_depto
WHERE
	n.nombre = 'Magister' AND d.nombre_depto = 'Guatemala'
ORDER BY 
	c.cod_muni ASC, c.apellido ASC;
	