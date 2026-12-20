/*Mejores clientes:
 ¿Quiénes son los 10 clientes que más dinero han gastado? Muestra nombre completo, email y total gastado.*/

SELECT c.customer_id,concat(c.first_name,' ' , c.last_name) AS nombre_completo , 
		c.email , SUM(p.amount) AS gasto_cliente

FROM customer c
JOIN payment p 
ON p.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY gasto_cliente DESC 
LIMIT 10
;

/*Conclusion:esta query nos permite visualizar los 10 clientes que mas gastaron ordenado por id, nombre y el total gastado
por cada cliente.
*/
