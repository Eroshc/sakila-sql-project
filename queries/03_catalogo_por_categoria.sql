/*Catálogo por categoría: 
¿Cuántas películas hay en cada categoría? Ordena de la categoría con más películas a la que tiene menos.*/

SELECT  c.name AS categoria, COUNT(fc.film_id) AS total_peliculas

FROM category c
JOIN film_category fc 
On fc.category_id = c.category_id
JOIN film f
ON f.film_id = fc.film_id
GROUP BY c.name 
ORDER BY total_peliculas DESC
/*En conclusion:esta query nos permite ver que dentro del catalogo de 1000 peliculas se reparte en 1 categorias
con Sports lidera con 74 peliculas.
*/
;
