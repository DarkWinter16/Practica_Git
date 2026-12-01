USE tienda;
SELECT * FROM producto;


-- Ver solo el nombre y el precio de los productos:
select nombre, precio from producto;


-- Filtrar los productos que cuesten más de 200 euros:
select nombre, precio from producto where precio > 200;

-- Ver los productos ordenados del más caro al más barato:
select nombre, precio from producto order by precio desc; 




/*Tus Ejercicios Prácticos en DBeaver (Nivel 1 -> Nivel 3)
Abre tu archivo 01.sql en DBeaver (dentro de la base de datos tienda, tabla producto, donde tienes las columnas id, nombre, precio y id_fabricante). Intenta escribir las consultas tú solo usando lo que acabamos de ver:*/

/*• Ejercicio 1 (Fácil - Columnas): Muestra únicamente el nombre y el precio de todos los productos de la tabla producto.*/
use tienda;

select nombre as nombreProducto , precio as nombrePrecio
from producto;


/*• Ejercicio 2 (Fácil - Filtro de número): Muestra todos los datos (*) de los productos que cuesten menos de 150 euros.*/
select *
from producto where precio < 150;



/*• Ejercicio 3 (Medio - Ordenar): Muestra el nombre y el precio de todos los productos, ordenados del más barato al más caro.*/
select nombre, precio
from producto order by precio asc;


/*• Ejercicio 4 (Medio - Filtro + Orden): Muestra el nombre y el precio de los productos que cuesten más de 200 euros, ordenados del más caro al más barato. (Pista: primero va el WHERE y al final el ORDER BY).*/
select nombre, precio
from producto where precio > 200 order by precio desc;



/*• Ejercicio 5 (Reto - Dos condiciones): Muestra todos los datos de los productos que cuesten más de 100 euros Y pertenezcan al fabricante con id_fabricante = 2.*/
select *
from producto where precio > 100 and id_fabricante = 2;





/*5 Ejercicios Nuevos para afianzar AND, OR y comparadores
Seguimos en tu archivo 01.sql de DBeaver, dentro de la base de datos tienda y usando la tabla producto (columnas: id, nombre, precio, id_fabricante).*/

/*• Ejercicio 1 (Practicando AND): Muestra todos los datos (*) de los productos que pertenezcan al fabricante con id_fabricante = 6 Y que cuesten más de 100 euros.*/
select *
from producto 
where precio > 100 and id_fabricante = 6;



/*• Ejercicio 2 (Practicando OR): Muestra el nombre y el precio de los productos que cuesten menos de 70 euros O que cuesten más de 500 euros.*/
select nombre, precio
from producto 
where precio < 70 or precio > 500;



/*• Ejercicio 3 (Practicando >= y <=): Muestra todos los datos de los productos cuyo precio esté entre 100 y 200 euros (ambos incluidos, es decir: precio mayor o igual a 100 Y precio menor o igual a 200).*/
select *
from producto 
where precio >= 100 and precio <= 200;


/*• Ejercicio 4 (Practicando !=): Muestra el nombre y el id_fabricante de todos los productos que NO pertenezcan al fabricante 1 (id_fabricante != 1).*/
select nombre, id_fabricante 
from producto 
where id_fabricante != 1;

/*• Ejercicio 5 (Reto completo - Filtro doble + Orden): Muestra el nombre, precio e id_fabricante de los productos del fabricante 2 O del fabricante 6, y ordénalos del más caro al más barato.*/
select nombre, precio, id_fabricante
from producto 
where id_fabricante = 2 or id_fabricante = 6 order by precio desc;






/*4 Ejercicios de Texto + ORDER BY en DBeaver
Seguimos en tu archivo 01.sql, base de datos tienda, tabla producto (o la tabla fabricante que tiene las columnas id y nombre). ¡A por ellos!*/

/*• Ejercicio 1 (Texto exacto): En la tabla fabricante, muestra todos los datos (*) del fabricante cuyo nombre sea exactamente 'Lenovo'. (Recuerda: textos entre comillas simples ' ' y usar =)*/
select * 
from fabricante 
where nombre = 'Lenovo';


/*• Ejercicio 2 (LIKE al principio): En la tabla producto, muestra el nombre y el precio de todos los productos que empiecen por la palabra 'Impresora' (pista: usa LIKE 'Impresora%').*/
select nombre, precio
from producto 
where nombre like 'Impresora%';

/*• Ejercicio 3 (LIKE en cualquier parte + ORDER BY): En la tabla producto, muestra el nombre y el precio de todos los productos que contengan la palabra 'Disco' en cualquier parte de su nombre, y ordénalos del más barato al más caro.*/
select nombre, precio 
from producto 
where nombre like '%Disco%' 
order by precio asc;

/*• Ejercicio 4 (Reto completo - Texto + Número + Orden): En la tabla producto, muestra el nombre, precio e id_fabricante de los productos que contengan la palabra 'Portátil' Y cuesten menos de 500 euros, ordenados por nombre de la A a la Z (ASC).*/
select nombre, precio, id_fabricante
from producto 
where nombre like'%Portatil%' and precio < 500 
order by nombre asc;






/*3 Ejercicios de INSERT INTO en DBeaver
Seguimos en tu archivo 01.sql, dentro de la base de datos tienda.*/

/*• Ejercicio 1 (Fácil - Un fabricante nuevo): Inserta un fabricante nuevo en la tabla fabricante (solo tiene la columna nombre) llamado 'Apple'.*/



/*• Ejercicio 2 (Medio - Un producto nuevo): Inserta un producto nuevo en la tabla producto (columnas: nombre, precio, id_fabricante) con estos datos:
	• Nombre: 'iPhone 16'
	• Precio: 959.99
	• ID del fabricante: 10 (que será el id que MySQL le habrá dado a Apple; si quieres asegurarte antes, haz un SELECT * FROM fabricante; para ver qué número le tocó).*/



/*• Ejercicio 3 (Reto - Dos productos de golpe): En una sola instrucción INSERT INTO, inserta dos productos nuevos en la tabla producto para el fabricante 2 (Lenovo):
	• Producto 1: 'Ratón inalámbrico Lenovo', precio 24.50, fabricante 2
	• Producto 2: 'Teclado mecánico Lenovo', precio 79.90, fabricante 2*/



table fabricante;
table producto;

select * from fabricante;
select * from producto;











