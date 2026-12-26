/* ============================================================
                    SQL PRACTICE QUESTIONS
                    Database: TechBazaar
                    DBMS: PostgreSQL
                    Total Questions: 35
                    Level: Beginner to Intermediate
                    Topics: DQL, DML and DDL
   ============================================================ */


/* ========================= DQL ============================= */


/* Q1. Retrieve products having price greater than 50.
   Display only product_id, product_name and price. */

SELECT product_id, product_name, price
FROM products
WHERE price > 50;


/* Q2. Retrieve customers from USA having loyalty_points > 100.
   Display first_name, last_name, country and loyalty_points. */

SELECT first_name, last_name, country, loyalty_points
FROM customers
WHERE country = 'USA' AND loyalty_points > 100;


/* Q3. Retrieve active products belonging to categories 1, 3, 5
   having price between 20 and 100 (inclusive).
   Display all columns and sort by highest price first. */

SELECT *
FROM products
WHERE category_id IN (1, 3, 5)
    AND price BETWEEN 20 AND 100
    AND is_active
ORDER BY price DESC;


/* Q4. Retrieve customers whose phone number is missing
   but city is available.
   Display first_name AS fname, last_name AS lname,
   phone (replace NULL with 'Not Available') and city.
   Sort alphabetically by first_name. */

SELECT first_name AS fname,
       last_name AS lname,
       COALESCE(phone, 'Not Available') AS phone,
       city
FROM customers
WHERE phone IS NULL AND city IS NOT NULL
ORDER BY fname;


/* Q5. Retrieve products whose name contains 'er'
   and stock_quantity is greater than 30.
   Display product_name, price and stock_quantity.
   Sort by cheapest price first. */

SELECT product_name, price, stock_quantity
FROM products
WHERE product_name LIKE '%er%' AND stock_quantity > 30
ORDER BY price;


/* Q6. Retrieve the 6th to 10th most expensive active products.
   Display product_id, product_name and price.
   If prices are equal, smaller product_id comes first. */

SELECT product_id, product_name, price
FROM products
WHERE is_active
ORDER BY price DESC, product_id
LIMIT 5 OFFSET 5;


/* Q7. Retrieve distinct countries other than USA
   having customers with loyalty_points greater than 0.
   Display country AS customer_country.
   Sort alphabetically. */

SELECT DISTINCT country AS customer_country
FROM customers
WHERE country <> 'USA' AND loyalty_points > 0
ORDER BY customer_country;


/* Q8. Retrieve orders having status pending or cancelled
   and employee_id missing.
   Display order_id, customer_id, status and order_date.
   Sort by latest order first. */

SELECT order_id, customer_id, status, order_date
FROM orders
WHERE status IN ('pending', 'cancelled')
    AND employee_id IS NULL
ORDER BY order_date DESC;


/* Q9. Retrieve top 3 highest successful payments
   made using credit_card or paypal.
   Amount must be between 50 and 150 (exclusive).
   Display payment_id, payment_method and amount AS total_paid. */

SELECT payment_id, payment_method, amount AS total_paid
FROM payments
WHERE payment_method IN ('credit_card', 'paypal')
    AND status = 'success'
    AND amount > 50 AND amount < 150
ORDER BY total_paid DESC
LIMIT 3;


/* Q10. Retrieve customers whose first_name starts with A
   OR last_name ends with n.
   loyalty_points must be at least 100.
   Phone number must be available.
   Display first_name, last_name, phone and loyalty_points.
   Sort by highest loyalty_points first. */

SELECT first_name, last_name, phone, loyalty_points
FROM customers
WHERE (first_name LIKE 'A%' OR last_name LIKE '%n')
    AND loyalty_points >= 100
    AND phone IS NOT NULL
ORDER BY loyalty_points DESC;


/* Q11. Retrieve customers whose phone OR city is missing
   (or both are missing).
   Country must not be USA.
   loyalty_points must be between 0 and 100 (inclusive).
   Replace missing phone and city with 'Unknown'.
   Retain original column names.
   Display first_name, last_name, phone, city, loyalty_points. */

SELECT first_name, last_name,
       COALESCE(phone, 'Unknown') AS phone,
       COALESCE(city, 'Unknown') AS city,
       loyalty_points
FROM customers
WHERE (phone IS NULL OR city IS NULL)
    AND country <> 'USA'
    AND loyalty_points BETWEEN 0 AND 100;


/* Q12. Retrieve orders placed during February 2024.
   Exclude cancelled and refunded orders.
   Display order_id, customer_id, order_date and status.
   Sort by latest order first. */

SELECT order_id, customer_id, order_date, status
FROM orders
WHERE status NOT IN ('cancelled', 'refunded')
    AND order_date >= '2024-02-01'
    AND order_date < '2024-03-01'
ORDER BY order_date DESC;


/* Q13. Retrieve products whose stock_quantity is 0 OR
   products that are inactive.
   Price must be less than 100.
   Exclude categories 2 and 3.
   Display all columns.
   Sort category_id ASC and price DESC. */

SELECT *
FROM products
WHERE (stock_quantity = 0 OR NOT is_active)
    AND price < 100
    AND category_id NOT IN (2, 3)
ORDER BY category_id, price DESC;


/* Q14. Count total records in orders, payments and categories.
   Display all three counts in a single result table.
   Output columns: table_name and row_count. */

SELECT 'orders' AS table_name, COUNT(*) AS row_count
FROM orders
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'categories', COUNT(*) FROM categories;



/* ========================= DML ============================= */


/* Q15. Increase price by 10% for active products
   belonging to category 3.
   Other products must remain unchanged. */

UPDATE products
SET price = price * 1.10
WHERE category_id = 3 AND is_active;


/* Q16. Insert a new customer into customers table.

   first_name: Rahul
   last_name: Sharma
   email: rahul.sharma@example.com
   city: Delhi
   country: India
   loyalty_points: 100

   Phone number is unavailable.
   customer_id must be automatically generated.
   signup_date must default to current date. */

INSERT INTO customers (
    first_name, last_name, email, city, country, loyalty_points
)
VALUES (
    'Rahul', 'Sharma', 'rahul.sharma@example.com',
    'Delhi', 'India', 100
);


/* Q17. Update products having stock_quantity = 0
   and belonging to categories 2 or 4.
   Set is_active to FALSE and decrease price by 5%.
   Perform both modifications in a single UPDATE statement. */

UPDATE products
SET is_active = FALSE,
    price = price * 0.95
WHERE stock_quantity = 0 AND category_id IN (2, 4);


/* Q18. Delete records from payments table where:
   status is failed.
   amount is less than 100.
   payment_date is before 1 January 2024. */

DELETE FROM payments
WHERE status = 'failed'
    AND amount < 100
    AND payment_date < '2024-01-01';



/* ========================= DDL ============================= */


/* Q19. Perform the following operations on products table:
   1. Add discount column with data type INT.
   2. Rename discount to discount_percentage.
   3. Remove discount_percentage column. */

ALTER TABLE products
ADD COLUMN discount INT;

ALTER TABLE products
RENAME COLUMN discount TO discount_percentage;

ALTER TABLE products
DROP COLUMN discount_percentage;


/* Q20. Create a new table named interns.

   intern_id: SERIAL PRIMARY KEY
   full_name: VARCHAR(100) NOT NULL
   email: VARCHAR(150) UNIQUE NOT NULL
   stipend: INT greater than 0
   is_active: BOOLEAN DEFAULT TRUE
   joining_date: DATE DEFAULT CURRENT_DATE
   department_id: INT referencing departments(department_id) */

CREATE TABLE interns (
    intern_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    stipend INT CHECK (stipend > 0),
    is_active BOOLEAN DEFAULT TRUE,
    joining_date DATE DEFAULT CURRENT_DATE,
    department_id INT REFERENCES departments(department_id)
);



/* ==================== ADDITIONAL DQL ======================= */


/* Q21. Retrieve active employees belonging to departments
   2 or 6 and earning a salary between 60000 and 100000.
   Display employee_id, first_name, last_name and salary.
   Sort by highest salary first. */

SELECT employee_id, first_name, last_name, salary
FROM employees
WHERE department_id IN (2, 6)
    AND salary BETWEEN 60000 AND 100000
    AND is_active
ORDER BY salary DESC;


/* Q22. Retrieve the top 5 highest-paid active employees.
   Display first_name, last_name, job_title and salary.
   Exclude employees whose employee_status is not active.
   Break salary ties using employee_id in ascending order. */

SELECT first_name, last_name, job_title, salary
FROM employees
WHERE is_active AND employee_status = 'active'
ORDER BY salary DESC, employee_id
LIMIT 5;


/* Q23. Retrieve distinct cities of customers from India
   or USA. Exclude missing cities.
   Sort alphabetically. */

SELECT DISTINCT city
FROM customers
WHERE country IN ('India', 'USA')
    AND city IS NOT NULL
ORDER BY city;


/* Q24. Retrieve products whose names contain 'sql'
   regardless of uppercase or lowercase letters.
   Display product_id, product_name and price. */

SELECT product_id, product_name, price
FROM products
WHERE product_name ILIKE '%sql%';


/* Q25. Retrieve customers who were referred by another
   customer and have at least 50 loyalty points.
   Display customer_id, first_name, last_name,
   referred_by and loyalty_points.
   Sort by highest loyalty_points first. */

SELECT customer_id, first_name, last_name,
       referred_by, loyalty_points
FROM customers
WHERE referred_by IS NOT NULL
    AND loyalty_points >= 50
ORDER BY loyalty_points DESC;


/* Q26. Retrieve employees who do not have a manager
   OR whose employee_status is on_leave.
   Salary must be greater than 50000.
   Display first_name, last_name, job_title,
   salary and employee_status. */

SELECT first_name, last_name, job_title,
       salary, employee_status
FROM employees
WHERE (manager_id IS NULL OR employee_status = 'on_leave')
    AND salary > 50000;


/* Q27. Retrieve order items where quantity is at least 2
   and unit_price is greater than 20.
   Calculate quantity * unit_price AS total_price.
   Display order_id, product_id, quantity,
   unit_price and total_price.
   Sort by highest total_price first. */

SELECT order_id, product_id, quantity, unit_price,
       quantity * unit_price AS total_price
FROM order_items
WHERE quantity >= 2 AND unit_price > 20
ORDER BY total_price DESC;


/* Q28. Retrieve products that are active and in stock.
   Calculate price * stock_quantity AS inventory_value.
   Display product_name, price, stock_quantity
   and inventory_value.
   Return the top 5 products by inventory value.
   Break ties using product_id in ascending order. */

SELECT product_name, price, stock_quantity,
       price * stock_quantity AS inventory_value
FROM products
WHERE is_active AND stock_quantity > 0
ORDER BY inventory_value DESC, product_id
LIMIT 5;


/* Q29. Retrieve all unique cities appearing in either
   customers.city or orders.shipping_city.
   Exclude NULL values.
   Display the result as city_name.
   Sort alphabetically. */

SELECT city AS city_name
FROM customers
WHERE city IS NOT NULL
UNION
SELECT shipping_city
FROM orders
WHERE shipping_city IS NOT NULL
ORDER BY city_name;


/* Q30. Count active products, inactive products
   and out-of-stock products separately.
   Display all three counts in a single result table.
   Output columns: product_status and total_count. */

SELECT 'Active' AS product_status, COUNT(*) AS total_count
FROM products
WHERE is_active
UNION ALL
SELECT 'Inactive', COUNT(*)
FROM products
WHERE NOT is_active
UNION ALL
SELECT 'Out of Stock', COUNT(*)
FROM products
WHERE stock_quantity = 0;



/* ==================== ADDITIONAL DML ======================= */


/* Q31. Insert three new product categories in a single
   INSERT statement.

   Stationery - Office and school supplies
   Gaming - Gaming accessories and equipment
   Automotive - Vehicle accessories and tools

   category_id must be generated automatically. */

INSERT INTO categories (category_name, description)
VALUES
    ('Stationery', 'Office and school supplies'),
    ('Gaming', 'Gaming accessories and equipment'),
    ('Automotive', 'Vehicle accessories and tools');


/* Q32. Increase salary by 8% for active employees
   belonging to department 2 or 6.
   Only employees earning less than 80000 are eligible. */

UPDATE employees
SET salary = ROUND(salary * 1.08)
WHERE department_id IN (2, 6)
    AND is_active
    AND salary < 80000;


/* Q33. Delete failed payment records made through
   paypal or debit_card.
   Amount must be less than or equal to 50.
   Do not delete successful or refunded payments. */

DELETE FROM payments
WHERE status = 'failed'
    AND payment_method IN ('paypal', 'debit_card')
    AND amount <= 50;



/* ==================== ADDITIONAL DDL ======================= */


/* Q34. Create a table named suppliers with the following
   columns and constraints:

   supplier_id: SERIAL PRIMARY KEY
   supplier_name: VARCHAR(100) NOT NULL
   email: VARCHAR(150) UNIQUE NOT NULL
   phone: VARCHAR(20)
   country: VARCHAR(50) DEFAULT 'India'
   is_active: BOOLEAN NOT NULL DEFAULT TRUE
   registered_on: DATE DEFAULT CURRENT_DATE */

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    country VARCHAR(50) DEFAULT 'India',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    registered_on DATE DEFAULT CURRENT_DATE
);


/* Q35. Create a temporary practice table named practice_logs
   with log_id as SERIAL PRIMARY KEY and message as TEXT.

   Insert two sample records.
   Rename the table to sql_practice_logs.
   Remove all records using TRUNCATE.
   Finally, remove the table using DROP. */

CREATE TEMP TABLE practice_logs (
    log_id SERIAL PRIMARY KEY,
    message TEXT
);

INSERT INTO practice_logs (message)
VALUES
    ('First practice record'),
    ('Second practice record');

ALTER TABLE practice_logs
RENAME TO sql_practice_logs;

TRUNCATE TABLE sql_practice_logs;

DROP TABLE sql_practice_logs;



/* ============================================================
                    END OF SQL PRACTICE
                    Total Questions: 35
   ============================================================ */
