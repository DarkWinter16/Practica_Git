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
from producto
where nombre like '%Monitor%' order by precio asc limit 2;


/*3. Reto 3 (Limpieza de inventario): Muestra todos los datos (*) de los 3 primeros productos de la tabla que NO pertenezcan al fabricante 1 Y cuyo precio sea superior a 150 euros, ordenados alfabéticamente por nombre (de la A a la Z).*/
SELECT * 
FROM producto
where id_fabricante != 1 and precio > 150 
order by nombre asc limit 3;



/*4. Reto 4 (Búsqueda compleja de examen): Muestra el nombre (con el alias Articulo) y el precio (con el alias Importe) del producto más caro que sea un 'Portátil' (empiece por esa palabra) O un 'Disco' (empiece por esa palabra), siempre y cuando su precio no sea 755.*/
SELECT nombre as Articulo, precio as Importe 
FROM producto
where (nombre like 'Portatil%' or nombre like 'Disco%') 
and precio != 755 
order by precio desc 
limit 1;






-- Retos Nivel "Jefe Final" (Solo con SELECT, DISTINCT, WHERE, AND, OR, !=, LIKE, BETWEEN, ORDER BY, LIMIT)

/*1. Reto 1 (El segundo más caro): Queremos saber el nombre y el precio únicamente del segundo producto más caro de toda la tienda (no el primero, sino el que ocupa el puesto número 2 en precio). (Pista mental: piensa cómo funciona LIMIT cuando le pasas dos números separados por coma, como LIMIT salto, cantidad, o cómo puedes sacar los 2 primeros).
	• Nota de profesor: Como aún no te he enseñado LIMIT offset, count (regla 4: nunca poner algo sin enseñarlo antes), te lo enseño en un segundo aquí mismo antes de que lo hagas:
		• Saltar filas con LIMIT (Paginación) -> LIMIT X, Y + Limit Offset (Límite con desplazamiento): Salta las primeras X filas y te muestra las siguientes Y filas. Por ejemplo, LIMIT 1, 1 salta el 1º y te da solo el 2º.*/
select nombre, precio
from producto
order by precio desc 
limit 1, 1;





/*2. Reto 2 (Filtro cruzado de marcas y rangos): Muestra todos los datos (*) de los productos que cumplan una de estas dos condiciones:
	• O bien pertenecen al fabricante 1 o al fabricante 2, y además cuestan más de 200 euros.
	• O bien son un producto que contiene la palabra 'USB' en cualquier parte de su nombre y su precio está entre 10 y 100 euros.
Ordena el resultado final por id_fabricante de muniversidadenor a mayor, y si empata el fabricante, por precio de mayor a menor. (Sí, puedes poner dos columnas separadas por coma en ORDER BY: ORDER BY col1 ASC, col2 DESC).*/
select *
FROM producto
where ((id_fabricante = 1 or id_fabricante = 2) and precio > 200) 
or (nombre like '%USB%' and precio between 10 and 100)
order by id_fabricante asc, precio desc;




/*3. Reto 3 (Catálogo limpio de gama media-alta): Queremos obtener una lista de códigos de fabricante (id_fabricante) sin repetir, de aquellos fabricantes que tengan productos cuyo precio esté entre 150 y 700 euros, pero excluyendo cualquier producto cuyo nombre empiece por 'Monitor' Y excluyendo también al fabricante número 6. Ordénalos de menor a mayor.*/
SELECT distinct id_fabricante
FROM producto
where id_fabricante between 150 and 700 or (nombre != 'Monitor' 
and id_fabricante != 6)
order by id_fabricante asc;




/*4. Reto 4 (El podio de los accesorios baratos): Muestra el nombre (con alias Producto_Top) y el precio (con alias Precio_Oferta) de los 3 productos más baratos de la tienda que NO sean del fabricante 1 NI del fabricante 2, y cuyo precio sea estrictamente mayor que 50 euros y menor o igual a 300 euros.*/
SELECT nombre AS Producto_Top, precio AS Precio_Oferta
FROM producto
WHERE id_fabricante != 1
  AND id_fabricante != 2
  AND precio > 50
  AND precio <= 300
ORDER BY precio ASC
LIMIT 3;




/* 1. Repaso 1 (INSERT INTO + SELECT): Inserta un nuevo fabricante llamado 'Corsair' en la tabla fabricante. Comprueba qué id le ha asignado MySQL y, a continuación, inserta en la tabla producto el artículo 'Fuente Alimentación 750W' con precio 89.95 asociado a ese nuevo fabricante. */
insert into fabricante (nombre) 
values ('Corsair');
insert into producto (nombre, precio, id_fabricante)
values ('Fuente Alimentacion 750W', 89.95, 13);



/* 2. Repaso 2 (DISTINCT + BETWEEN + NOT LIKE): Muestra los id_fabricante sin repetir que tengan productos con precio entre 50 y 400 euros (ambos incluidos), pero que no empiecen por la palabra 'Disco', ordenados de menor a mayor. */
SELECT DISTINCT id_fabricante
FROM producto
WHERE nombre NOT LIKE 'Disco%' 
and precio BETWEEN 50 and 400 
order by id_fabricante asc;



/* 3. Repaso 3 (AND / OR con paréntesis + ORDER BY múltiple): Muestra el nombre (alias Producto) y el precio (alias Precio_Euros) de los productos que:
	• O bien son del fabricante 1 y cuestan menos de 200 euros.
	• O bien contienen la palabra 'SSD' o 'RAM' en cualquier parte de su nombre.
Ordénalos por precio de mayor a menor, y en caso de empate, por nombre de la A a la Z. */
SELECT nombre as Producto, precio as Precio_Euros
FROM producto
WHERE (id_fabricante = 1 
AND precio < 200 )
or nombre LIKE '%SSD%' or (nombre LIKE '%RAM%')
order by precio desc, nombre asc;




/* 4. Repaso 4 (LIMIT con desplazamiento): Muestra el nombre y el precio del tercer producto más barato de toda la tabla producto. (Recuerda: LIMIT salto, cantidad). */
SELECT nombre, precio 
FROM producto
order by precio asc 
LIMIT 2, 1;


table fabricante;
table producto;

select * from fabricante;
select * from producto;




































