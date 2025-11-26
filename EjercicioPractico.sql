-- Punto 2 Muestra los nombres de todas las películas con una clasificación por
--edades de ‘R’.

select "title" , "rating"
from "film"
where "rating" = 'R';

-- Punto 3 Encuentra los nombres de los actores que tengan un “actor_id” entre 30
--y 40.

select "actor_id", "first_name","last_name"
from "actor"
where "actor_id" between 30 and 40;

-- Punto 4 Obtén las películas cuyo idioma coincide con el idioma original.
-- No se puede realizar ya que la columna original_language_id esta vacía

-- Punto 5 Ordena las películas por duración de forma ascendente.

select "title","length"
from "film"
order by "length" asc;

-- Punto 6 Encuentra el nombre y apellido de los actores que tengan ‘Allen’ en su
--apellido.

select "first_name","last_name"
from "actor"
where "last_name" = 'ALLEN';

-- Punto 7 Encuentra la cantidad total de películas en cada clasificación de la tabla
--“film” y muestra la clasificación junto con el recuento.

select "rating",count("rating")
from "film"
group by "rating";

-- Punto 8 Encuentra el título de todas las películas que son ‘PG-13’ o tienen una
--duración mayor a 3 horas en la tabla film.

select "title"
from "film"
where "rating" = 'PG-13' or "length" > 180;

-- Punto 9 Encuentra la variabilidad de lo que costaría reemplazar las películas.

select round(variance("replacement_cost"),2) as "Variabilidad_coste_reemplazo"
from "film";

-- Punto 10 Encuentra la mayor y menor duración de una película de nuestra BBDD.

select min("length") as "minima_duracion",
max("length") as "maxima_duracion"
from "film";

-- Punto 11  Encuentra lo que costó el antepenúltimo alquiler ordenado por día.

select rental."rental_id", rental."rental_date", payment."amount"
from "rental"
join "payment" on rental."rental_id" = payment."rental_id"
order by rental."rental_date" desc
offset 2
limit 1;

-- Punto 12 Encuentra el título de las películas en la tabla “film” que no sean ni ‘NC17’ ni ‘G’ en cuanto a su clasificación.

select "title", "rating"
from "film"
where "rating" <> 'NC-17' and "rating" <> 'G';

-- Punto 13 Encuentra el promedio de duración de las películas para cada
--clasificación de la tabla film y muestra la clasificación junto con el
--promedio de duración.


select round(avg("length"),2), "rating"
from "film"
group by "rating";

-- Punto 14 Encuentra el título de todas las películas que tengan una duración mayor
--a 180 minutos.


select "title", "length"
from "film"
where "length" > 180;

-- Punto 15 ¿Cuánto dinero ha generado en total la empresa?

select sum("amount")
from "payment";

-- Punto 16 Muestra los 10 clientes con mayor valor de id.

select "first_name", "last_name"
from "customer"
order by "customer_id" desc
limit 10;

-- Punto 17 Encuentra el nombre y apellido de los actores que aparecen en la
--película con título ‘Egg Igby’.

select actor."first_name", actor."last_name"
from "actor"
join "film_actor" on actor."actor_id" = film_actor."actor_id"
join "film" on film_actor."film_id" = film."film_id"
where film."title" = 'EGG IGBY';

-- Punto 18 Selecciona todos los nombres de las películas únicos.

select distinct "title"
from "film"
order by "title" asc;

-- Punto 19 Encuentra el título de las películas que son comedias y tienen una
--duración mayor a 180 minutos en la tabla “film”.

select film."title"
from "film"
join "film_category" on film."film_id" = film_category."film_id"
join "category" on film_category."category_id" = category."category_id"
where film."length" > 180 and category."name" = 'Comedy';

-- Punto 20 Encuentra las categorías de películas que tienen un promedio de
--duración superior a 110 minutos y muestra el nombre de la categoría
--junto con el promedio de duración.

select category."name" as "category_name", round(avg(film."length"),2) as "Duracion_media"
from "category"
join "film_category" on category."category_id" = film_category."category_id"
join "film" on film_category."film_id" = film."film_id"
group by category."category_id"
having avg(film."length") > 110;

-- Punto 21 ¿Cuál es la media de duración del alquiler de las películas?

select round(avg("rental_duration"),2) as "Media_duracion_alquiler"
from "film";

-- Punto 22 Crea una columna con el nombre y apellidos de todos los actores y
--actrices.

select concat("first_name",' ',"last_name") as "nombre_completo"
from "actor";

-- Punto 23 Números de alquiler por día, ordenados por cantidad de alquiler de
--forma descendente.

select Date("rental_date") as "alquiler_por_dia", count(*) as "contador_alquileres"
from "rental"
group by "alquiler_por_dia"
order by "contador_alquileres" desc;

-- Punto 24 Encuentra las películas con una duración superior al promedio.

select "title", "length"
from "film"
where "length" > (select avg("length") from "film");

-- Punto 25 Averigua el número de alquileres registrados por mes.

select extract(month from "rental_date") as "alquileres_mes", count(*) as "Total_alquileres"
from "rental"
group by "alquileres_mes"
order by "alquileres_mes";

-- Punto 26 Encuentra el promedio, la desviación estándar y varianza del total
--pagado.


select 
round(avg("amount"), 2) as "Promedio",
round(stddev("amount"), 2) as "Desviacion_standard",
round(variance("amount"), 2) as "Varianza"
from "payment";

-- Punto 27 ¿Qué películas se alquilan por encima del precio medio?

select "title", "rental_rate"
from "film"
where "rental_rate" > (select avg("rental_rate") from "film");

-- Punto 28 Muestra el id de los actores que hayan participado en más de 40
--películas.

select "actor_id",
count("film_id") as "Total_Peliculas"
from "film_actor"
group by "actor_id"
having count("film_id") > 40;

-- Punto 29 Obtener todas las películas y, si están disponibles en el inventario,
--mostrar la cantidad disponible.

select film."title",
count(inventory."inventory_id") as "Cantidad_Disponible"
from "film"
inner join "inventory" on film."film_id" = inventory."film_id"
group by film."title"
order by "Cantidad_Disponible" desc;

-- Punto 30 Obtener los actores y el número de películas en las que ha actuado.

SELECT 
    a.first_name,
    a.last_name,
    COUNT(fa.film_id) AS total_peliculas
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.first_name, a.last_name
ORDER BY total_peliculas DESC;

-- Punto 31 Obtener todas las películas y mostrar los actores que han actuado en
--ellas, incluso si algunas películas no tienen actores asociados.

SELECT 
    f.title,
    a.first_name,
    a.last_name
FROM film f
LEFT JOIN film_actor fa ON f.film_id = fa.film_id
LEFT JOIN actor a ON fa.actor_id = a.actor_id
ORDER BY f.film_id, a.actor_id;

-- Punto 32 Obtener todos los actores y mostrar las películas en las que han
--actuado, incluso si algunos actores no han actuado en ninguna película.

SELECT 
    a.first_name,
    a.last_name,
    f.title
FROM actor a
LEFT JOIN film_actor fa ON a.actor_id = fa.actor_id
LEFT JOIN film f ON fa.film_id = f.film_id
ORDER BY a.actor_id, f.film_id;

-- Punto 33 Obtener todas las películas que tenemos y todos los registros de
--alquiler.

SELECT 
    f.title,
    r.rental_id,
    r.rental_date,
    r.return_date,
    r.customer_id
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
ORDER BY f.film_id, r.rental_date;

-- Punto 34 Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.

SELECT 
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_gastado
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.first_name, c.last_name
ORDER BY total_gastado DESC
LIMIT 5;

-- Punto 35 Selecciona todos los actores cuyo primer nombre es 'Johnny'.

select *
from "actor"
where "first_name" = 'JOHNNY';

-- Punto 36 Renombra la columna “first_name” como Nombre y “last_name” como
--Apellido.

select "first_name" as "Nombre",
"last_name" as "Apellido"
from "actor";

-- Punto 37 Encuentra el ID del actor más bajo y más alto en la tabla actor.

SELECT 
    MIN(actor_id) AS id_mas_bajo,
    MAX(actor_id) AS id_mas_alto
FROM actor;

-- Punto 38 Cuenta cuántos actores hay en la tabla “actor”.

SELECT COUNT(*) AS total_actores
FROM actor;

-- Punto 39  Selecciona todos los actores y ordénalos por apellido en orden
--ascendente.

SELECT *
FROM actor
ORDER BY last_name ASC;

-- Punto 40 Selecciona las primeras 5 películas de la tabla “film”.

SELECT "title"
FROM film
LIMIT 5;

-- Punto 41 Agrupa los actores por su nombre y cuenta cuántos actores tienen el
--mismo nombre. ¿Cuál es el nombre más repetido?

SELECT 
    first_name,
    COUNT(*) AS cantidad
FROM actor
GROUP BY first_name
ORDER BY cantidad desc;

-- Punto 42  Encuentra todos los alquileres y los nombres de los clientes que los
--realizaron.


SELECT 
    r.rental_id,
    r.rental_date,
    r.return_date,
    c.customer_id,
    c.first_name,
    c.last_name
FROM rental r
JOIN customer c ON r.customer_id = c.customer_id
ORDER BY r.rental_id;

-- Punto 43 Muestra todos los clientes y sus alquileres si existen, incluyendo
--aquellos que no tienen alquileres.


SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    r.rental_id,
    r.rental_date,
    r.return_date
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
ORDER BY c.customer_id, r.rental_date;

-- Punto 44 Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor
--esta consulta? ¿Por qué? Deja después de la consulta la contestación.

SELECT 
    f.film_id,
    f.title,
    c.category_id,
    c.name AS category_name
FROM film f
CROSS JOIN category c;

-- No creo que tenga mucho valor ya que cruza todas las combinaciones posibles aunque no sean existentes
--Lo realmente interesante seria saber de cada pelicula a que categoria pertenece de forma real con un INNER JOIN

-- Punto 45 Encuentra los actores que han participado en películas de la categoría
--'Action'.

SELECT DISTINCT
    a.first_name,
    a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Action'
ORDER BY a.last_name, a.first_name;

-- Punto 46 Encuentra todos los actores que no han participado en películas.

SELECT 
    a.first_name,
    a.last_name
FROM actor a
LEFT JOIN film_actor fa ON a.actor_id = fa.actor_id
WHERE fa.film_id IS NULL
ORDER BY a.last_name, a.first_name;

-- Punto 47 Selecciona el nombre de los actores y la cantidad de películas en las
--que han participado.

SELECT 
    a.first_name as "Nombre",
    COUNT(fa.film_id) AS total_peliculas
FROM actor a
LEFT JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.first_name
ORDER BY total_peliculas DESC;

-- Punto 48 Crea una vista llamada actor_num_peliculas que muestre los nombres
--de los actores y el número de películas en las que han participado.

DROP VIEW IF EXISTS actor_num_peliculas;
CREATE VIEW actor_num_peliculas AS
SELECT a."first_name" AS actor, COUNT(fa.film_id) AS num_peliculas
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id;


-- Punto 49 Calcula el número total de alquileres realizados por cada cliente.

SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(r.rental_id) AS total_alquileres
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_alquileres DESC;

-- Punto 50 Calcula la duración total de las películas en la categoría 'Action'.

SELECT 
    SUM(f.length) AS duracion_total
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Action';

-- Punto 51 Crea una tabla temporal llamada “cliente_rentas_temporal” para
--almacenar el total de alquileres por cliente.

CREATE TEMPORARY TABLE cliente_rentas_temporal AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(r.rental_id) AS total_alquileres
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- Punto 52 Crea una tabla temporal llamada “peliculas_alquiladas” que almacene las
--películas que han sido alquiladas al menos 10 veces.

CREATE TEMPORARY TABLE peliculas_alquiladas AS
SELECT 
    f.film_id,
    f.title,
    COUNT(r.rental_id) AS total_alquileres
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
HAVING COUNT(r.rental_id) >= 10;

-- Punto 53 Encuentra el título de las películas que han sido alquiladas por el cliente
--con el nombre ‘Tammy Sanders’ y que aún no se han devuelto. Ordena
--los resultados alfabéticamente por título de película.


SELECT 
    f.title
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE c.first_name = 'TAMMY'
  AND c.last_name = 'SANDERS'
  AND r.return_date IS NULL
ORDER BY f.title ASC;

-- Punto 54 Encuentra los nombres de los actores que han actuado en al menos una
--película que pertenece a la categoría ‘Sci-Fi’. Ordena los resultados
--alfabéticamente por apellido.

SELECT DISTINCT
    a.first_name,
    a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Sci-Fi'
ORDER BY a.last_name, a.first_name;

-- Punto 55 Encuentra el nombre y apellido de los actores que han actuado en
--películas que se alquilaron después de que la película ‘Spartacus
--Cheaper’ se alquilara por primera vez. Ordena los resultados
--alfabéticamente por apellido.


SELECT DISTINCT
    a.first_name,
    a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_date > (
    SELECT MIN(r2.rental_date)
    FROM film f2
    JOIN inventory i2 ON f2.film_id = i2.film_id
    JOIN rental r2 ON i2.inventory_id = r2.inventory_id
    WHERE f2.title = 'SPARTACUS CHEAPER'
)
ORDER BY a.last_name, a.first_name;

-- Punto 56 Encuentra el nombre y apellido de los actores que no han actuado en
--ninguna película de la categoría ‘Music’.

SELECT 
    a.first_name,
    a.last_name
FROM actor a
WHERE NOT EXISTS (
    SELECT 1
    FROM film_actor fa
    JOIN film f ON fa.film_id = f.film_id
    JOIN film_category fc ON f.film_id = fc.film_id
    JOIN category c ON fc.category_id = c.category_id
    WHERE fa.actor_id = a.actor_id
      AND c.name = 'Music'
)
ORDER BY a.last_name, a.first_name;

-- Punto 57 Encuentra el título de todas las películas que fueron alquiladas por más
--de 8 días.

SELECT DISTINCT
    f.title
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE (r.return_date - r.rental_date) > INTERVAL '8' DAY
ORDER BY f.title;

-- Punto 58 Encuentra el título de todas las películas que son de la misma categoría
--que ‘Animation’.


SELECT f.title
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE fc.category_id = (
    SELECT category_id
    FROM category
    WHERE name = 'Animation'
)
ORDER BY f.title;

-- Punto 59 Encuentra los nombres de las películas que tienen la misma duración
--que la película con el título ‘Dancing Fever’. Ordena los resultados
--alfabéticamente por título de película.


SELECT f.title, f.length
FROM film f
WHERE f.length = (
    SELECT length
    FROM film
    WHERE title = 'DANCING FEVER'
)
ORDER BY f.title;

-- Punto 60 Encuentra los nombres de los clientes que han alquilado al menos 7
--películas distintas. Ordena los resultados alfabéticamente por apellido.

SELECT 
    c.first_name,
    c.last_name
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT i.film_id) >= 7
ORDER BY c.last_name, c.first_name;

-- Punto 61  Encuentra la cantidad total de películas alquiladas por categoría y
--muestra el nombre de la categoría junto con el recuento de alquileres.

SELECT 
    c.name AS category_name,
    COUNT(r.rental_id) AS total_rentals
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film_category fc ON i.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name
ORDER BY total_rentals DESC;

-- Punto 62 Encuentra el número de películas por categoría estrenadas en 2006.

SELECT 
    c.name AS category_name,
    COUNT(f.film_id) AS total_films
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE f.release_year = 2006
GROUP BY c.name
ORDER BY total_films DESC;

-- Punto 63 Obtén todas las combinaciones posibles de trabajadores con las tiendas
--que tenemos.

SELECT 
    s.staff_id,
    s.first_name AS staff_first_name,
    s.last_name AS staff_last_name,
    st.store_id
FROM staff s
CROSS JOIN store st;

 
-- Punto 64 Encuentra la cantidad total de películas alquiladas por cada cliente y
--muestra el ID del cliente, su nombre y apellido junto con la cantidad de
--películas alquiladas.

SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(r.rental_id) AS total_rentals
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_rentals DESC;






















































 





