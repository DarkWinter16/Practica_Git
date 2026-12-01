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






/*Ejercicios de INSERT INTO en DBeaver
Seguimos en tu archivo 01.sql, dentro de la base de datos tienda.*/

/*• Ejercicio 1 (Fácil - Un fabricante nuevo): Inserta un fabricante nuevo en la tabla fabricante (solo tiene la columna nombre) llamado 'Apple'.*/
insert into fabricante(nombre)
values('apple');



/*• Ejercicio 2 (Medio - Un producto nuevo): Inserta un producto nuevo en la tabla producto (columnas: nombre, precio, id_fabricante) con estos datos:
	• Nombre: 'iPhone 16'
	• Precio: 959.99
	• ID del fabricante: 10 (que será el id que MySQL le habrá dado a Apple; si quieres asegurarte antes, haz un SELECT * FROM fabricante; para ver qué número le tocó).*/
insert into producto(nombre, precio, id_fabricante)
values('iphone 16', 959.99, 10);



/*• Ejercicio 3 (Reto - Dos productos de golpe): En una sola instrucción INSERT INTO, inserta dos productos nuevos en la tabla producto para el fabricante 2 (Lenovo):
	• Producto 1: 'Ratón inalámbrico Lenovo', precio 24.50, fabricante 2
	• Producto 2: 'Teclado mecánico Lenovo', precio 79.90, fabricante 2*/
insert into producto(nombre, precio, id_fabricante)
values('raton inalambrico Lenovo', 24.50, 2),
      ('teclado mecanico Lenovo', 79.90, 2);






/*Ejercicios Nuevos de Refuerzo (INSERT INTO)
Seguimos en tu archivo 01.sql, base de datos tienda:*/

/*• Ejercicio 1 (Fácil - Un fabricante nuevo): Inserta un fabricante nuevo en la tabla fabricante llamado 'Sony'. (Recuerda comprobar después con un SELECT qué número de id le asignó MySQL automáticamente, probablemente será el 11).*/
use tienda;
insert into fabricante (nombre)
values ('Sony');



/*• Ejercicio 2 (Medio - Un producto para ese fabricante): Inserta un producto nuevo en la tabla producto para el fabricante que acabas de crear ('Sony', usa el id que te haya salido):
	• Nombre: 'PlayStation 5 Pro'
	• Precio: 799.99
	• ID del fabricante: (el id de Sony)*/
insert into producto (nombre, precio, id_fabricante)
values ('PlayStation 5 Pro', 799.99, 11);



/*• Ejercicio 3 (Reto - Dos productos de golpe para Apple): En una sola instrucción INSERT INTO, mete dos productos nuevos en la tabla producto para el fabricante 10 (Apple):
	• Producto 1: 'AirPods Pro 2', precio 279.00, fabricante 10
	• Producto 2: 'MacBook Air M5', precio 1299.00, fabricante 10 (¡como el tuyo!)*/
insert into producto (nombre, precio, id_fabricante)
values ('AirPods Pro 2', 279.00, 10),
       ('MacBook Air M5', 1499.00, 10);








/*Subimos el nivel: 3 Ejercicios Más Difíciles (Sin pistas paso a paso)
Ahora vas a combinar INSERT INTO con lectura filtrada y ordenada (SELECT + WHERE + LIKE + ORDER BY), y además vas a enfrentarte al orden cambiado de columnas y a un error provocado de clave foránea (para que veas cómo te protege MySQL).*/

/*• Ejercicio 1 (Nivel Medio-Alto - Orden de columnas alterado):
Inserta un producto nuevo en producto, pero en el paréntesis de las columnas pon primero el precio, segundo el fabricante y tercero el nombre: (precio, id_fabricante, nombre).
	• Datos: 'Mando DualSense PS5', precio 69.99, fabricante 11 (Sony). (Ojo con el orden en el que pones los VALUES).*/
insert into producto (precio, id_fabricante, nombre)
values (69.99, 11, 'Mando DualSense PS5');


/*• Ejercicio 2 (Nivel Alto - Inserción múltiple + Consulta combinada):
	1. Mete dos productos nuevos de golpe en producto para el fabricante 11 (Sony):
		• 'Auriculares Sony WH-1000XM5', precio 329.00, fabricante 11
		• 'Monitor Sony INZONE M9', precio 899.00, fabricante 11
	2. Justo debajo, escribe una consulta SELECT que muestre el nombre y el precio de todos los productos del fabricante 11 que cuesten más de 100 euros, ordenados del más caro al más barato.*/
insert into producto (nombre, precio, id_fabricante)
values ('Auriculares Sony WH-1000XM5', 329.00, 11),
       ('Monitor Sony INZONE M9', 899.00, 11);

select nombre, precio
from producto 
where precio > 100 and id_fabricante = 11 
order by precio desc;

 


/*• Ejercicio 3 (Reto Trampa de Integridad - ¡A ver qué pasa!):
Intenta insertar en producto un producto con nombre 'Producto Fantasma', precio 50.00 y id_fabricante = 999 (un fabricante que NO existe). Ejecútalo, lee el error rojo que te saca DBeaver y dime con tus propias palabras por qué crees que MySQL te bloquea esa inserción.*/
insert into producto (nombre, precio, id_fabricante)
values ('', 50.00, 999);
-- no se muy bien lo que dice ahi por que como sabes mi ingles es bajo pero lo que entiendo el
-- motivo del error debe de ser que al campo nombre solo lo estoy dejando entre comillas sin asignarle un nombre 
-- un string y ademas por que el id_fabricantte no existe 






-- Nivel 1: Calentamiento (SELECT, AS, WHERE)

/* Ejercicio 1 (Alias y columnas): Muestra el nombre y el precio de todos los productos de la tabla producto, pero haz que en el resultado las columnas se llamen Producto y Euros.*/
use tienda;
select nombre as Producto, precio as Euros
from producto;



/* Ejercicio 2 (Filtro exacto): Muestra todos los datos (*) de los productos que pertenezcan exactamente al fabricante con id_fabricante = 1.*/
select *
from producto
where id_fabricante = 1;



-- Nivel 2: Combinando filtros y texto (AND, OR, LIKE, ORDER BY)

/* Ejercicio 3 (Rango y orden): Muestra el nombre, precio e id_fabricante de los productos que cuesten entre 150 y 600 euros (ambos incluidos), ordenados del más barato al más caro.*/
select nombre, precio, id_fabricante 
from producto
where precio >= 150 and precio <= 600 
order by precio asc;



/* Ejercicio 4 (Búsqueda de texto + exclusión): Muestra todos los datos de los productos que contengan la palabra 'Monitor' en cualquier parte de su nombre Y cuyo precio sea diferente de 245.99.*/
select *
from producto
where nombre like '%Monitor%' 
and precio != 245.99;



/* Ejercicio 5 (Condición doble con OR): Muestra el nombre y precio de los productos que empiecen por la palabra 'Portátil' O que pertenezcan al fabricante 6, ordenados alfabéticamente por nombre de la Z a la A. */
select nombre, precio
from producto
where nombre like 'Portatil%' 
or id_fabricante = 6 
order by nombre desc;




-- Nivel 3: Inserción y flujo completo (INSERT INTO + SELECT)

/* Ejercicio 6 (Nuevo fabricante): Inserta en la tabla fabricante un nuevo fabricante llamado 'Logitech'. (Recuerda comprobar después con un SELECT * FROM fabricante; qué número de id le ha asignado MySQL).*/
insert into fabricante (nombre)
values ('Logitech');   -- numero asignado 12



/* Ejercicio 7 (Inserción múltiple con orden alterado): En una sola instrucción INSERT INTO, inserta dos productos nuevos en la tabla producto para el fabricante 'Logitech' (usa el id que te haya salido en el ejercicio anterior), pero altera el orden de las columnas en el paréntesis poniendo: (id_fabricante, nombre, precio):
	• Producto 1: 'Ratón MX Master 3S', precio 109.99
	• Producto 2: 'Teclado MX Keys', precio 119.00 */
insert into producto (id_fabricante, nombre, precio)
values (12, 'Raton MX Master 3S', 109.99),
       (12, 'Teclado MX Keys', 119.00);



/* Ejercicio 8 (Comprobación final): Escribe una consulta SELECT que muestre el nombre y el precio de todos los productos del fabricante 'Logitech' (usando su id), ordenados del más caro al más barato. */
select nombre, precio
from producto
where id_fabricante = 12 
order by precio desc;



table fabricante;
table producto;

select * from fabricante;
select * from producto;

describe fabricante;
describe producto;










