/*Actor estrella por ingresos: 
¿Qué actores están asociados a las películas que más ingresos generan?
 Muestra el top 5 de actores con el total de ingresos de las películas en las que participaron.
*/
WITH ingresos_pelicula AS (
    SELECT
        i.film_id,
        SUM(p.amount) AS ingreso_pelicula
    FROM inventory i
    JOIN rental r
        ON r.inventory_id = i.inventory_id
    JOIN payment p
        ON p.rental_id = r.rental_id
    GROUP BY i.film_id
)
SELECT
    a.actor_id,
    CONCAT(a.first_name, ' ', a.last_name) AS nombre_completo,
    SUM(ip.ingreso_pelicula) AS ingresos_totales
FROM actor a
JOIN film_actor fa
    ON fa.actor_id = a.actor_id
JOIN ingresos_pelicula ip
    ON ip.film_id = fa.film_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY ingresos_totales DESC
LIMIT 5
;
