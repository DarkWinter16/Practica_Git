-- Bloque A: Nivel Fácil (Inspección, Lectura Básica y Filtros Simples)

/* 1. Ejercicio A.1: Muestra la estructura completa de la tabla fabricante (columnas, tipos de datos, claves y si permiten nulos) 
y luego muestra todas sus filas de golpe con el comando más corto que conoces. */
use tienda;
describe fabricante;    -- Para ver la estructura completa (Field, Type, Null, Key, Default, Extra).
table fabricante;   -- (todas las filas y columnas de golpe)

select *
from fabricante;   -- (todas las filas y columnas de golpe) pero codigo mas largo


/* 2. Ejercicio A.2: Muestra todos los nombres de los productos sin que salgan nombres repetidos (DISTINCT). */
select distinct nombre
from producto;

/* 3. Ejercicio A.3: Muestra el nombre y el precio de todos los productos cuyo precio esté entre 120 € y 400 € (ambos incluidos), 
ordenados del más barato al más caro. */
select nombre, precio
from producto
where precio between 120 and 400
order by precio asc;




-- Bloque B: Nivel Medio (Inserción, Paginación y Agrupaciones Básicas)

/* 4. Ejercicio B.1: Inserta en una sola sentencia dos productos nuevos para el fabricante con id_fabricante = 11:
	• "iPad Pro M4" con precio 1199.00
	• "Apple Watch Ultra 2" con precio 899.00
(Nota: No pongas el id manual porque es auto_increment). */
insert into producto (nombre, precio, id_fabricante)
values ("iPad Pro M4", 1199.00, 11),
       ("Apple watch Ultra 2", 899.00, 11);

table producto;



/* 5. Ejercicio B.2: Muestra los 3 productos más caros de toda la tienda, pero saltándote el primero (es decir, 
queremos ver el 2.º, el 3.º y el 4.º más caros).*/
select *
from producto
order by precio desc
limit 1, 3;



/* 6. Ejercicio B.3: Muestra el id_fabricante, el precio más bajo (MIN) y el precio más alto (MAX) de cada fabricante, 
ordenados por id_fabricante de mayor a menor. */
select id_fabricante, min(precio), max(precio)
from producto
group by id_fabricante 
order by id_fabricante desc;




-- Bloque C: Nivel Difícil (Filtros Compuestos, Cálculos y HAVING)

/* 7. Ejercicio C.1: Muestra el id_fabricante y la suma total de precios de sus productos (SumaTotal), teniendo en cuenta solo los productos que no empiecen por "Disco" ni contengan la palabra "Memoria". Quédate únicamente con los fabricantes cuya suma total supere los 600 €. */
select id_fabricante, sum(precio) as SumaTotal 
from producto
where nombre not like 'Disco%' 
and nombre not like '%Memoria%'
group by id_fabricante 
having sum(precio) > 600;



/* 8. Ejercicio C.2: Calcula cuántos productos tiene cada fabricante (TotalProductos) y su precio medio (MediaPrecio), pero contando únicamente los productos que cuesten menos de 500 € o que pertenezcan al fabricante 11. Muestra solo los fabricantes que tengan al menos 2 productos que cumplan esto, ordenados de mayor a menor TotalProductos. */
select id_fabricante, count(*) as TotalProductos, avg(precio) as MediaPrecio
from producto
where precio < 500
or id_fabricante = 11
group by id_fabricante 
having count(*) >= 2
order by TotalProductos desc;



-- Bloque D: Nivel Ultradifícil (Precedencia Lógica, Operaciones y Doble Filtro)

/* 9. Ejercicio D.1: Queremos aplicar un descuento del 10 % (multiplicar el precio por 0.90) a todos los productos cuyo precio original sea mayor o igual a 200 € y que además su nombre contenga "Monitor", "Portátil" o "MacBook". Calcula por cada fabricante cuántos productos entran en esta promoción (EnPromo) y cuál sería el precio medio con el descuento ya aplicado (MediaConDescuento). Muestra únicamente los fabricantes que tengan más de 1 producto en promoción y cuya MediaConDescuento sea inferior a 1000 €. Ordena de menor a mayor MediaConDescuento. */

SELECT 
    id_fabricante, 
    COUNT(*) AS EnPromo, 
    AVG(precio * 0.90) AS MediaConDescuento
FROM producto
WHERE precio >= 200
  AND (nombre LIKE '%Monitor%' OR nombre LIKE '%Portátil%' OR nombre LIKE '%MacBook%')
GROUP BY id_fabricante
HAVING COUNT(*) > 1
   AND AVG(precio * 0.90) < 1000
ORDER BY MediaConDescuento ASC;









-- Nivel 1: Inspección y Lecturas Básicas (Ejercicios 1 al 5)

/* 1. Ejercicio 1: Inspecciona la estructura completa de las tres tablas de la base de datos world (city, country y countrylanguage) 
para conocer los nombres exactos de sus columnas y tipos de datos. */

describe city;
describe country;
describe countrylanguage;

use world;
table city; -- ID/Name/CountryCode/District/Population
table country; -- Code/Name/Continent/Region/SurfaceArea/IndepYear/Population/LifeExpectancy/GNP/GNPOld/LocalName/GovernmentForm/HeadOfState/Capital/Code2
table countrylanguage; -- CountryCode/Language/IsOfficial/Percentage


/* 2. Ejercicio 2: Muestra todas las filas y columnas de la tabla countrylanguage usando el comando más corto posible. */
table countrylanguage ;

/* 3. Ejercicio 3: Muestra todos los continentes (Continent) que existen en la tabla country, pero sin que aparezcan repetidos. */
select distinct Continent
from country;


/* 4. Ejercicio 4: Muestra el nombre (Name), el continente (Continent) y la población (Population) de todos los países que pertenezcan al continente 'Europe'. */
select Name, Continent, Population
from country
where Continent = 'Europe';

/* 5. Ejercicio 5: Muestra el nombre (Name) y el distrito (District) de todas las ciudades de la tabla city cuyo código de país (CountryCode) sea 'ESP', ordenadas alfabéticamente por nombre de ciudad de la A a la Z. */
select Name, District
from city
where CountryCode = 'ESP'
order by name asc;




-- Nivel 2: Filtros Compuestos, Rangos, LIKE y Paginación (Ejercicios 6 al 10)

/* 6. Ejercicio 6: Muestra el nombre (Name) y la esperanza de vida (LifeExpectancy) de los países de la tabla country cuya 
esperanza de vida esté entre 75.0 y 82.0 años (ambos incluidos), ordenados de mayor a menor esperanza de vida. */
select Name, LifeExpectancy
from country
where LifeExpectancy between 75.0 and 82.0
order by LifeExpectancy desc;



/* 7. Ejercicio 7: Muestra las 10 ciudades más pobladas de todo el mundo (tabla city), enseñando su nombre (Name), 
código de país (CountryCode) y población (Population). */
select Name, CountryCode, Population
from city
order by Population desc
limit 10;


/* 8. Ejercicio 8: Muestra las ciudades que ocupan los puestos del 11.º al 15.º en población mundial (es decir, 
sáltate las 10 primeras más pobladas y muestra las 5 siguientes). */
select Name 
from city
order by Population desc
limit 10, 5;


/* 9. Ejercicio 9: Muestra todos los datos de los países (tabla country) cuyo nombre (Name) empiece por 'San ' o termine por 'land'. */
select *
from country
where Name like 'San%'
or Name like '%Land';


/* 10. Ejercicio 10: Muestra el nombre (Name), continente (Continent) y año de independencia (IndepYear) de todos los países de 'Asia' o 'Africa' que se independizaron después del año 1960 (IndepYear > 1960) y que además tengan una población superior a 10000000 (10 millones). (Ojo con la precedencia lógica). */
select Name, Continent, IndepYear
from country
where (Continent = 'Asia'
or Continent = 'Africa')
and IndepYear > 1960
and Population > 10000000;




-- Nivel 3: Funciones de Agregación y Agrupaciones Simples (Ejercicios 11 al 15)

/* 11. Ejercicio 11: Calcula cuántas ciudades en total hay registradas en la tabla city (ponle alias TotalCiudades). */
select count(*) as TotalCiudades
from city;


/* 12. Ejercicio 12: Calcula la suma total de la población mundial (SumaPoblacionMundial), la esperanza de vida media (MediaEsperanzaVida) 
y la superficie (SurfaceArea) más grande (MayorSuperficie) de toda la tabla country. */
SELECT sum(Population) as SumaPoblacionMundial, 
       avg(LifeExpectancy) MediaEsperanzaVida, 
       max(SurfaceArea) as MayorSuperficie
FROM country;


/* 13. Ejercicio 13: Muestra cada continente (Continent) y cuántos países tiene registrados en la tabla country, 
ordenado de mayor a menor cantidad de países. */
SELECT Continent, count(*) as CantidadPaises
FROM country
group by Continent
order by CantidadPaises desc;


/* 14. Ejercicio 14: Muestra cada código de país (CountryCode) de la tabla city y la población total que suman todas sus ciudades registradas, 
ordenado de mayor a menor población. */
select CountryCode, sum(Population) as PoblacionTotal
from city
group by CountryCode 
order by PoblacionTotal desc;



/*15. Ejercicio 15: Muestra cada idioma (Language) de la tabla countrylanguage y en cuántos países se habla (CantidadPaises), 
sacando únicamente los 5 idiomas más extendidos (los que se hablan en más países). */

select Language, count(*) as CantidadPaises
from countrylanguage 
group by Language
order by CantidadPaises desc 
limit 5;



-- Nivel 4: HAVING, Cálculos Matemáticos y Nivel Ultradifícil (Ejercicios 16 al 20)

/* 16. Ejercicio 16: Muestra cada continente (Continent) y la población media de sus países (MediaPoblacion), pero teniendo en cuenta solo los países con más de 1000000 (1 millón) de habitantes. Además, muestra únicamente los continentes cuya media resultante supere los 20000000 (20 millones). */
select Continent, avg(Population) as MediaDePoblacion
from country
where Population > 1000000
group by Continent 
having avg(Population) > 20000000 ;


/* 17. Ejercicio 17: En la tabla city, muestra cada código de país (CountryCode) y cuántas ciudades tiene (TotalCiudades), pero contando solo ciudades que tengan más de 500000 (medio millón) de habitantes. Quédate únicamente con los países que tengan al menos 5 ciudades de ese tamaño y ordénalos de mayor a menor cantidad. */
select CountryCode, count(*) as TotalCiudades
from city
where Population > 50000
group by CountryCode 
having count(*) >= 5
order by TotalCiudades desc;




/* 18. Ejercicio 18: Calcula la densidad de población (dividiendo Population / SurfaceArea) de cada país en la tabla country. Muestra el nombre del país (Name), su continente (Continent) y su densidad (DensidadPoblacion), filtrando solo países con superficie mayor que 0 (SurfaceArea > 0) y que pertenezcan a 'Europe' o 'North America'. Saca los 5 países más densamente poblados. */
select Name, Continent, Population/SurfaceArea as DensidadPoblacion
from country
where SurfaceArea > 0
and (Continent = 'Europe'
or Continent = 'North America')
order by DensidadPoblacion desc
limit 5;




/* 19. Ejercicio 19: En la tabla countrylanguage, muestra cada código de país (CountryCode) y cuántos idiomas oficiales (IsOfficial = 'T') tiene registrados, pero solo para aquellos países que tengan más de 2 idiomas oficiales. */
select CountryCode, count(*) as IdiomasOficiales
from countrylanguage
where IsOfficial = 'T'
group by CountryCode 
having count(*) > 2;


describe countrylanguage;


/* 20. Ejercicio 20 (Reto Final Ultradifícil): En la tabla country, queremos analizar el Producto Nacional Bruto (GNP) de los países cuya forma de gobierno (GovernmentForm) contenga la palabra 'Republic' y que además pertenezcan a 'South America', 'Europe' o 'Asia'. Calcula por cada continente: cuántos países cumplen esto (TotalPaises), la suma total de su GNP (SumaGNP) y la diferencia entre el GNP más alto y el más bajo (AmplitudGNP). Muestra únicamente los continentes que tengan más de 5 países cumpliendo esto y cuya SumaGNP sea mayor que 500000, ordenados de mayor a menor AmplitudGNP. */
select Continent, count(*) as TotalPaises, 
                  sum(GNP) as SumaTotalGNP, 
                  max(GNP) - min(GNP) as AmplitudGNP 
from country
where GovernmentForm like '%Republic%'
and (Continent = 'South America'
or Continent = 'Europe'
or Continent = 'Asia')
group by Continent 
having count(*) > 5
and sum(GNP) > 500000
order by AmplitudGNP desc;






-- ¿Cómo se lee esto línea por línea?
/* 1. SELECT p.nombre, f.nombre: "Tráeme la columna nombre de la tabla p y la columna nombre de la tabla f" (Como ambas tablas tienen una columna llamada nombre, estamos obligados a poner p. y f. delante para que MySQL sepa a cuál nos referimos).
2. FROM producto p: "Empieza mirando la tabla producto, a la que a partir de ahora llamaremos p" (Esta es tu tabla izquierda).
3. INNER JOIN fabricante f: "Únela solo con las filas que tengan pareja en la tabla fabricante, a la que llamaremos f" (Esta es tu tabla derecha).
4. ON p.id_fabricante = f.id: "La condición para emparejarlas es que el número en id_fabricante (de producto) sea igual al número en id (de fabricante)". */

SELECT p.nombre, f.nombre
FROM producto p
INNER JOIN fabricante f ON p.id_fabricante = f.id;



USE tienda;

-- EJEMPLO 1: INNER JOIN (Solo muestra los que tienen pareja en ambos lados)
-- Lectura: Muestra productos y fabricantes que estén emparejados.
SELECT p.nombre AS producto, p.precio, f.nombre AS fabricante
FROM producto p
INNER JOIN fabricante f ON p.id_fabricante = f.id;


-- EJEMPLO 2: LEFT JOIN (Manda la tabla de la izquierda: producto)
-- Lectura: Muestra TODOS los productos, aunque alguno no tuviera fabricante asignado.
SELECT p.nombre AS producto, f.nombre AS fabricante
FROM producto p
LEFT JOIN fabricante f ON p.id_fabricante = f.id;


-- EJEMPLO 3: RIGHT JOIN (Manda la tabla de la derecha: fabricante)
-- Lectura: Muestra TODOS los fabricantes, incluso aquellos que NO tienen ningún producto en la tienda (saldrá NULL en producto).
SELECT p.nombre AS producto, f.nombre AS fabricante
FROM producto p
RIGHT JOIN fabricante f ON p.id_fabricante = f.id;


-- EJEMPLO 4: Truco clásico de examen con LEFT/RIGHT JOIN + IS NULL
-- Lectura: Muestra SOLO los fabricantes que no tienen ningún producto registrado.
SELECT f.nombre AS fabricante_sin_productos
FROM fabricante f
LEFT JOIN producto p ON f.id = p.id_fabricante
WHERE p.id IS NULL;



FROM  tabla_A   LEFT JOIN   tabla_B
     (IZQUIERDA)           (DERECHA)

table producto;
table fabricante;




/* 1. Ejercicio 1: Muestra una lista con el nombre de cada producto, su precio y el nombre del fabricante que lo produce 
(usando alias de tabla p para producto y f para fabricante). */
select p.nombre as Producto, p.precio, f.nombre as Fabricante
from producto p 
inner join fabricante f on p.id_fabricante = f.id;



/* 2. Ejercicio 2: Obtén el nombre del producto y su precio, pero únicamente de aquellos productos cuyo fabricante sea 
'Lenovo' o 'Asus'. */
select p.nombre , p.precio, f.nombre
from producto p 
inner join fabricante f on p.id_fabricante = f.id
where f.nombre like '%Lenovo%'
or f.nombre like '%Asus%';



/* 3. Ejercicio 3: Lista el nombre del producto (con alias de columna Producto), el precio (Precio) y el nombre del fabricante 
(Fabricante), ordenados alfabéticamente por el fabricante de la A a la Z, y en caso de empate, por el precio de mayor a menor. */
select p.nombre as Producto, p.precio as Precio, f.nombre as Fabricante
from producto p
inner join fabricante f on p.id_fabricante = f.id
order by Fabricante asc, Precio desc;






-- Etapa 1: Fácil (Base de datos tienda — 2 tablas y filtros)

/* 1. Ejercicio 1.1: Muestra el nombre del producto, su precio y el nombre del fabricante de todos los productos que cuesten entre 100 € y 500 € (ambos inclusive), ordenados por precio de menor a mayor. */
use tienda;
select p.nombre as Nombre_Producto, p.precio as Precio_Producto, f.nombre as Nombre_Fabricante
from producto p
inner join fabricante f on p.id_fabricante = f.id 
where p.precio between 100 and 500
order by p.precio asc;


/* 2. Ejercicio 1.2: Lista el nombre de todos los productos (sin repetir nombres si los hubiera) cuya marca contenga la letra 'o' en cualquier posición y cuyo precio sea mayor o igual a 150 €. */
select distinct p.nombre as Nombre_Producto, f.nombre as Nombre_Marca_Fabricante
from producto p
inner join fabricante f on p.id_fabricante = f.id 
where f.nombre like '%o%'
and p.precio >= 150; 




-- Etapa 2: Media (Base de datos tienda — INNER JOIN + Agrupaciones)

/* 3. Ejercicio 2.1: Calcula cuántos productos tiene cada fabricante (solo de los fabricantes que sí tienen productos en la tienda). Muestra el nombre del fabricante y la cantidad total de productos con el alias Cantidad, ordenados de mayor a menor cantidad. */
select f.nombre as Nombre_Fabricante, count(*) as Cantidad
from producto p 
inner join fabricante f on p.id_fabricante = f.id 
group by f.id, f.nombre 
order by Cantidad desc; 



/* 4. Ejercicio 2.2: Muestra el nombre del fabricante, el precio más caro (Precio_Maximo) y el precio medio (Precio_Medio) de sus productos, únicamente para aquellos fabricantes cuyo precio medio supere los 300 €. */
select f.nombre as Nombre_Fabricante, max(p.precio) as Precio_Maximo, avg(p.precio) as Precio_Medio  
from producto p
inner join fabricante f on p.id_fabricante = f.id 
group by f.id, f.nombre 
having avg(p.precio) > 300;


table fabricante;



-- Etapa 3: Difícil (Base de datos world — Unión de 3 tablas)
-- (Cambia a USE world; en tu script. Si no recuerdas las columnas exactas de city, country y countrylanguage, usa DESCRIBE antes de empezar).

/* 5. Ejercicio 3.1: Muestra el nombre de la ciudad, el nombre del país al que pertenece y los idiomas oficiales (IsOfficial = 'T') que se hablan en ese país, únicamente para ciudades de 'Spain' con más de 500.000 habitantes. */
use world;

table city;
table country;
table countrylanguage;

describe city; 
/* ID  
 Name
 CountryCode
 District
 Population */

describe country; 
/* Code
Name
Continent
Region
SurfaceArea
IndepYear
Population
LifeExpectancy
GNP
GNPOld
LocalName
GovernmentForm
HeadOfState
Capital
Code2 */

describe countrylanguage;
 /* CountryCode
Language
IsOfficial
Percentage */


SELECT ci.Name AS Nombre_Ciudad, co.Name AS Nombre_Pais, cl.Language AS Idiomas_Oficiales
FROM city ci
INNER JOIN country co ON ci.CountryCode = co.Code
INNER JOIN countrylanguage cl ON co.Code = cl.CountryCode
WHERE co.Name = 'Spain'
  AND ci.Population > 500000
  AND cl.IsOfficial = 'T';




/* 6. Ejercicio 3.2: Obtén una lista sin duplicados con el nombre del continente, el nombre del país y la población de su ciudad capital (country.Capital = city.ID), filtrando solo los países de Europa ('Europe') donde se hable 'English' (sea oficial o no). */
SELECT DISTINCT co.Continent AS Nombre_Continente,
                co.Name AS Nombre_Pais,
                ci.Population AS Poblacion_Capital
FROM country co
INNER JOIN city ci ON co.Capital = ci.ID
INNER JOIN countrylanguage cl ON co.Code = cl.CountryCode
WHERE co.Continent = 'Europe'
  AND cl.Language = 'English';



-- Etapa 4: Ultradifícil (Base de datos world — Reto final de examen)

/* 7. Ejercicio 4.1: Muestra los 5 países del continente asiático ('Asia') que tienen más población urbana sumando todas sus ciudades registradas en la tabla city, siempre y cuando en ese país se hable al menos 3 idiomas distintos (oficiales o no). Muestra el nombre del país (Pais), el total de idiomas que se hablan (Total_Idiomas) y la suma de habitantes de sus ciudades (Poblacion_Urbana), ordenados por población urbana de mayor a menor. */
SELECT co.Name AS Pais,
       COUNT(DISTINCT cl.Language) AS Total_Idiomas,
       SUM(DISTINCT ci.Population) AS Poblacion_Urbana
FROM country co
INNER JOIN city ci ON co.Code = ci.CountryCode
INNER JOIN countrylanguage cl ON co.Code = cl.CountryCode
WHERE co.Continent = 'Asia'
GROUP BY co.Code, co.Name
HAVING COUNT(DISTINCT cl.Language) >= 3
ORDER BY Poblacion_Urbana DESC
LIMIT 5;




















































