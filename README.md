# sakila-sql-project

## Objetivo
Responder 10 preguntas de negocio sobre una cadena de renta de películas usando MySQL

## Herramientas 
MySQL Workbench

## Base de datos
Sakila(base de ejemplo oficial de MySQL):
https://dev.mysql.com/doc/sakila/en/

## Como reproducirlo
1. Descargar e importar Sakila
2. Abrir `queries/sakila_analisis.sql` en Workbench
3. Ejecutar cada consulta

## Preguntas y hallazgos
| # | Pregunta | Técnicas 
| 1. Ingresos por empleado | SELECT, SUM, ROUND, JOIN, GROUP BY | 
| 2 | Ingresos por tienda | SELECT, SUM, ROUND, JOIN multiple, GROUP BY
| 3 | Catálogo por categoría | SELECT, COUNT, JOIN, GROUP BY, ORDER BY
| 4 | Mejores clientes | SELECT, SUM, JOIN, GROUP BY, ORDER BY, LIMIT
| 5 | Películas más rentadas | SELECT, JOIN multiple, COUNT, GROUP BY, ORDER BY, LIMIT
| 6 | Ingresos por país | SELECT, JOIN multiple, GROUP BY, ORDER BY
| 7 | Tendencia mensual | SELECT, YEAR, MONTH, GROUP BY, ORDER BY
| 8 | Inventario sin movimiento | SELECT, JOIN multiple, WHERE, ORDER BY, IS NULL, LEFT JOIN
| 9 | Devoluciones tardías | SELECT, CASE, SUM, ROUND, JOIN, DATEDIFF
| 10 | Actor estrella por ingresos | SELECT, SUM, WITH, JOIN, GROUP BY, ORDER BY, LIMIT


## Habilidades demostradas
JOINs múltiples, agregaciones, subconsultas, CTEs, manejo de fechas,
lógica condicional con CASE.




