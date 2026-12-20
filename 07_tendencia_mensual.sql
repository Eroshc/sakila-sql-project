/*Tendencia mensual: 
¿Cómo han evolucionado los ingresos mes a mes? Muestra año, mes y total de pagos.
*/

USE sakila;
SELECT YEAR(payment_date) AS anio ,MONTH(payment_date) AS mes ,SUM(amount) AS ingreso
FROM payment
GROUP BY YEAR(payment_date) ,MONTH(payment_date)
ORDER BY anio,mes 

;
