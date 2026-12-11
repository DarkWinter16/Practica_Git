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



table producto;
table fabricante;






































































































































