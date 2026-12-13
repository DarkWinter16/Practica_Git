
-- BLOQUE A: Operadores por separado (Calentamiento técnico)

/* 1. Ejercicio A1 — Filtros, rangos, texto y paginación (tienda):
Muestra el nombre y el precio de aquellos productos cuyo precio no esté entre 100 € y 400 €, cuyo nombre no contenga la palabra 'Monitor' y cuesten más de 50 €. Ordénalos por precio de mayor a menor y muestra únicamente los 5 primeros (saltándote el primero de todos, es decir, del 2.º al 6.º). */
use tienda;
select nombre, precio
from producto
where precio not between 100 and 400
and nombre not like '%Monitor%'
and precio > 50
order by precio desc 
limit 1, 5;


/* 2. Ejercicio A2 — Inserción de datos e integridad referencial (tienda):
Inserta en una sola sentencia 2 productos nuevos para el fabricante Xiaomi (recuerda mirar primero su id en la tabla fabricante para respetar la FOREIGN KEY), alterando el orden habitual de las columnas en el INSERT INTO (por ejemplo, poniendo primero precio, luego id_fabricante y por último nombre). Después compruébalo con TABLE producto;. */
use tienda;
insert into producto (precio, id_fabricante, nombre)
values (10.00, 9, "Chaleco Lastrado"),
       (20.00, 9, "Mochila");

table producto;
table fabricante;
-- xiaomi id 9


/*3. Ejercicio A3 — Operadores aritméticos, agrupación y HAVING (world):
Calcula por cada continente la densidad de población media de sus países (dividiendo Population / SurfaceArea dentro de AVG) con el alias Densidad_Media y la esperanza de vida máxima (LifeExpectancy) con el alias Max_Vida. Muestra únicamente los continentes cuya densidad media sea mayor de 50 habitantes/km², ordenados de mayor a menor densidad. */
use world;
select Continent as Continentes, avg(Population/SurfaceArea) as Densidad_Media, max(LifeExpectancy) as Max_Vida 
from country
group by Continent
having avg(Population/SurfaceArea) > 50
order by Densidad_Media desc;


/* 4. Ejercicio A4 — Uniones externas y valores vacíos (world):
Muestra el nombre (Name), el continente (Continent) y la población (Population) de todos los países del mundo que no tienen ninguna ciudad registrada en la tabla city. */
use world;
select co.Name as Nombre_Pais , co.Continent as Nombre_Continente, co.Population as Poblacion_Pais
from country co
left join city on co.Code = city.CountryCode
where city.Name is null;   -- preferiblemente poner city.ID por que lleva KP (Key Primary)
 

table city;
table country;

describe city;
describe country;

-- BLOQUE B: Mezclando todo (Fácil -> Medio -> Difícil -> Ultramegadifícil)
-- Fase 1: Fácil (tienda)

/* 5. Ejercicio B1: Muestra el nombre del producto, el nombre de su fabricante, su precio sin IVA (Precio_Base) y su precio final sumándole un 21% de IVA (Precio_Con_IVA), únicamente para productos de 'Asus', 'Lenovo' o 'Crucial' cuyo precio base sea mayor o igual a 120 €, ordenados por el precio con IVA de menor a mayor. */
use tienda;
select p.nombre as Nombre_Producto, 
       f.nombre as Nombre_Fabricante, 
       p.precio as Precio_Base, 
       sum(p.precio * 1.21) as Precio_Con_IVA
from producto p
inner join fabricante f on p.id_fabricante = f.id
where (f.nombre = 'Asus' or f.nombre = 'Lenovo' or f.nombre = 'Crucial') 
and p.precio >= 120
group by p.id_fabricante, p.nombre, p.precio, f.id, f.nombre
order by Precio_Con_IVA asc;

-- No hacía falta usar SUM(...) ni GROUP BY: Como cada producto es una única fila y no te pedían sumar productos distintos entre sí, puedes multiplicar directamente p.precio * 1.21 AS Precio_Con_IVA sin necesidad de SUM() ni de poner un GROUP BY abajo.

-- Codigo de la AI sin Group by
SELECT p.nombre AS Nombre_Producto,
       f.nombre AS Nombre_Fabricante,
       p.precio AS Precio_Base,
       p.precio * 1.21 AS Precio_Con_IVA
FROM producto p
INNER JOIN fabricante f ON p.id_fabricante = f.id
WHERE (f.nombre = 'Asus' OR f.nombre = 'Lenovo' OR f.nombre = 'Crucial')
  AND p.precio >= 120
ORDER BY Precio_Con_IVA ASC;


-- Fase 2: Medio (tienda)

/* 6. Ejercicio B2: Muestra el nombre de todos los fabricantes que existen en la base de datos (tengan productos o no), cuántos productos tiene cada uno (Total_Productos) y el precio más barato de sus productos (Precio_Minimo). Filtra para que únicamente aparezcan los fabricantes que tengan al menos 2 productos o aquellos que no tengan ningún producto registrado, ordenados por Total_Productos de mayor a menor y luego alfabéticamente por fabricante. */
use tienda;
select f.nombre as Nombre_Fabricantes, count(p.nombre) as Total_Productos, min(p.precio) as Precio_Minimo
from producto p
right join fabricante f on p.id_fabricante = f.id 
group by f.id, f.nombre
having count(p.nombre) >= 2
or count(p.id) = 0
order by Total_Productos desc, f.nombre;




-- Fase 3: Difícil (world)

/* 7. Ejercicio B3: Obtén una lista sin duplicados con el nombre del país, su año de independencia (IndepYear), el nombre de su ciudad capital (country.Capital = city.ID) y el idioma hablado, únicamente para países que no pertenezcan a Europa (Continent != 'Europe'), que se independizaran entre 1900 y 1990 (ambos inclusive) y donde se hable 'Spanish' o 'English' (sea oficial o no). Ordénalos por año de independencia de más antiguo a más reciente. */
use world;
select distinct co.Name as Nombre_Pais, 
                co.IndepYear as Ano_Independencia, 
                ci.Name as Nombre_Ciudad_Capital, 
                cl.Language as Idioma
from country co
inner join city ci on co.Capital = ci.ID
inner join countrylanguage cl on co.Code = cl.CountryCode
where co.Continent != 'Europe'
and co.IndepYear between 1900 and 1990
and (cl.Language = 'Spanish'or cl.Language = 'English')
order by Ano_Independencia asc ;



table city;
table country;
table countrylanguage;






-- Fase 4: Ultramegadifícil — El Jefe Final (world)

/* 8. Ejercicio B4: Muestra los 4 países de 'Asia' o 'Africa' cuyo nombre no empiece por la letra 'C', que tengan registrados al menos 5 ciudades en la tabla city y donde se hablen al menos 2 idiomas oficiales (IsOfficial = 'T'). Muestra el nombre del país (Pais), su continente (Continente), la cantidad real de ciudades registradas (Total_Ciudades), la población media de sus ciudades (Media_Pob_Ciudad) y la cantidad real de idiomas oficiales (Total_Idiomas_Oficiales), filtrando además para que la población media de sus ciudades supere los 250.000 habitantes. Ordénalos por Total_Ciudades de mayor a menor y sáltate el primer puesto (mostrando del 2.º al 5.º). */
use world;
select co.Name as Nombre_Pais, 
       co.Continent as Nombre_Continente, 
       count(distinct ci.ID) as Total_Ciudades, 
       avg(ci.Population) as Media_Pob_Ciudad, 
       count(distinct cl.Language) as Total_Idiomas_Oficiales
from country co
inner join city ci on co.Code = ci.CountryCode
inner join countrylanguage cl on co.Code = cl.CountryCode 
where (co.Continent = 'Asia'
or co.Continent = 'Africa')
and co.Name not like 'C%'
and cl.IsOfficial = 'T'
group by co.Code, co.Name, co.Continent
having count(distinct ci.ID) >= 5
and count(distinct cl.Language) >= 2 
and avg(ci.Population) > 150000
order by Total_Ciudades desc 
limit 1, 4;



desc country;
describe country;







/* ¿Cómo funciona USING? (Ejemplo visual en world)

1. Cuándo NO puedes usarlo: En la base de datos tienda, la clave en fabricante se llama id, pero en producto se llama id_fabricante. Como no se llaman igual, estás obligado a usar ON f.id = p.id_fabricante.
2. Cuándo SÍ puedes usarlo: En la base de datos world, la columna del código de país se llama CountryCode tanto en la tabla city como en la tabla countrylanguage. Como tienen el mismo nombre exacto, puedes cambiar el ON por USING (CountryCode): */

USE world;

-- Forma clásica con ON:
SELECT ci.Name AS Ciudad, cl.Language AS Idioma
FROM city ci
JOIN countrylanguage cl ON ci.CountryCode = cl.CountryCode
WHERE ci.CountryCode = 'ESP';

-- Forma corta con USING (hacen exactamente lo mismo):
SELECT ci.Name AS Ciudad, cl.Language AS Idioma
FROM city ci
JOIN countrylanguage cl USING (CountryCode)
WHERE ci.CountryCode = 'ESP';





/* 1. Ejercicio 1 (USING básico): Muestra el nombre de la ciudad (ci.Name) y todos los idiomas que se hablan en su país (cl.Language) para la ciudad de 'Madrid', uniendo city y countrylanguage con USING. */
select ci.Name as Nombre_Ciudad, cl.Language as Idiomas
from city ci
join countrylanguage cl using (CountryCode)
where ci.Name = 'Madrid';



/* 2. Ejercicio 2 (USING + Filtro y agrupación): Muestra el nombre de cada idioma oficial (cl.Language, con cl.IsOfficial = 'T') junto con la cantidad total de ciudades (COUNT(DISTINCT ci.ID)) que pertenecen a países donde ese idioma es oficial, uniendo city y countrylanguage con USING. Ordena el resultado de mayor a menor cantidad de ciudades y muestra solo los 5 primeros. */
select cl.Language as Idioma, count(distinct ci.ID) as Total_Ciudades 
from city ci
join countrylanguage cl using (CountryCode)
where cl.IsOfficial = 'T'
group by cl.Language
order by Total_Ciudades desc
limit 5;




/* ¿Cómo se lee esto línea por línea en español?
1. SELECT f.id, f.nombre FROM fabricante f: "Sácame el ID y el nombre de cada fabricante..."
2. WHERE EXISTS (: "...SOLO SI EXISTE al menos una fila en la siguiente búsqueda:"
3. SELECT 1 FROM producto p: "Busca en la tabla producto..."
4. WHERE p.id_fabricante = f.id: "...un producto cuyo fabricante sea el mismo que estamos mirando fuera..."
5. AND p.precio > 1000 );: "...y que además cueste más de 1000 €." */


SELECT f.id, f.nombre
FROM fabricante f
WHERE EXISTS (
    SELECT 1
    FROM producto p
    WHERE p.id_fabricante = f.id
      AND p.precio > 1000
);



USE tienda;

-- EJEMPLO 1: EXISTS (Fabricantes que SÍ tienen algún producto caro > 1000 €)
-- Lectura: Muestra los fabricantes donde EXISTA al menos un producto suyo que cueste más de 1000 €.
SELECT f.id, f.nombre
FROM fabricante f
WHERE EXISTS (
    SELECT 1
    FROM producto p
    WHERE p.id_fabricante = f.id
      AND p.precio > 1000
);

-- EJEMPLO 2: NOT EXISTS (Fabricantes que NO tienen ningún producto > 1000 €)
-- Lectura: Muestra los fabricantes donde NO EXISTA ningún producto suyo por encima de 1000 € (incluye a Huawei).
SELECT f.id, f.nombre
FROM fabricante f
WHERE NOT EXISTS (
    SELECT 1
    FROM producto p
    WHERE p.id_fabricante = f.id
      AND p.precio > 1000
);



/* 1. Ejercicio 1 (EXISTS): Muestra el id y el nombre de aquellos fabricantes que tienen al menos un producto que cueste más de 500 €. */
select f.id as ID_Fabricante, 
       f.nombre as Nombre_Fabricante  
from fabricante f
where exists (
select 1
from producto p
where p.id_fabricante = f.id 
and p.precio > 500
);


/* 2. Ejercicio 2 (NOT EXISTS): Muestra el id y el nombre de aquellos fabricantes que no tienen ningún producto barato (es decir, que no exista ningún producto suyo que cueste menos de 100 €). */
select f.id as ID_Fabricante, f.nombre as Nombre_Fabricante  
from fabricante f
where not exists (
select 1
from producto p
where p.id_fabricante = f.id 
and p.precio < 100
);


-- EJEMPLO: Fabricantes que SÍ tienen algún producto > 200 € Y ADEMÁS NO tienen ningún producto < 50 €
SELECT f.id, f.nombre
FROM fabricante f
WHERE EXISTS (
    SELECT 1
    FROM producto p
    WHERE p.id_fabricante = f.id
      AND p.precio > 200
)
AND NOT EXISTS (
    SELECT 1
    FROM producto p
    WHERE p.id_fabricante = f.id
      AND p.precio < 50
);


-- Etapa 2: Media (tienda)

/* 1. Ejercicio 2.1 (EXISTS + NOT EXISTS combinados): Muestra el id y el nombre de aquellos fabricantes que SÍ tienen algún producto de 500 € o más (>= 500), pero que NO tienen ningún producto barato de menos de 150 € (< 150). (Pista visual: puedes poner WHERE EXISTS (...) AND NOT EXISTS (...) en la misma consulta). */
select f.id as ID_Fabricante, f.nombre as Nombre_Fabricante 
from fabricante f 
where exists (
select 1
from producto p
where p.id_fabricante = f.id 
and p.precio >= 500
)
and not exists (
select 1
from producto p
where p.id_fabricante = f.id
and p.precio < 150
);




-- Etapa 3: Difícil (world)
-- (Cambia a USE world; en tu script).

/* 2. Ejercicio 3.1: Muestra el nombre (Name) y el continente (Continent) de todos los países de 'Europe' donde exista al menos una ciudad con más de 1.500.000 habitantes, ordenados alfabéticamente por el nombre del país. */
use world;
select co.Name as Nombre_Pais, co.Continent as Nombre_Continente 
from country co
where exists (
select 1
from city ci
where ci.CountryCode = co.Code 
and co.Continent = 'Europe'
and ci.Population > 1500000
order by co.Name 
);


-- Codigo de AI donde indica que tambien es preferible poner (WHERE co.Continent = 'Europe') afuera antes del AND EXISTS 
-- Al igual que poner (ORDER BY co.Name) • También suele ir fuera, al final del todo, después de cerrar el paréntesis de EXISTS.
SELECT co.Name AS Nombre_Pais, co.Continent AS Nombre_Continente
FROM country co
WHERE co.Continent = 'Europe'
  AND EXISTS (
      SELECT 1
      FROM city ci
      WHERE ci.CountryCode = co.Code
        AND ci.Population > 1500000
  )
ORDER BY co.Name ASC;






/* 3. Ejercicio 3.2: Muestra el nombre (Name) y la población (Population) de aquellos países de 'South America' donde no exista ningún idioma oficial (IsOfficial = 'T'). */
select co.Name as Nombre_Pais, co.Population as Poblacion
from country co
where co.Continent = 'South America'
and not exists(
select 1
from countrylanguage cl
where cl.CountryCode = co.Code 
and cl.IsOfficial = 'T'
);


table city;
table country;
table countrylanguage;

-- Etapa 4: Ultradifícil — Reto final del temario (world)

/* 4. Ejercicio 4.1: Muestra el nombre (Name), el continente (Continent) y la esperanza de vida (LifeExpectancy) de los 5 países con mayor esperanza de vida del mundo que cumplan todas estas condiciones:
	• Que tengan al menos una ciudad registrada de más de 500.000 habitantes.
	• Que no se hable 'English' en ese país (ni oficial ni no oficial).
	• Que tengan registrada su esperanza de vida (LifeExpectancy IS NOT NULL). */
use world;
select co.Name as Nombre_Pais, co.Continent as Nombre_Continente, co.LifeExpectancy as Esperanza_Vida
from country co
where co.LifeExpectancy is not null 
and exists (
select 1
from city ci
where ci.CountryCode = co.Code 
and ci.Population > 500000
)
and not exists(
select 1
from countrylanguage cl
where cl.CountryCode = co.Code 
and cl.Language = 'English'
)
order by co.LifeExpectancy desc
limit 5;



select co.Name as Nombre_Pais, ci.Name as Nombre_Ciudad, ci.Population, co.Continent as Nombre_Continente, cl.Language as Idioma
from country co
join city ci on co.Code = ci.CountryCode 
join countrylanguage cl on co.Code = cl.CountryCode
where ci.Population > 5000000;


















































