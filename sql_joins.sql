CREATE TABLE breweries(
SALES_ID INT,	
SALES_REP VARCHAR, 
EMAILS VARCHAR,
BRANDS VARCHAR,	
PLANT_COST INT,	
UNIT_PRICE INT,
QUANTITY INT,	
COSTS BIGINT,	
PROFIT BIGINT,
COUNTRIES VARCHAR,	
REGION 	VARCHAR,
MONTHS	CHAR(13),
YEARS INT);

-- List all films and the languages they were produced in.
SELECT f.title, l.name AS language_name
FROM film f
JOIN language l ON f.language_id = l.language_id;

-- Show each customer’s full name along with the city and country they live in.
SELECT 
    c.first_name,
    c.last_name,
    ci.city,
    co.country
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN country co ON ci.country_id = co.country_id;

-- List all rentals with the customer name and the staff who handled the rental.
SELECT 
    r.rental_id,
    r.rental_date,
    c.first_name AS customer_first,
    c.last_name AS customer_last,
    s.first_name AS staff_first,
    s.last_name AS staff_last
FROM rental r
JOIN customer c ON r.customer_id = c.customer_id
JOIN staff s ON r.staff_id = s.staff_id



-- For each film, list all the categories it belongs to. 
SELECT 
    f.title,
    c.name AS category
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id;

-- Show each customer and the total amount they have paid. 
SELECT 
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_paid
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id
order by total_paid desc
;

-- Show each film and the total number of times it has been rented.
SELECT 
    f.title,
    COUNT(r.rental_id) AS rental_count
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON r.inventory_id = i.inventory_id
GROUP BY f.film_id
order by rental_count
;

-- List all staff members and the store they work in, including the store’s address and city.
SELECT 
    s.first_name,
    s.last_name,
    st.store_id,
    a.address,
    c.city
FROM staff s
JOIN store st ON s.store_id = st.store_id
JOIN address a ON st.address_id = a.address_id
JOIN city c ON a.city_id = c.city_id;


-- Display all films along with their actors’ full names.
SELECT 
    f.title,
    a.first_name,
    a.last_name
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
JOIN actor a ON fa.actor_id = a.actor_id;

-- Show each rental with the film title and customer details. 
SELECT 
    r.rental_id,
    r.rental_date,
    f.title,
    c.first_name,
    c.last_name
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN customer c ON r.customer_id = c.customer_id;

-- For each store, list how many films are available in its inventory.
SELECT 
    st.store_id,
    COUNT(i.film_id) AS film_count
FROM store st
JOIN inventory i ON st.store_id = i.store_id
GROUP BY st.store_id;

-- Display customers, their rentals, the corresponding film titles, and the countries where the customers live 
SELECT 
    c.first_name,
    c.last_name,
    r.rental_id,
    f.title,
    co.country
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN address a ON c.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN country co ON ci.country_id = co.country_id;

--For each rental, show the rental date, film title, customer full name, and the amount the customer paid for 
--that rental. 
SELECT 
    r.rental_id,
    r.rental_date,
    f.title,
    c.first_name,
    c.last_name,
    p.amount
FROM rental r
JOIN payment p ON r.rental_id = p.rental_id
JOIN customer c ON r.customer_id = c.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id;

--Show each store, the number of films in its inventory, the store address, and the city the store is located 
--in.
SELECT 
    st.store_id,
    COUNT(i.film_id) AS film_count,
    a.address,
    c.city
FROM store st
JOIN inventory i ON st.store_id = i.store_id
JOIN address a ON st.address_id = a.address_id
JOIN city c ON a.city_id = c.city_id
GROUP BY st.store_id,a.address,c.city;

-- For each film rented, display the film title, the category name, the customer who rented it, and the staff 
-- who handled the rental
SELECT 
    f.title,
    cat.name AS category,
    c.first_name AS customer_first,
    c.last_name AS customer_last,
    s.first_name AS staff_first,
    s.last_name AS staff_last
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category cat ON fc.category_id = cat.category_id
JOIN customer c ON r.customer_id = c.customer_id
JOIN staff s ON r.staff_id = s.staff_id;








