/* 1. Ejercicio 1 (COUNT + WHERE): Cuenta cuántos productos en total existen en la tabla producto 
cuyo precio sea mayor o igual a 200 euros. Ponle el alias Productos_Caros. */
select count(*) as Productos_Caros
from producto
where precio >= 200;



/* 2. Ejercicio 2 (SUM, AVG, MIN, MAX): En una sola consulta, calcula el precio total (SUM), 
el precio medio (AVG), el precio mínimo (MIN) y el precio máximo (MAX) de todos los productos que pertenezcan al fabricante 1. */
select sum(precio), avg(precio), min(precio), max(precio)
from producto
where id_fabricante = 1;



/* 3. Ejercicio 3 (GROUP BY + COUNT): Muestra cada id_fabricante junto con la cantidad total de 
productos que tiene cada uno (COUNT(*)), ordenados de mayor a menor cantidad de productos. */
SELECT id_fabricante, count(*)
FROM producto
group by id_fabricante
order by count(*) desc;



/*4. Ejercicio 4 (GROUP BY + AVG): Muestra cada id_fabricante y el precio medio (AVG(precio)) de sus productos. */
SELECT id_fabricante, avg(precio)  
FROM producto
group by id_fabricante;



/* 5. Ejercicio 5 (GROUP BY + HAVING): Muestra los id_fabricante y el precio medio de sus productos, 
pero solo de aquellos fabricantes cuyo precio medio sea superior a 200 euros. */
select id_fabricante, avg(precio)
from producto
group by id_fabricante 
having avg(precio) > 200;




/* 1. Refuerzo 1 (GROUP BY + SUM + ORDER BY): Muestra cada id_fabricante y la suma total de los precios de sus productos (SUM(precio) AS Total_Inventario), 
ordenados del fabricante que tiene más dinero en inventario al que menos. */
select id_fabricante, sum(precio) as Total_Inventario
from producto
group by id_fabricante
order by Total_Inventario desc;



/* 2. Refuerzo 2 (WHERE + GROUP BY + COUNT): Cuenta cuántos productos tiene cada fabricante (COUNT(*) AS Cantidad), 
pero teniendo en cuenta únicamente los productos que cuesten más de 100 euros. (Pista: precio > 100 no lleva función matemática, así que va antes de agrupar). */
SELECT id_fabricante, COUNT(*) AS Cantidad
FROM producto
WHERE precio > 100
GROUP BY id_fabricante;



/* 3. Refuerzo 3 (GROUP BY + HAVING + MAX): Muestra cada id_fabricante y el precio de su producto más caro (MAX(precio) AS Producto_Mas_Caro), 
pero solo de aquellos fabricantes cuyo producto más caro cueste más de 500 euros, ordenados de mayor a menor precio. */
select id_fabricante, max(precio) as Producto_Mas_Caro
from producto
group by id_fabricante
having max(precio)> 500
order by Producto_Mas_Caro desc;



/* 1. Refuerzo 1 (GROUP BY + SUM + ORDER BY): Muestra cada id_fabricante y la suma total de los precios de sus productos (SUM(precio) AS Total_Inventario), 
ordenados del fabricante que tiene más dinero en inventario al que menos. */
select id_fabricante, sum(precio) as Total_Inventario
from producto
group by id_fabricante 
order by Total_Inventario desc;



/* 2. Refuerzo 2 (WHERE + GROUP BY + COUNT): Cuenta cuántos productos tiene cada fabricante (COUNT(*) AS Cantidad), 
pero teniendo en cuenta únicamente los productos que cuesten más de 100 euros.*/
select id_fabricante, count(*) as Cantidad
from producto
where precio > 100
group by id_fabricante;



/* 3. Refuerzo 3 (GROUP BY + HAVING + MAX): Muestra cada id_fabricante y el precio de su producto más caro (MAX(precio) AS Producto_Mas_Caro), 
pero solo de aquellos fabricantes cuyo producto más caro cueste más de 500 euros, ordenados de mayor a menor precio. */
select id_fabricante, max(precio) as ProductoMasCaro
from producto
group by id_fabricante 
having max(precio) > 500
order by ProductoMasCaro desc;



/* 4. Refuerzo 4 (WHERE + GROUP BY + HAVING — El combo estrella de examen): Muestra cada id_fabricante y cuántos productos tiene (COUNT(*) AS Total_Productos), 
teniendo en cuenta únicamente los productos cuyo precio sea inferior a 600 euros, y mostrando al final solo aquellos fabricantes que tengan al menos 2 productos dentro de ese criterio. */
select id_fabricante, count(*) as Total_Productos
from producto
where precio < 600
group by id_fabricante
having count(*) >= 2;


SELECT id_fabricante, nombre, precio
FROM producto
WHERE precio < 600
ORDER BY id_fabricante;



/* 5. Refuerzo 5 (MIN + MAX + GROUP BY + HAVING): Muestra cada id_fabricante, el precio de su producto más barato (MIN(precio) AS Mas_Barato) 
y el de su producto más caro (MAX(precio) AS Mas_Caro), pero solo de los fabricantes cuyo producto más barato cueste más de 100 euros. */
SELECT id_fabricante, min(precio) as MasBarato, max(precio) as MasCaro
FROM producto
group by id_fabricante 
having min(precio) > 100;




/* 1. Ejercicio 1 (Filtros + Agrupación + Filtro de grupo): Muestra el identificador de cada fabricante y la media de precio de sus productos, pero solo teniendo en cuenta los productos que cuestan 100 € o más. Además, muestra únicamente los fabricantes cuya media resultante supere los 200 €. Ordena el resultado de mayor a menor media. */
SELECT id_fabricante, AVG(precio) AS MediaDePrecio
FROM producto
WHERE precio >= 100
GROUP BY id_fabricante
HAVING AVG(precio) > 200
ORDER BY MediaDePrecio DESC;


select nombre, precio, id_fabricante
from producto
where precio >= 100 and precio > 200
order by id_fabricante;



/* 2. Ejercicio 2 (Conteo condicionado + Ordenación): Necesitamos saber cuántos productos tiene cada fabricante que no sean ni "Monitor" ni "Portátil" (en su nombre). Muestra el identificador del fabricante y la cantidad total de esos productos, siempre y cuando el fabricante tenga más de 1 producto que cumpla esa condición. */
SELECT id_fabricante, COUNT(*) AS CantidadProductos
FROM producto
WHERE nombre NOT LIKE '%Monitor%'
  AND nombre NOT LIKE '%Portátil%'
GROUP BY id_fabricante
HAVING COUNT(*) > 1
ORDER BY CantidadProductos DESC;



/* 3. Ejercicio 3 (Análisis completo con alias y límites): Obtén el identificador del fabricante, el precio más bajo, el precio más alto y la diferencia entre el más caro y el más barato (ponle un alias claro a esta columna) de todos los productos cuyo nombre contenga la letra "a". Muestra solo los 2 fabricantes con mayor diferencia de precio. */
SELECT 
    id_fabricante, 
    MIN(precio) AS PrecioMinimo, 
    MAX(precio) AS PrecioMaximo, 
    MAX(precio) - MIN(precio) AS DiferenciaPrecio
FROM producto
WHERE nombre LIKE '%a%'
GROUP BY id_fabricante
ORDER BY DiferenciaPrecio DESC
LIMIT 2;


/* 1. Ejercicio 1.1: Muestra el precio total (la suma de todos los precios) de todos los productos que hay en la tabla producto. Ponle un alias claro a la columna resultante. */
select sum(precio) as PrecioTotal
from producto;


/* 2. Ejercicio 1.2: Muestra el identificador de cada fabricante (id_fabricante) y cuántos productos tiene cada uno en total. */
SELECT id_fabricante, COUNT(*) AS TotalProductos
FROM producto
GROUP BY id_fabricante;



/* 3. Ejercicio 1.3: Muestra el identificador de cada fabricante y el precio de su producto más caro. */
SELECT id_fabricante, MAX(precio) AS PrecioMaximo
FROM producto
GROUP BY id_fabricante;


/* 4. Ejercicio 1.4: Muestra el identificador de cada fabricante y el precio medio (AVG) de sus productos, ordenado de menor a mayor precio medio. */
select id_fabricante, avg(precio) MediaDePrecio
from producto
group by id_fabricante 
order by MediaDePrecio asc;


/*1. Ejercicio 2.1: Muestra el identificador de cada fabricante y el precio total (la suma) de todos sus productos, pero únicamente para aquellos fabricantes cuya suma total de precios supere los 500 €. Ordena de mayor a menor suma.*/
select id_fabricante, sum(precio) as SumaTotal
from producto
group by id_fabricante
having sum(precio) > 500
order by SumaTotal desc;



/*2. Ejercicio 2.2: Muestra el identificador de cada fabricante y cuántos productos tiene cuyo precio esté entre 50 € y 300 € (ambos incluidos). */
select id_fabricante, count(*) as CantidadDeProductos
from producto
where precio between 50 and 300
group by id_fabricante;



/*3. Ejercicio 2.3: Calcula el precio medio (AVG) y el precio más bajo (MIN) de cada fabricante, pero teniendo en cuenta solo los productos que no empiecen por la letra "M". Muestra únicamente los fabricantes cuyo precio más bajo (de esos productos filtrados) sea mayor o igual a 100 €. */
select id_fabricante, avg(precio) as MediaDePrecio, min(precio) as MinimoDePrecio
from producto
where nombre not like 'M%'
group by id_fabricante 
having min(precio) >= 100;



/*4. Ejercicio 2.4: Muestra el identificador de cada fabricante y la cantidad de productos que tiene, pero solo si el fabricante tiene al menos 2 productos registrados en la tabla. Ordena el resultado mostrando primero los que más productos tienen y, en caso de empate, por el identificador del fabricante de menor a mayor.*/

select id_fabricante, count(*) as TotalProductos
from producto
group by id_fabricante 
having count(*) >= 2
order by TotalProductos desc, id_fabricante asc;





/* 1. Ejercicio 3.1: Muestra el identificador de cada fabricante, el precio medio y la suma total de sus productos, pero teniendo en cuenta únicamente los productos cuyo precio sea superior a 50 € y que además no pertenezcan al fabricante 1 ni al fabricante 3. Quédate solo con los fabricantes cuya suma total resultante supere los 400 € y ordénalos de mayor a menor precio medio. */
select id_fabricante, avg(precio) as MediaDePrecio, sum(precio) as SumaDePrecio
from producto
where precio > 50
and id_fabricante != 1
and id_fabricante != 3
group by id_fabricante 
having sum(precio) > 400
order by MediaDePrecio desc;



/* 2. Ejercicio 3.2: Necesitamos ver los 3 fabricantes con mayor amplitud de precios (la diferencia entre su producto más caro y su producto más barato), pero solo analizando productos cuyo nombre contenga la letra "o" o la letra "e" (en cualquier posición). Excluye del resultado final a aquellos fabricantes cuya diferencia de precio sea 0 (es decir, que solo tengan un producto o todos cuesten lo mismo). */
SELECT id_fabricante, MAX(precio) - MIN(precio) AS DiferenciaDePrecio
FROM producto
WHERE nombre LIKE '%o%'
   OR nombre LIKE '%e%'
GROUP BY id_fabricante
HAVING MAX(precio) - MIN(precio) != 0
ORDER BY DiferenciaDePrecio DESC
LIMIT 3;




/* 3. Ejercicio 3.3: Muestra el identificador de cada fabricante y el número de productos que tiene, siempre y cuando el producto sea de las marcas "Asus", "Lenovo" o "Samsung" (búscalo en el nombre del producto) o cueste exactamente 180 €. Filtra para mostrar solo los fabricantes que cumplan tener al menos 2 productos tras aplicar esas condiciones, ordenados por cantidad de productos de mayor a menor. */
SELECT id_fabricante, COUNT(*) AS CantidadTotal
FROM producto
WHERE nombre LIKE '%Asus%'
   OR nombre LIKE '%Lenovo%'
   OR nombre LIKE '%Samsung%'
   OR precio = 180
GROUP BY id_fabricante
HAVING COUNT(*) >= 2
ORDER BY CantidadTotal DESC;





/* 1. Ejercicio 4.1 (Precedencia lógica + Agregación + Doble filtro): Muestra el identificador de cada fabricante, cuántos productos tiene (TotalProductos) y el precio medio (MediaPrecio), pero teniendo en cuenta solo los productos que cuesten más de 100 € y que además su nombre contenga "Monitor" o "Portátil". Quédate únicamente con los fabricantes que tengan más de 1 producto que cumpla esto y cuya media supere los 200 €. Ordena de mayor a menor media. */
select id_fabricante, count(*) as TotalProductos, avg(precio) as MediaPrecio
from producto
where precio > 100
and (nombre like '%Monitor%' or nombre like '%Portatil%')
group by id_fabricante
having count(*) > 1
and avg(precio) > 200
order by MediaPrecio desc;




/* 2. Ejercicio 4.2 (Cálculo de IVA + Filtro de rango + Recorte): Imagina que aplicamos un 21 % de IVA a todos los productos cuyo nombre no contenga "Disco" y cuyo fabricante no sea el 2 ni el 4. Calcula por cada fabricante el precio máximo con IVA incluido (multiplica el precio máximo por 1.21 y ponle alias MaxConIVA). Muestra solo los fabricantes cuyo MaxConIVA esté entre 300 € y 1.000 € (ambos incluidos) y saca únicamente los 3 primeros ordenados de menor a mayor MaxConIVA. */
select id_fabricante, count(*) as TotalProducto, max(precio * 1.21) as MaxConIva
from producto
where nombre not like '%Disco%' 
and id_fabricante != 2
and id_fabricante != 4
group by id_fabricante 
having max(precio * 1.21) between 300 and 1000
order by MaxConIva asc
limit 3; 








































