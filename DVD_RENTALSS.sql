/*QUEST 1 Display the customer names that share the same address
*/
SELECT * FROM address
SELECT * FROM customer

SELECT
	customer.customer_id,
	customer.first_name,
	customer.last_name,
	address.address,
	address.district
FROM customer
INNER JOIN address
on customer.address_id = address.address_id
GROUP BY customer.customer_id, customer.first_name, customer.last_name, address.address, address.district
HAVING COUNT (customer.address_id) >1

/*The company's assumption that customers commonly share account addresses is not
supported by this dataset. Therefore, management should not base household promotions
on the assumption that multiple customers register at the same address
*/

--2 Which customer made the highest total payments?
SELECT * FROM customer
SELECT * FROM payment

SELECT
	customer.customer_id,
	customer.first_name,
	customer.last_name,
	SUM(payment.amount) AS Total_Payment
FROM customer
JOIN payment
	ON customer.customer_id = payment.customer_id
GROUP BY customer.customer_id, customer.first_name, customer.last_name
ORDER BY Total_payment DESC
LIMIT 1;

-- 3 Which customers have not rented any movies so far?
SELECT * FROM customer
SELECT * FROM film
SELECT * FROM rental

SELECT
	customer.customer_id,
	customer.first_name,
	customer.last_name
FROM customer

EXCEPT

SELECT
	customer.customer_id,
	customer.first_name,
	customer.last_name
FROM customer
JOIN rental
	ON customer.customer_id = rental.customer_id;

SELECT
    COUNT(*) AS total_customers,
    COUNT(DISTINCT customer_id) AS customers_who_rented
FROM rental;

--4 Which movie(s) was rented the most?
SELECT * FROM film
SELECT * FROM rental
SELECT * FROM inventory

SELECT
	 film.film_id,
	 film.title,
	 COUNT (rental.rental_id) AS Total_Rental
FROM film
JOIN inventory
	ON film.film_id = inventory.film_id
JOIN rental
	ON rental.inventory_id = inventory.inventory_id
GROUP BY film.film_id, film.title
ORDER BY Total_Rental DESC
LIMIT 1;

/* Business interpretation: Bucket Brotherhood is the strongest-performing title 
by rental frequency in the dataset. Management should consider maintaining sufficient
copies to meet demand.
*/

--5 Which movies have been rented so far?
SELECT * FROM film
SELECT * FROM rental
SELECT * FROM inventory

SELECT DISTINCT
	film.film_id,
	film.title,
	film.release_year
FROM film
JOIN inventory
	ON film.film_id = inventory.film_id
JOIN rental
	ON inventory.inventory_id = rental.inventory_id
ORDER BY film.film_id, film.title;

/*Business interpretation: The results indicate that 95.8% of ReelTime
Rentals' catalogue has experienced rental demand
*/


--6 Which movies have not been rented so far?
SELECT * FROM film
SELECT * FROM rental
SELECT * FROM inventory

SELECT
	film.film_id,
	film.title,
	COUNT(inventory.inventory_id) AS Total_copies,
	COUNT(rental.rental_id) AS Total_movies_rented
FROM film
LEFT JOIN inventory
	ON film.film_id = inventory.film_id
LEFT JOIN rental
	ON inventory.inventory_id = rental.inventory_id
GROUP BY film.film_id, film.title
HAVING COUNT (rental.rental_id) =0
ORDER BY film.title;

/*Business interpretation: The findings indicate that ReelTime Rentals
has 42 movies in its catalogue that are not currently stocked in either store.
*/

--7 Display each movie and the number of times rented.
SELECT
	 film.film_id,
	 film.title,
	 COUNT (rental.rental_id) AS Number_of_times_rented
FROM film
LEFT JOIN inventory
	ON film.film_id = inventory.film_id
LEFT JOIN rental
	ON rental.inventory_id = inventory.inventory_id
GROUP BY film.film_id, film.title
ORDER BY Number_of_times_rented DESC;

/* The analysis provides ReelTime Rentals with an overview of rental demand across
its entire movie catalogue. Management can use this information to: Identify high-demand movies, 
Monitor low-demand movies, Make better inventory decisionsand Identify movies that may
require additional stock.
*/

--8 For all the movies rated “PG”, display the movie and the number of times rented.
SELECT * FROM film

SELECT
	film.film_id,
	film.title,
	film.rating,
	COUNT(rental.rental_id) AS number_of_times_rented
FROM film
LEFT JOIN inventory
	ON film.film_id = inventory.film_id
LEFT JOIN rental
	ON inventory.inventory_id = rental.inventory_id
WHERE film.rating = 'PG'
GROUP BY film.film_id, film.title, film.rating
ORDER BY number_of_times_rented ASC;

/*Business interpretation: There are 194 PG-rated movies in ReelTime Rentals catalogue.
Of these, 183 have recorded rental activity, while 11 have never been rented.
This means approximately 94.33% of PG-rated movies have experienced rental demand.
Calculation: 183 ÷ 194 × 100 = 94.33%.
*/

--9 Show the number of rented movies under each rating.
SELECT
	film.rating,
	COUNT(rental.rental_id) AS Number_of_rented_movies
FROM film
LEFT JOIN inventory
	ON film.film_id = inventory.film_id
LEFT JOIN rental
	ON inventory.inventory_id = rental.inventory_id
GROUP BY film.rating
ORDER BY Number_of_rented_movies DESC;

/* Business interpretation PG-13 movies recorded the highest rental activity, with 3,585 rentals. 
NC-17 followed with 3,293 rentals. PG recorded 3,212 rentals. R recorded 3,181 rentals. 
G recorded the lowest rental activity, with 2,773 rentals. What does this tell us?
PG-13 movies generated the highest rental activity, accounting for approximately 22.35% of all rentals.
G-rated movies recorded the lowest rental activity, accounting for approximately 17.28%.
Business recommendation: The company could consider prioritising the availability of PG-13 titles
while monitoring demand for other rating categories.
*/


--10 Show the first name and last name of the actors and the corresponding number of movies starred in.
SELECT * FROM actor
SELECT * FROM film_actor


SELECT
	actor.actor_id,
	actor.first_name,
	actor.last_name,
	COUNT(film_actor.film_id) AS corresponding_number_of_movies_starred_in
FROM actor
INNER JOIN film_actor
	ON actor.actor_id = film_actor.actor_id
GROUP BY actor.actor_id, actor.first_name, actor.last_name
ORDER BY corresponding_number_of_movies_starred_in DESC;

--11 Display the names of the actors who starred in more than 20 movies.
SELECT * FROM actor
SELECT * FROM film_actor
SELECT * FROM film

SELECT
	actor.actor_id,
	actor.first_name,
	actor.last_name,
	COUNT(film_actor.film_id) AS Number_of_movies_starred_in
FROM actor
INNER JOIN film_actor
	ON actor.actor_id = film_actor.actor_id
GROUP BY actor.actor_id, actor.first_name, actor.last_name
HAVING COUNT(film_actor.film_id) >20
ORDER BY Number_of_movies_starred_in ASC;


--12 Display the movies offered for rent in store_id 1 and not offered in store_id 2.
SELECT * FROM film
SELECT * FROM inventory

SELECT DISTINCT
	film.film_id,
	film.title
FROM film
INNER JOIN inventory
	ON film.film_id = inventory.film_id
WHERE inventory.store_id =1
EXCEPT
SELECT DISTINCT
	film.film_id,
	film.title
FROM film
INNER JOIN inventory
	ON film.film_id = inventory.film_id
WHERE inventory.store_id =2;

/* Store 1 stocks 196 movie titles that Store 2 does not have.
This indicates a difference in inventory distribution between the two stores and
may present an opportunity to transfer some titles between locations.
*/

--13 Display the movies offered for rent in any of the two stores 1 and 2.

SELECT DISTINCT
	film.film_id,
	film.title
FROM film
INNER JOIN inventory
	ON film.film_id = inventory.film_id
WHERE inventory.store_id =1
UNION
SELECT DISTINCT
	film.film_id,
	film.title
FROM film
INNER JOIN inventory
	ON film.film_id = inventory.film_id
WHERE inventory.store_id =2;

--14 Display the titles of the movies offered for rent in both stores.
SELECT DISTINCT
	film.film_id,
	film.title
FROM film
INNER JOIN inventory
	ON film.film_id = inventory.film_id
WHERE inventory.store_id =1
INTERSECT
SELECT DISTINCT
	film.film_id,
	film.title
FROM film
INNER JOIN inventory
	ON film.film_id = inventory.film_id
WHERE inventory.store_id =2
ORDER BY film_id;

--15 Display the title of the most rented movie in store 1.
SELECT
    film.title,
    COUNT(rental.rental_id) AS most_rented_movie_in_store_1
FROM film
INNER JOIN inventory
    ON film.film_id = inventory.film_id
INNER JOIN rental
    ON inventory.inventory_id = rental.inventory_id
WHERE inventory.store_id = 1
GROUP BY film.film_id, film.title
ORDER BY most_rented_movie_in_store_1 DESC
LIMIT 1;

--16 How many movies are not offered for rent in the stores yet? There are two stores only, 1 and 2.
SELECT
    COUNT(film.film_id) AS movies_not_offered
FROM film
LEFT JOIN inventory
    ON film.film_id = inventory.film_id
WHERE inventory.inventory_id IS NULL;

/* Out of the 1,000 movies in the DVD catalogue, 42 movies have no physical copies
in either Store 1 or Store 2
*/

--17 Show the profit of each of the stores, 1 and 2.
SELECT
    staff.store_id,
    SUM(payment.amount) AS total_profit
FROM payment
INNER JOIN staff
    ON payment.staff_id = staff.staff_id
GROUP BY staff.store_id
ORDER BY staff.store_id;


--- checking for duplicates
--STEP2


SELECT 'actor' AS table_name, COUNT(*) AS total_records FROM actor
UNION ALL
SELECT 'address', COUNT(*) FROM address
UNION ALL
SELECT 'category', COUNT(*) FROM category
UNION ALL
SELECT 'city', COUNT(*) FROM city
UNION ALL
SELECT 'country', COUNT(*) FROM country
UNION ALL
SELECT 'customer', COUNT(*) FROM customer
UNION ALL
SELECT 'film', COUNT(*) FROM film
UNION ALL
SELECT 'film_actor', COUNT(*) FROM film_actor
UNION ALL
SELECT 'film_category', COUNT(*) FROM film_category
UNION ALL
SELECT 'inventory', COUNT(*) FROM inventory
UNION ALL
SELECT 'language', COUNT(*) FROM language
UNION ALL
SELECT 'payment', COUNT(*) FROM payment
UNION ALL
SELECT 'rental', COUNT(*) FROM rental
UNION ALL
SELECT 'staff', COUNT(*) FROM staff
UNION ALL
SELECT 'store', COUNT(*) FROM store;



SELECT
    'film_actor' AS table_name,
    COUNT(*) AS duplicate_records
FROM (
    SELECT actor_id, film_id
    FROM film_actor
    GROUP BY actor_id, film_id
    HAVING COUNT(*) > 1
) AS duplicates

UNION ALL

SELECT
    'film_category',
    COUNT(*)
FROM (
    SELECT film_id, category_id
    FROM film_category
    GROUP BY film_id, category_id
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT
    COUNT(*) FILTER (WHERE first_name IS NULL) AS missing_first_names,
    COUNT(*) FILTER (WHERE last_name IS NULL) AS missing_last_names,
    COUNT(*) FILTER (WHERE email IS NULL) AS missing_emails,
    COUNT(*) FILTER (WHERE address_id IS NULL) AS missing_addresses
FROM customer;


SELECT
    COUNT(*) FILTER (
        WHERE customer.customer_id IS NULL
    ) AS invalid_customer_references,

    COUNT(*) FILTER (
        WHERE inventory.inventory_id IS NULL
    ) AS invalid_inventory_references,

    COUNT(*) FILTER (
        WHERE staff.staff_id IS NULL
    ) AS invalid_staff_references

FROM rental

LEFT JOIN customer
    ON rental.customer_id = customer.customer_id

LEFT JOIN inventory
    ON rental.inventory_id = inventory.inventory_id

LEFT JOIN staff
    ON rental.staff_id = staff.staff_id;

SELECT
    COUNT(*) FILTER (
        WHERE customer.customer_id IS NULL
    ) AS invalid_customer_references,

    COUNT(*) FILTER (
        WHERE staff.staff_id IS NULL
    ) AS invalid_staff_references,

    COUNT(*) FILTER (
        WHERE rental.rental_id IS NULL
    ) AS invalid_rental_references

FROM payment

LEFT JOIN customer
    ON payment.customer_id = customer.customer_id

LEFT JOIN staff
    ON payment.staff_id = staff.staff_id

LEFT JOIN rental
    ON payment.rental_id = rental.rental_id;



SELECT
    'payment' AS table_name,
    COUNT(*) - COUNT(DISTINCT payment_id) AS duplicate_records
FROM payment

UNION ALL

SELECT
    'rental',
    COUNT(*) - COUNT(DISTINCT rental_id)
FROM rental

UNION ALL

SELECT
    'inventory',
    COUNT(*) - COUNT(DISTINCT inventory_id)
FROM inventory;


SELECT
    email,
    COUNT(*) AS duplicate_count
FROM customer
GROUP BY email
HAVING COUNT(*) > 1;

SELECT
    rating,
    COUNT(*) AS number_of_movies
FROM film
GROUP BY rating
ORDER BY number_of_movies DESC;
