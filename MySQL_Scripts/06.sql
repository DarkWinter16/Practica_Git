-- Nivel 1: Fácil (Base de datos tienda)

/* Ejercicio 1: Muestra el nombre del producto, su precio y el nombre del fabricante de todos los productos que cuesten menos de 200 €, ordenados del más caro al más barato. */
use tienda;
select p.nombre as Nombre_Producto, p.precio as Precio_Producto, f.nombre as Nombre_Fabricante
from producto p
inner join fabricante f on p.id_fabricante = f.id 
where p.precio < 200
order by p.precio desc;

-- Nivel 2: Media (Base de datos tienda)

/* Ejercicio 2: Muestra el nombre de cada fabricante que tenga productos en la tienda junto con la suma total de los precios de todos sus productos (con alias Valor_Total), mostrando únicamente los fabricantes cuya suma total supere los 500 €, ordenados de mayor a menor valor total. */
use tienda;
select f.nombre as Nombre_Fabricante, sum(p.precio) as Valor_Total
from producto p
inner join fabricante f on p.id_fabricante = f.id 
group by f.id, f.nombre 
having sum(p.precio) > 500
order by sum(p.precio) desc;




-- Nivel 3: Difícil (Base de datos world)

/* Ejercicio 3: Obtén una lista sin duplicados con el nombre del país, el nombre de su ciudad capital (country.Capital = city.ID) y la población de dicha capital, únicamente de aquellos países de América del Sur ('South America') donde se hable 'Spanish' como idioma oficial (IsOfficial = 'T'). */
use world;
select distinct co.Name as Nombre_Pais, ci.Name as Nombre_Ciudad_Capital_Pais, ci.Population as Poblacion_Capital
from country co
inner join city ci on co.Capital = ci.ID 
inner join countrylanguage cl on ci.CountryCode = cl.CountryCode 
where co.Continent = 'South America'
and cl.Language = 'Spanish'
and cl.IsOfficial = 'T';





-- Nivel 4: Ultradifícil (Base de datos world)

/* Ejercicio 4: Muestra los 3 países europeos ('Europe') que tienen más ciudades registradas en la tabla city, siempre y cuando en ese país se hablen al menos 2 idiomas oficiales (IsOfficial = 'T'). Muestra el nombre del país (Pais), la cantidad total de ciudades registradas (Total_Ciudades) y la cantidad de idiomas oficiales (Idiomas_Oficiales), ordenados por el total de ciudades de mayor a menor. */
select co.Name as Nombre_Pais, co.Continent as Nombre_Continente, count( distinct ci.ID) as Total_Ciudades, count(distinct cl.Language) as Total_Idiomas
from country co
inner join city ci on co.Code = ci.CountryCode 
inner join countrylanguage cl on ci.CountryCode = cl.CountryCode 
where co.Continent = 'Europe'
and cl.IsOfficial = 'T'
group by co.Code, co.Name, co.Continent
having count(distinct cl.Language) >= 2
order by Total_Ciudades desc
limit 3;




use tienda;
-- Ejercicios de LEFT JOIN y RIGHT JOIN (Etapa 1: Fácil)

/* 1. Ejercicio 1.1 (LEFT JOIN): Muestra una lista con el nombre de todos los fabricantes (f.nombre) junto con el nombre de sus productos (p.nombre) y su precio (p.precio). Deben aparecer también los fabricantes que no tienen ningún producto (saldrá NULL). */
select f.nombre as Nombre_Fabricante, p.nombre as Nombre_Producto, p.precio as Precio_Producto 
from fabricante f
left join producto p on f.id = p.id_fabricante;


/* 2. Ejercicio 1.2 (LEFT JOIN + IS NULL): Muestra únicamente el ID (f.id) y el nombre (f.nombre) de aquellos fabricantes que no tienen ningún producto registrado en la tienda. */
select f.id as ID_Fabricante, f.nombre as Nombre_Fabricante
from fabricante f
left join producto p on f.id = p.id_fabricante
where p.id IS NULL;



/* 3. Ejercicio 1.3 (RIGHT JOIN): Escribe la misma consulta que en el Ejercicio 1.1 (donde salgan todos los fabricantes, incluidos Huawei y Xiaomi con NULL), pero poniendo esta vez producto p en el FROM y usando RIGHT JOIN fabricante f. */
select f.nombre as Nombre_Fabricante, 
       p.nombre as Nombre_Producto, 
       p.precio as Precio_Producto 
from producto p
right join fabricante f on p.id_fabricante = f.id;





-- Etapa 2: Media! (LEFT JOIN + Agrupaciones en tienda)
-- Ya tienes la teoría dominada al 100%. Resuelve estos 2 ejercicios intermedios en tu DBeaver (USE tienda;):

/* 1. Ejercicio 2.1: Muestra el nombre de todos los fabricantes (f.nombre) junto con la cantidad total de productos que tiene cada uno (con alias Total_Productos), ordenados de mayor a menor cantidad. (Huawei y Xiaomi deben aparecer abajo con un 0). */
use tienda;
select f.nombre as Nombre_fabricante, count(p.id) as Total_Productos
from fabricante f
left join producto p on f.id = p.id_fabricante
group by f.id, f.nombre
order by count(p.id) desc;


/* 2. Ejercicio 2.2: Muestra el nombre de todos los fabricantes (f.nombre) y la suma total de los precios de sus productos (con alias Suma_Precios), mostrando únicamente aquellos fabricantes que no tengan ningún producto registrado o cuya suma total de precios sea inferior a 200 €. (Recuerda: cuando un fabricante no tiene productos, SUM(p.precio) devuelve NULL). */
SELECT f.nombre AS Nombre_Fabricante, SUM(p.precio) AS Suma_Precios
FROM fabricante f
LEFT JOIN producto p ON f.id = p.id_fabricante
GROUP BY f.id, f.nombre
HAVING SUM(p.precio) IS NULL OR SUM(p.precio) < 200;




-- Etapas 3 y 4 de LEFT JOIN (Base de datos world)
-- Ahora damos el salto a Difícil y Ultradifícil usando LEFT JOIN en la base de datos world (USE world;). Recuerda que en estos niveles no te doy pistas de operadores para entrenarte como en el examen real:

/* 1. Ejercicio 3.1 (Difícil): Muestra el nombre de todos los países del continente 'Oceania' junto con el nombre de su ciudad capital (country.Capital = city.ID). Deben aparecer también aquellos países o territorios de Oceanía que no tienen ninguna capital asignada (Capital es NULL en la tabla country), ordenados alfabéticamente por el nombre del país. */
use world;
SELECT co.Name AS Nombre_Pais, ci.Name AS Nombre_Ciudad_Capital
FROM country co
LEFT JOIN city ci ON co.Capital = ci.ID
WHERE co.Continent = 'Oceania'
ORDER BY co.Name ASC;



/* 2. Ejercicio 3.2 (Difícil): Obtén una lista con el nombre y el continente de aquellos países del mundo que no tienen ningún idioma registrado en la tabla countrylanguage. */
select co.Name as Nombre_Pais, co.Continent as Nombre_Continente
from country co
left join countrylanguage cl on co.Code = cl.CountryCode
where cl.Language is null;  -- o tambien puede ser (where co.Code is null) por que ambos tienen KP (Key Primary)




/* 3. Ejercicio 4.1 (Ultradifícil - Reto final de LEFT JOIN): Muestra los 10 países del mundo con menos ciudades registradas en la tabla city (incluyendo aquellos países que tengan 0 ciudades registradas). Muestra el nombre del país (Pais), su continente (Continente) y el total de ciudades registradas (Total_Ciudades), ordenados por el total de ciudades de menor a mayor, y en caso de empate, alfabéticamente por el nombre del país de la A a la Z.*/
select co.Name as Nombre_Pais, 
       co.Continent as Nombre_Continente, 
       count(ci.Name) as Total_Ciudades
from country co
left join city ci on co.Code = ci.CountryCode
group by co.Code, co.Name, co.Continent 
order by count(ci.Name) asc, co.Name asc 
limit 10;


-- Codigo de la AI
SELECT co.Name AS Pais,
       co.Continent AS Continente,
       COUNT(ci.ID) AS Total_Ciudades
FROM country co
LEFT JOIN city ci ON co.Code = ci.CountryCode
GROUP BY co.Code, co.Name, co.Continent
ORDER BY Total_Ciudades ASC, co.Name ASC
LIMIT 10;
-- Codigo de la AI


table producto;
table fabricante;


table city;
table country;
table countrylanguage;
 
describe city;
-- ID
-- Name
-- CountryCode
-- District
-- Population

describe country;
-- Code
-- Name
-- Continent
-- Region
-- SurfaceArea
-- IndepYear
-- Population
-- LifeExpectancy
-- GNP
-- GNPOld
-- LocalName
-- GovernmentForm
-- HeadOfState
-- Capital
-- Code2

describe countrylanguage;
-- CountryCode
-- Language
-- IsOfficial
-- Percentage





































































































































