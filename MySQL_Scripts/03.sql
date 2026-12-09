/* 1. Ejercicio 1 (DISTINCT + BETWEEN + NOT LIKE): Muestra los id_fabricante sin repetir de los productos cuyo precio esté entre 100 y 600 euros (ambos incluidos), pero que no empiecen por la palabra 'Portátil', ordenados de mayor a menor. */
use tienda;
select distinct id_fabricante
from producto 
where precio between 100 and 600
and nombre not like 'Portatil%'
order by id_fabricante desc;

select * from producto;



/* 2. Ejercicio 2 (AND / OR con paréntesis + ORDER BY múltiple): Muestra el nombre (alias Articulo) y el precio (alias Coste) de los productos que:
	• O bien son del fabricante 2 y cuestan menos de 100 euros.
	• O bien contienen la palabra 'Monitor' o 'Teclado' en cualquier parte de su nombre.
Ordénalos por precio de menor a mayor, y en caso de empate, por nombre de la Z a la A. */
select nombre as Articulo, precio as Coste 
from producto
where (id_fabricante = 2 and precio < 100)
or nombre like '%Monitor%' or nombre like '%Teclado%'
order by precio asc, nombre desc;




/* 3. Ejercicio 3 (LIMIT con desplazamiento): Muestra el nombre y el precio del cuarto producto más caro de toda la tienda. (Recuerda: ORDER BY ... DESC y LIMIT salto, cantidad). */
select nombre, precio 
from producto
order by precio desc limit 3, 1;



/* 4. Ejercicio 4 (INSERT INTO + comprobación): Inserta un nuevo fabricante llamado 'Razer' en la tabla fabricante. Comprueba qué id le ha asignado MySQL y, en una sola sentencia INSERT INTO, añade dos productos para ese fabricante:
	• 'Ratón DeathAdder V3' con precio 79.99
	• 'Auriculares BlackShark V2' con precio 109.90 */
insert into fabricante (nombre) 
values ('Razer'); -- id 14

insert into producto (nombre, precio, id_fabricante)
values ('Raton DeathAdder V3', 79.99, 14),
       ('Auriculares BlackShark V2', 109.90, 14);






/* 1. Reto 1: Necesitamos un listado limpio (sin códigos duplicados) de los códigos de fabricante que vendan artículos que no contengan la palabra 'Pro' ni la palabra 'Gaming' en su nombre, y cuyo coste esté en el tramo de los 200 a los 900 euros (ambos extremos incluidos). El listado debe aparecer ordenado de menor a mayor código. */
select distinct id_fabricante 
from producto
where nombre not like '%Pro%' 
and nombre not like '%Gaming%'
and precio between 200 and 900
order by id_fabricante asc;   -- id/1/2/6/11

select * from producto;


/* 2. Reto 2: Queremos mostrar en pantalla dos columnas llamadas Producto_Seleccionado y Precio_Final con todos los artículos que cumplan alguna de estas dos situaciones:
	• Que su código de fabricante sea el 1 o el 11, siempre y cuando su precio sea superior a 220 euros.
	• Que sean auriculares o ratones (es decir, que empiecen por 'Auriculares' o por 'Ratón'), siempre y cuando cuesten exactamente 120 euros o menos.
Ordena el resultado final del artículo más barato al más caro y, si dos artículos valen exactamente lo mismo, ordénalos alfabéticamente de la A a la Z. */
SELECT nombre AS Producto_Seleccionado, precio AS Precio_Final
FROM producto
WHERE ((id_fabricante = 1 OR id_fabricante = 11) AND precio > 220)
   OR ((nombre LIKE 'Auriculares%' OR nombre LIKE 'Ratón%') AND precio <= 120)
ORDER BY precio ASC, nombre ASC; -- para ver los id_fabricantes temporalmente en el campo SELECT agregamos el id_fabricante parr verificar y luego lo borramos




/* 3. Reto 3: Queremos saber únicamente el nombre y el precio del quinto producto más barato de todo el catálogo, pero excluyendo de la búsqueda cualquier producto del fabricante 2. */
select nombre, precio 
from producto
where id_fabricante != 2
order by precio asc 
limit 4, 1;




/* 4. Reto 4: Queremos sacar el nombre y el precio de los 3 productos más caros que contengan la palabra 'SSD' o 'Disco' en cualquier parte de su descripción, excepto aquellos cuyo precio esté entre 100 y 160 euros (ambos incluidos). */
SELECT nombre, precio
FROM producto
WHERE (nombre LIKE '%SSD%' OR nombre LIKE '%Disco%')
  AND precio NOT BETWEEN 100 AND 160
ORDER BY precio DESC
LIMIT 3;





/* 1. Ejercicio Paréntesis 1 (Caso OR dentro + AND fuera):
Muestra el nombre y el precio de todos los productos que sean un 'Portátil' (empiecen por 'Portátil') o un 'Monitor' (empiecen por 'Monitor'), siempre y cuando su precio no esté entre 200 y 500 euros (ambos incluidos). Ordénalos por precio de mayor a menor. */
SELECT nombre, precio 
FROM producto
WHERE (nombre LIKE 'Portatil%'
OR nombre LIKE 'Monitor%')
AND precio NOT BETWEEN 200 and 500
order by precio desc;




/* 2. Ejercicio Paréntesis 2 (Dos situaciones distintas separadas por OR):
Muestra el nombre, precio e id_fabricante de los productos que cumplan una de estas dos situaciones:
	• O bien pertenecen al fabricante 2 o al fabricante 6, y además cuestan más de 400 euros.
	• O bien contienen la palabra 'USB' o la palabra 'HDMI' en cualquier parte de su nombre, y además cuestan menos de 50 euros.
Ordénalos por id_fabricante de menor a mayor. */
select nombre, precio, id_fabricante
from producto
where ((id_fabricante = 2 or id_fabricante = 6) and precio > 400) or ((nombre like '%USB%' or nombre like '%HDMI%') and precio < 50)
order by id_fabricante asc; -- aqui solo me esta diciendo que del id_fabricante = 2 hay 2 productos que valen mas de 400€ y del id_fabricante = 6
-- hay un producto que que cuesta igual mas de 400€ pero no hay ningun otro fabricante que tenga las palabras USB o HDMI y cuesten menos de 50€ es correcto?

table fabricante;
table producto;



-- Contar con filtro (COUNT + WHERE)
-- Pregunta: ¿Cuántos productos hay en toda la tienda que cuesten menos de 100 euros?
SELECT COUNT(*) AS Productos_Baratos
FROM producto
WHERE precio < 100;



-- Varias matemáticas juntas (SUM, AVG, MIN, MAX)
-- Pregunta: Queremos saber la suma total, la media, el más barato y el más caro de todos los productos del fabricante 2.
SELECT SUM(precio) AS Suma_Total,
       AVG(precio) AS Precio_Medio,
       MIN(precio) AS Mas_Barato,
       MAX(precio) AS Mas_Caro
FROM producto
WHERE id_fabricante = 2;


-- Agrupar por fabricante (GROUP BY + COUNT / SUM)
-- Pregunta: Queremos saber cuánto dinero suman los productos de cada fabricante por separado, ordenados del que más dinero suma al que menos.
SELECT id_fabricante,
       SUM(precio) AS Total_Euros
FROM producto
GROUP BY id_fabricante
ORDER BY Total_Euros DESC; 
/* • ¡OJO! Regla de oro de examen: Si en el SELECT pones una columna normal (id_fabricante) al lado de una función matemática (SUM(precio)), estás obligado a escribir GROUP BY id_fabricante abajo. Si no lo pones, MySQL te da error rojo. */




-- Filtrar grupos ya hechos (GROUP BY + HAVING)
-- Pregunta: Queremos ver cada id_fabricante y cuántos productos tiene, pero solo mostrar los fabricantes que tengan 3 o más productos.
SELECT id_fabricante,
       COUNT(*) AS Cantidad
FROM producto
GROUP BY id_fabricante
HAVING COUNT(*) >= 3;




















































