/*Ingresos por tienda: 
¿Cuál es el ingreso total de cada tienda (store)? Muestra el id de la tienda y el total.*/

SELECT s.store_id , SUM(p.amount) AS ingreso_total_tienda,
ROUND(SUM(p.amount) * 100 / (SELECT SUM(amount) FROM payment), 2) AS porcentaje_del_total
FROM store s
JOIN staff st 
ON st.store_id = s.store_id
JOIN payment p 
ON st.staff_id = p.staff_id
GROUP BY s.store_id
;

/*En conclusion: con esta query podemos determinar el ingreso total por cada tienda, 
asociado a su id y cuando ingreso por tienda con su respectivo porcentaje del total.
Por ejemplo podemos ver que la tienda con store_id 1 cobra 33482,5 equivalente al 49,67% del total de monto ingresado por tienda.
*/
