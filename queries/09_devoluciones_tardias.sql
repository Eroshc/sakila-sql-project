/*
Devoluciones tardías: 
¿Cuántas rentas se devolvieron después de la fecha permitida (usa rental_duration de film y compara con rental_date y return_date)? 
Muestra el total y el porcentaje respecto al total de rentas.
*/

SELECT COUNT(r.return_date) AS total_rentas,
SUM(
	CASE WHEN 
     DATEDIFF(r.return_date, r.rental_date) > f.rental_duration THEN 1 ELSE 0 END
) AS rentas_tardias ,
ROUND(
	SUM(CASE WHEN 
     DATEDIFF(r.return_date, r.rental_date) > f.rental_duration THEN 1 ELSE 0 END)*100/COUNT(*),2
)AS porcentaje_tardias
FROM rental r
JOIN inventory i
ON i.inventory_id = r.inventory_id
JOIN film f
ON f.film_id = i.film_id
;
/*
De 16,044 rentas, 7,269 (45.31%) se devolvieron después del plazo permitido. 
Casi la mitad de las rentas excede su plazo, lo que sugiere revisar los plazos de renta o aplicar cargos por mora.*/

