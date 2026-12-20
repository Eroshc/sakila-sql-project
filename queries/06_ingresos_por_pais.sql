/*
Ingresos por país: 
¿Qué países generan más ingresos? Muestra país y total pagado por sus clientes, ordenado de mayor a menor.*/

SELECT c.country , SUM(p.amount) AS total_pagado
FROM country c
JOIN city cy
ON cy.country_id = c.country_id
JOIN address a 
ON a.city_id = cy.city_id
JOIN customer cu 
ON cu.address_id = a.address_id
JOIN payment p 
ON p.customer_id = cu.customer_id
GROUP BY c.country
ORDER BY total_pagado DESC
;
