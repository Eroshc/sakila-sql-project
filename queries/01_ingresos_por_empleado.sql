/*Ingresos por empleado: 
¿Cuánto dinero total ha cobrado cada miembro del staff? Muestra el nombre completo del empleado y el monto total.*/

SELECT s.staff_id,concat(s.first_name,' ',s.last_name) AS nombre_completo, SUM(p.amount)AS total_cobrado ,
ROUND(SUM(p.amount) * 100 / (SELECT SUM(amount) FROM payment), 2) AS porcentaje_del_total
FROM staff s 
JOIN payment p 
ON p.staff_id = s.staff_id
GROUP BY s.staff_id, nombre_completo
;
/*
En conclusion: 
con esta query podemos determinar el ingreso por empleado, 
asociado a su id, nombre completo y cuanto cobro de la empresa con su respectivo porcentaje del total de lo cobrado por empleado.
Por ejemplo podemos ver que Mike Hillyer cobra 33482,5 equivalente al 49,67% del total de monto cobrado por empleado.
*/
