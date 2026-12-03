use tienda;

-- Ver qué fabricantes tienen productos sin que salgan repetidos:
-- (En lugar de salirte el 1 cuatro veces y el 2 dos veces, te sale cada número una sola vez).
SELECT DISTINCT id_fabricante
FROM producto;



-- Buscar productos entre 100€ y 300€ (forma corta):
SELECT nombre, precio
FROM producto
WHERE precio BETWEEN 100 AND 300;



-- Sacar los 3 productos más caros de la tienda:
-- 1. (Fíjate en el orden: primero ordenamos de mayor a menor con ORDER BY ... DESC, y luego cortamos los 3 primeros con LIMIT 3).

SELECT nombre, precio
FROM producto
ORDER BY precio DESC
LIMIT 3;





/*1. Ejercicio 1 (DISTINCT): Muestra todos los precios distintos que existen en la tabla producto (si dos productos cuestan 120.00, 
ese precio solo debe aparecer una vez).*/
select distinct precio
from producto;




/*2. Ejercicio 2 (BETWEEN): Muestra el nombre y el precio de todos los productos cuyo precio esté entre 80 y 250 euros (ambos incluidos), 
ordenados por precio de menor a mayor.*/
select nombre, precio
from producto
where precio between 80 and 250 
order by precio asc;




/*3. Ejercicio 3 (LIMIT): Muestra todos los datos (*) de los 4 primeros productos de la tabla producto.*/
select *
from producto 
limit 4;




/*4. Ejercicio 4 (Combo de examen: WHERE + ORDER BY + LIMIT): Muestra el nombre y el precio de los 2 productos más baratos que 
pertenezcan al fabricante con id_fabricante = 2.*/
select nombre, precio
from producto
where id_fabricante = 2
order by precio asc limit 2;




/*5. Ejercicio 1 (DISTINCT): Muestra todos los id_fabricante distintos que aparecen en la tabla producto, ordenados de menor a mayor (ASC). (Pista: solo debe salir cada número de fabricante una vez). */
select distinct id_fabricante
from producto
order by id_fabricante asc;




/*6. Ejercicio 2 (BETWEEN): Muestra todos los datos (*) de los productos cuyo precio esté entre 300 y 800 euros (ambos incluidos).*/
select *
from producto
where precio between 300 and 800;




/*7. Ejercicio 3 (LIMIT): Muestra el nombre y el precio de los 5 primeros productos de la tabla producto.*/
select nombre, precio
from producto limit 5;



/*8. Ejercicio 4 (Combo de examen): Muestra el nombre y el precio del producto más caro de toda la tienda que pertenezca al fabricante con id_fabricante = 1. (Pista: si solo quieres el más caro, el límite es 1 y el orden es DESC).*/
select nombre, precio
from producto 
where id_fabricante = 1
order by precio desc limit 1;



/*1. Reto 1 (Catálogo filtrado y sin repetir): Queremos saber qué códigos de fabricante (id_fabricante) venden productos que cuesten entre 100 y 500 euros (ambos incluidos), pero sin que salga ningún código de fabricante repetido y ordenados de mayor a menor.*/
select distinct id_fabricante
from producto
where precio between 100 and 500
order by id_fabricante desc; -- (Nota importante de examen: si usas DISTINCT, en muchos motores SQL ORDER BY solo te deja ordenar por columnas que sí estén en el SELECT, pero en un SELECT normal sin DISTINCT puedes ordenar por cualquier columna aunque no la muestres).





/*2. Reto 2 (El podio de los monitores): Muestra el nombre y el precio de los 2 monitores más baratos que tenemos en la tienda (es decir, productos que contengan la palabra 'Monitor' en su nombre).*/
select nombre, precio
from productos



/*3. Reto 3 (Limpieza de inventario): Muestra todos los datos (*) de los 3 primeros productos de la tabla que NO pertenezcan al fabricante 1 Y cuyo precio sea superior a 150 euros, ordenados alfabéticamente por nombre (de la A a la Z).*/



/*4. Reto 4 (Búsqueda compleja de examen): Muestra el nombre (con el alias Articulo) y el precio (con el alias Importe) del producto más caro que sea un 'Portátil' (empiece por esa palabra) O un 'Disco' (empiece por esa palabra), siempre y cuando su precio no sea 755.*/




table fabricante;
table producto;

select * from fabricante;
select * from producto;