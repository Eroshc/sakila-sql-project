/*
Películas más rentadas: 
¿Cuáles son las 10 películas que se han rentado más veces? Muestra el título y la cantidad de rentas.
*/

SELECT f.film_id, f.title AS pelicula , COUNT(r.rental_id)AS cantidad_rentas
 FROM film f
 JOIN inventory i
 ON i.film_id = f.film_id
 JOIN rental r
 ON r.inventory_id = i.inventory_id
 GROUP BY  f.film_id,f.title
 ORDER BY cantidad_rentas DESC
 LIMIT 10
 ;
 /*En conclusion:Con esta query podemos ver que la peliculas mas rentada es  'BUCKET BROTHERHOOD' con 34 rentas ,
 asi sucesivamente con las que mas han sido rentadas.

 */
