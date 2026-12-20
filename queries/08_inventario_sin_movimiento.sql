/*Inventario sin movimiento: 
¿Qué películas existen en el inventario pero nunca han sido rentadas? Muestra título y tienda donde están.
*/
USE sakila;
SELECT DISTINCT f.title AS pelicula ,i.store_id AS tienda
FROM inventory i
JOIN film f
ON f.film_id = i.film_id
JOIN store s
ON s.store_id = i.store_id
JOIN address a 
ON a.address_id = s.address_id
LEFT JOIN rental r 
ON r.inventory_id = i.inventory_id
WHERE r.rental_id IS NULL
ORDER BY f.title, i.store_id
;
