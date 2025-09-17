/*SQL ASSIGNMENT 
 1. Create a table called employees with the following structure?
 CREATE TABLE employees (
    emp_id INT PRIMARY KEY NOT NULL,
    emp_name VARCHAR(100) NOT NULL,
    age INT CHECK (age >= 18),
    email VARCHAR(150) UNIQUE,
    salary DECIMAL(10,2) DEFAULT 30000
);
/*
2. Explain the purpose of constraints and how they help maintain data integrity in a database. Provide examples of common types of constraints.
Constraints enforce rules on data to maintain accuracy and reliability.
They prevent invalid, duplicate, or inconsistent data.
Examples:
PRIMARY KEY → Ensures each row is unique.
FOREIGN KEY → Maintains relationships between tables.
NOT NULL → Prevents missing values.
UNIQUE → Avoids duplicate values.
CHECK → Restricts values within conditions.
DEFAULT → Provides an automatic value if none is supplied.

/* 
3. Why would you apply the NOT NULL constraint to a column? Can a primary key contain NULL values? Justify your answer.
NOT NULL is applied to ensure a column always has a value.
A Primary Key cannot contain NULL, because it uniquely identifies each row. NULL would mean "unknown," breaking uniqueness.
/*
4. Explain the steps and SQL commands used to add or remove constraints on an existing table. Provide an example for both adding and removing a constraint.
Add a constraint:
ALTER TABLE employees
ADD CONSTRAINT chk_age CHECK (age >= 18);
Remove a constraint:
ALTER TABLE employees
DROP CONSTRAINT chk_age;

5. Explain the consequences of attempting to insert, update, or delete data in a way that violates constraints. Provide an example of an error message that might occur when violating a constraint.
If constraints are violated, the database rejects the operation.
Examples:
Violating CHECK constraint (age < 18):
ERROR: new row for relation "employees" violates check constraint "chk_age"
Violating UNIQUE constraint (duplicate email):
ERROR: duplicate key value violates unique constraint "employees_email_key"

6. You created a products table without constraints... Now, you realise that product_id should be a primary key and price should have a default value of 50.00.
ALTER TABLE products
ADD CONSTRAINT pk_product PRIMARY KEY (product_id);
ALTER TABLE products
ALTER COLUMN price SET DEFAULT 50.00;

7. You have two tables... Write a query to fetch the student_name and class_name for each student using an INNER JOIN.
SELECT s.student_name, c.class_name
FROM students s
INNER JOIN classes c
ON s.class_id = c.class_id;

8. Consider the following three tables... Write a query that shows all order_id, customer_name, and product_name, ensuring that all products are listed even if they are not associated with an order.

SELECT o.order_id, c.customer_name, p.product_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o ON oi.order_id = o.order_id
LEFT JOIN customers c ON o.customer_id = c.customer_id;

9. Given the following tables... Write a query to find the total sales amount for each product using an INNER JOIN and the SUM() function.

SELECT p.product_name, SUM(oi.quantity * oi.price) AS total_sales
FROM products p
INNER JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name;

10. You are given three tables... Write a query to display the order_id, customer_name, and the quantity of products ordered by each customer using an INNER JOIN between all three tables.

SELECT o.order_id, c.customer_name, oi.quantity
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id;

SQL Commands

1- Identify the primary keys and foreign keys in maven movies db. Discuss the differences

Primary Key (PK): A column (or set of columns) that uniquely identifies each row in a table (e.g., actor.actor_id, film.film_id, customer.customer_id).

Foreign Key (FK): A column in one table that references the primary key in another table, creating a relationship (e.g., rental.customer_id → customer.customer_id).

Difference: PK uniquely identifies rows within a table, FK enforces relationships between tables.

2- List all details of actors

SELECT * 
FROM actor;


3- List all customer information from DB.

SELECT * 
FROM customer;


4- List different countries.

SELECT DISTINCT country 
FROM country;


5- Display all active customers.

SELECT * 
FROM customer
WHERE active = 1;


6- List of all rental IDs for customer with ID 1.

SELECT rental_id 
FROM rental
WHERE customer_id = 1;


7- Display all the films whose rental duration is greater than 5.

SELECT * 
FROM film
WHERE rental_duration > 5;


8- List the total number of films whose replacement cost is greater than $15 and less than $20.

SELECT COUNT(*) AS total_films
FROM film
WHERE replacement_cost > 15 AND replacement_cost < 20;


9- Display the count of unique first names of actors.

SELECT COUNT(DISTINCT first_name) AS unique_first_names
FROM actor;


10- Display the first 10 records from the customer table.

SELECT * 
FROM customer
LIMIT 10;

11 - Display the first 3 records from the customer table whose first name starts with ‘b’.

SELECT * 
FROM customer
WHERE first_name LIKE 'B%'
LIMIT 3;


12 - Display the names of the first 5 movies which are rated as ‘G’.

SELECT title 
FROM film
WHERE rating = 'G'
LIMIT 5;


13 - Find all customers whose first name starts with "a".

SELECT * 
FROM customer
WHERE first_name LIKE 'A%';


14 - Find all customers whose first name ends with "a".

SELECT * 
FROM customer
WHERE first_name LIKE '%a';


15 - Display the list of first 4 cities which start and end with ‘a’.

SELECT city 
FROM city
WHERE city LIKE 'A%a'
LIMIT 4;


16 - Find all customers whose first name have "NI" in any position.

SELECT * 
FROM customer
WHERE first_name LIKE '%NI%';


17 - Find all customers whose first name have "r" in the second position.

SELECT * 
FROM customer
WHERE first_name LIKE '_r%';


18 - Find all customers whose first name starts with "a" and are at least 5 characters in length.

SELECT * 
FROM customer
WHERE first_name LIKE 'A%' AND LENGTH(first_name) >= 5;


19 - Find all customers whose first name starts with "a" and ends with "o".

SELECT * 
FROM customer
WHERE first_name LIKE 'A%o';


20 - Get the films with pg and pg-13 rating using IN operator.

SELECT * 
FROM film
WHERE rating IN ('PG', 'PG-13');

21 - Get the films with length between 50 to 100 using between operator.

SELECT * 
FROM film
WHERE length BETWEEN 50 AND 100;


22 - Get the top 50 actors using limit operator.

SELECT * 
FROM actor
LIMIT 50;


23 - Get the distinct film ids from inventory table.

SELECT DISTINCT film_id 
FROM inventory;
Functions
Basic Aggregate Functions

1: Retrieve the total number of rentals made in the Sakila database.

SELECT COUNT(*) AS total_rentals
FROM rental;


2: Find the average rental duration (in days) of movies rented from the Sakila database.

SELECT AVG(rental_duration) AS avg_rental_duration
FROM film;

String Functions

3: Display the first name and last name of customers in uppercase.

SELECT UPPER(first_name) AS first_name_upper,
       UPPER(last_name) AS last_name_upper
FROM customer;


4: Extract the month from the rental date and display it alongside the rental ID.

SELECT rental_id, 
       MONTH(rental_date) AS rental_month
FROM rental;

GROUP BY

5: Retrieve the count of rentals for each customer (display customer ID and the count of rentals).

SELECT customer_id, COUNT(*) AS rental_count
FROM rental
GROUP BY customer_id;


6: Find the total revenue generated by each store.

SELECT store_id, SUM(amount) AS total_revenue
FROM payment
GROUP BY store_id;


7: Determine the total number of rentals for each category of movies.

SELECT c.name AS category_name, COUNT(r.rental_id) AS total_rentals
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.name;


8: Find the average rental rate of movies in each language.

SELECT l.name AS language_name, AVG(f.rental_rate) AS avg_rental_rate
FROM film f
JOIN language l ON f.language_id = l.language_id
GROUP BY l.name;

9 - Display the title of the movie, customer’s first name, and last name who rented it.

SELECT f.title, c.first_name, c.last_name
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN customer c ON r.customer_id = c.customer_id;


10 - Retrieve the names of all actors who have appeared in the film "Gone with the Wind."

SELECT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = 'Gone with the Wind';


11 - Retrieve the customer names along with the total amount they've spent on rentals.

SELECT c.first_name, c.last_name, SUM(p.amount) AS total_spent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.first_name, c.last_name;


12 - List the titles of movies rented by each customer in a particular city (e.g., 'London').

SELECT c.first_name, c.last_name, f.title
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE ci.city = 'London'
GROUP BY c.first_name, c.last_name, f.title;


13 - Display the top 5 rented movies along with the number of times they've been rented.

SELECT f.title, COUNT(r.rental_id) AS rental_count
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.title
ORDER BY rental_count DESC
LIMIT 5;


14 - Determine the customers who have rented movies from both stores (store ID 1 and store ID 2).

SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN store s ON i.store_id = s.store_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT s.store_id) = 2;

Window Functions

1. Rank the customers based on the total amount they've spent on rentals.

SELECT c.customer_id, c.first_name, c.last_name,
       SUM(p.amount) AS total_spent,
       RANK() OVER (ORDER BY SUM(p.amount) DESC) AS customer_rank
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;


2. Calculate the cumulative revenue generated by each film over time.

SELECT f.title, p.payment_date, SUM(p.amount) AS daily_revenue,
       SUM(SUM(p.amount)) OVER (PARTITION BY f.film_id ORDER BY p.payment_date) AS cumulative_revenue
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY f.title, f.film_id, p.payment_date;


3. Determine the average rental duration for each film, considering films with similar lengths.

SELECT f.title, f.length, AVG(f.rental_duration) 
       OVER (PARTITION BY f.length) AS avg_rental_duration
FROM film f;


4. Identify the top 3 films in each category based on their rental counts.

SELECT c.name AS category, f.title,
       COUNT(r.rental_id) AS rental_count,
       RANK() OVER (PARTITION BY c.name ORDER BY COUNT(r.rental_id) DESC) AS rank_in_category
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.name, f.title
HAVING RANK() OVER (PARTITION BY c.name ORDER BY COUNT(r.rental_id) DESC) <= 3;


5. Calculate the difference in rental counts between each customer's total rentals and the average rentals across all customers.

SELECT c.customer_id, c.first_name, c.last_name,
       COUNT(r.rental_id) AS total_rentals,
       COUNT(r.rental_id) - AVG(COUNT(r.rental_id)) OVER () AS diff_from_avg
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;


6. Find the monthly revenue trend for the entire rental store over time.

SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month,
       SUM(amount) AS monthly_revenue,
       SUM(SUM(amount)) OVER (ORDER BY DATE_FORMAT(payment_date, '%Y-%m')) AS cumulative_revenue
FROM payment
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY month;


7. Identify the customers whose total spending on rentals falls within the top 20% of all customers.

WITH ranked_customers AS (
    SELECT c.customer_id, c.first_name, c.last_name,
           SUM(p.amount) AS total_spent,
           NTILE(5) OVER (ORDER BY SUM(p.amount) DESC) AS spending_percentile
    FROM customer c
    JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT * 
FROM ranked_customers
WHERE spending_percentile = 1;


8. Calculate the running total of rentals per category, ordered by rental count.

SELECT c.name AS category, COUNT(r.rental_id) AS rental_count,
       SUM(COUNT(r.rental_id)) OVER (ORDER BY COUNT(r.rental_id)) AS running_total
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.name;


9. Find the films that have been rented less than the average rental count for their respective categories.

WITH film_rentals AS (
    SELECT f.film_id, f.title, c.name AS category, COUNT(r.rental_id) AS rental_count,
           AVG(COUNT(r.rental_id)) OVER (PARTITION BY c.category_id) AS avg_in_category
    FROM film f
    JOIN film_category fc ON f.film_id = fc.film_id
    JOIN category c ON fc.category_id = c.category_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY f.film_id, f.title, c.name, c.category_id
)
SELECT film_id, title, category, rental_count, avg_in_category
FROM film_rentals
WHERE rental_count < avg_in_category;


10. Identify the top 5 months with the highest revenue and display the revenue generated in each month.

SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month,
       SUM(amount) AS monthly_revenue
FROM payment
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY monthly_revenue DESC
LIMIT 5;

Normalization & CTE
1. First Normal Form (1NF)

a. Identify a table in the Sakila database that violates 1NF. Explain how you would normalize it to achieve 1NF.

Example: If a table customer_phone stores multiple phone numbers in one column (phone1, phone2,...), it violates 1NF because attributes must be atomic.

Solution: Create a new table with one row per phone number:

CREATE TABLE customer_phone (
    customer_id INT,
    phone_number VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

2. Second Normal Form (2NF)

a. Choose a table in Sakila and describe how you would determine whether it is in 2NF. If it violates 2NF, explain the steps to normalize it.

Example: Suppose a table stores (film_id, category_id, category_name).

Problem: category_name depends only on category_id, not the full primary key (film_id, category_id).

Solution: Split into two tables:

CREATE TABLE film_category (
    film_id INT,
    category_id INT,
    PRIMARY KEY (film_id, category_id),
    FOREIGN KEY (film_id) REFERENCES film(film_id),
    FOREIGN KEY (category_id) REFERENCES category(category_id)
);


category table already stores category_id → category_name.

3. Third Normal Form (3NF)

a. Identify a table in Sakila that violates 3NF. Describe the transitive dependencies present and outline the steps to normalize the table to 3NF.

Example: If a customer table stores (customer_id, address_id, city, country).

Issue: city depends on address_id, and country depends on city. This is a transitive dependency.

Solution: Keep customer → address_id, while city and country go into separate city and country tables (already present in Sakila).

4. Normalization Process

a. Take a specific table in Sakila and guide through the process of normalizing it from the initial unnormalized form up to at least 2NF.

Example: Suppose a rental_details table:

(rental_id, customer_id, customer_name, film_id, film_title)


Step 1 (1NF): Split repeating groups → ensure atomic columns.

Step 2 (2NF): Remove partial dependency → separate customer(customer_id, customer_name) and film(film_id, film_title).

Final design:

rental(rental_id, customer_id, film_id)

customer(customer_id, customer_name)

film(film_id, film_title)

5. CTE Basics

a. Write a query using a CTE to retrieve the distinct list of actor names and the number of films they have acted in from the actor and film_actor tables.

WITH actor_films AS (
    SELECT a.actor_id, a.first_name, a.last_name, COUNT(fa.film_id) AS film_count
    FROM actor a
    JOIN film_actor fa ON a.actor_id = fa.actor_id
    GROUP BY a.actor_id, a.first_name, a.last_name
)
SELECT first_name, last_name, film_count
FROM actor_films;

6. CTE with Joins

a. Create a CTE that combines information from the film and language tables to display the film title, language name, and rental rate.

WITH film_lang AS (
    SELECT f.title, l.name AS language_name, f.rental_rate
    FROM film f
    JOIN language l ON f.language_id = l.language_id
)
SELECT * FROM film_lang;

7. CTE for Aggregation

a. Write a query using a CTE to find the total revenue generated by each customer (sum of payments) from the customer and payment tables.

WITH customer_revenue AS (
    SELECT c.customer_id, c.first_name, c.last_name, SUM(p.amount) AS total_revenue
    FROM customer c
    JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT * FROM customer_revenue;

8. CTE with Window Functions

a. Utilize a CTE with a window function to rank films based on their rental duration from the film table.

WITH ranked_films AS (
    SELECT film_id, title, rental_duration,
           RANK() OVER (ORDER BY rental_duration DESC) AS rank_duration
    FROM film
)
SELECT * FROM ranked_films;

9. CTE and Filtering

a. Create a CTE to list customers who have made more than two rentals, and then join this CTE with the customer table to retrieve additional customer details.

WITH frequent_customers AS (
    SELECT customer_id, COUNT(*) AS rental_count
    FROM rental
    GROUP BY customer_id
    HAVING COUNT(*) > 2
)
SELECT c.*
FROM customer c
JOIN frequent_customers f ON c.customer_id = f.customer_id;

10. CTE for Date Calculations

a. Write a query using a CTE to find the total number of rentals made each month, considering the rental_date from the rental table.

WITH monthly_rentals AS (
    SELECT DATE_FORMAT(rental_date, '%Y-%m') AS rental_month, COUNT(*) AS total_rentals
    FROM rental
    GROUP BY DATE_FORMAT(rental_date, '%Y-%m')
)
SELECT * FROM monthly_rentals;

11. CTE and Self-Join

a. Create a CTE to generate a report showing pairs of actors who have appeared in the same film together, using the film_actor table.

WITH actor_pairs AS (
    SELECT fa1.film_id, fa1.actor_id AS actor1, fa2.actor_id AS actor2
    FROM film_actor fa1
    JOIN film_actor fa2 ON fa1.film_id = fa2.film_id AND fa1.actor_id < fa2.actor_id
)
SELECT a1.first_name AS actor1_first, a1.last_name AS actor1_last,
       a2.first_name AS actor2_first, a2.last_name AS actor2_last, film_id
FROM actor_pairs ap
JOIN actor a1 ON ap.actor1 = a1.actor_id
JOIN actor a2 ON ap.actor2 = a2.actor_id;

12. CTE for Recursive Search

a. Implement a recursive CTE to find all employees in the staff table who report to a specific manager, considering the reports_to column.

WITH RECURSIVE employee_hierarchy AS (
    SELECT staff_id, first_name, last_name, reports_to
    FROM staff
    WHERE reports_to = 1   -- specific manager ID
    UNION ALL
    SELECT s.staff_id, s.first_name, s.last_name, s.reports_to
    FROM staff s
    INNER JOIN employee_hierarchy eh ON s.reports_to = eh.staff_id
)
SELECT * FROM employee_hierarchy;
