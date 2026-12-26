/* ============================================================
                    TECHBAZAAR DATABASE
                    Database: PostgreSQL
                    Domain: E-Commerce
                    Total Tables: 8
   ============================================================ */


/* ===================== TABLE CREATION ====================== */


/* 1. DEPARTMENTS */

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);


/* 2. EMPLOYEES */

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_no VARCHAR(20),
    bio TEXT,
    job_title VARCHAR(100) NOT NULL,
    salary INT NOT NULL CHECK (salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    hire_date DATE NOT NULL,
    last_login TIMESTAMP,
    employee_status VARCHAR(20) NOT NULL DEFAULT 'active'
        CHECK (employee_status IN ('active', 'on_leave', 'terminated')),
    created_at TIMESTAMP DEFAULT NOW(),
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id)
);


/* 3. CATEGORIES */

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT
);


/* 4. PRODUCTS */

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id),
    product_name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price > 0),
    stock_quantity INT NOT NULL DEFAULT 0
        CHECK (stock_quantity >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATE NOT NULL DEFAULT CURRENT_DATE
);


/* 5. CUSTOMERS */

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    city VARCHAR(50),
    country VARCHAR(50) NOT NULL DEFAULT 'USA',
    signup_date DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points INT NOT NULL DEFAULT 0,
    referred_by INT REFERENCES customers(customer_id)
);


/* 6. ORDERS */

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'pending'
        CHECK (status IN (
            'pending', 'processing', 'completed',
            'cancelled', 'refunded'
        )),
    shipping_city VARCHAR(50),
    notes TEXT
);


/* 7. ORDER ITEMS */

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id)
        ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0)
);


/* 8. PAYMENTS */

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id)
        ON DELETE CASCADE,
    payment_date DATE NOT NULL,
    amount NUMERIC(10, 2) NOT NULL CHECK (amount > 0),
    payment_method VARCHAR(20) NOT NULL
        CHECK (payment_method IN (
            'credit_card', 'debit_card', 'paypal',
            'bank_transfer', 'gift_card', 'upi'
        )),
    status VARCHAR(20) NOT NULL DEFAULT 'success'
        CHECK (status IN ('success', 'failed', 'refunded'))
);



/* ===================== SAMPLE DATA ========================= */


/* 1. INSERT DEPARTMENTS */

INSERT INTO departments (department_name)
VALUES
    ('Human Resources'),
    ('Information Technology'),
    ('Sales'),
    ('Finance'),
    ('Marketing'),
    ('Cybersecurity');


/* 2. INSERT EMPLOYEES */

INSERT INTO employees (
    first_name, last_name, email, phone_no,
    job_title, salary, is_active, hire_date,
    employee_status, department_id, manager_id
)
VALUES
    ('James', 'Wilson', 'james@example.com', NULL,
     'HR Manager', 85000, TRUE, '2020-01-10', 'active', 1, NULL),

    ('Sarah', 'Brown', 'sarah@example.com', NULL,
     'IT Manager', 110000, TRUE, '2019-03-15', 'active', 2, NULL),

    ('Michael', 'Davis', 'michael@example.com', NULL,
     'Sales Manager', 95000, TRUE, '2020-05-20', 'active', 3, NULL),

    ('Emma', 'Taylor', 'emma@example.com', NULL,
     'Finance Manager', 90000, TRUE, '2021-02-10', 'active', 4, NULL),

    ('Daniel', 'Clark', 'daniel@example.com', NULL,
     'Marketing Manager', 80000, TRUE, '2021-06-15', 'active', 5, NULL),

    ('Olivia', 'Martin', 'olivia@example.com', NULL,
     'Security Manager', 120000, TRUE, '2019-08-01', 'active', 6, NULL),

    ('Aarav', 'Mehta', 'aarav@example.com', NULL,
     'Software Engineer', 75000, TRUE, '2022-01-10', 'active', 2, 2),

    ('Priya', 'Singh', 'priya@example.com', NULL,
     'Security Analyst', 70000, TRUE, '2022-04-12', 'active', 6, 6),

    ('Noah', 'Lee', 'noah@example.com', NULL,
     'Sales Executive', 45000, TRUE, '2023-02-01', 'active', 3, 3),

    ('Sophia', 'White', 'sophia@example.com', NULL,
     'Accountant', 55000, TRUE, '2023-03-10', 'on_leave', 4, 4),

    ('Liam', 'Harris', 'liam@example.com', NULL,
     'HR Executive', 40000, FALSE, '2022-07-20', 'terminated', 1, 1),

    ('Ananya', 'Patel', 'ananya@example.com', NULL,
     'SOC Analyst', 65000, TRUE, '2024-01-15', 'active', 6, 6),

    ('Ethan', 'Moore', 'ethan@example.com', NULL,
     'Sales Executive', 48000, TRUE, '2023-05-18', 'active', 3, 3),

    ('Mia', 'Jackson', 'mia@example.com', NULL,
     'Marketing Analyst', 52000, TRUE, '2023-08-21', 'active', 5, 5),

    ('Arjun', 'Verma', 'arjun@example.com', NULL,
     'Network Engineer', 68000, TRUE, '2024-02-01', 'active', 2, 2);


/* 3. INSERT CATEGORIES */

INSERT INTO categories (category_name, description)
VALUES
    ('Electronics', 'Electronic devices and accessories'),
    ('Home & Kitchen', 'Home appliances and kitchen tools'),
    ('Books', 'Educational and programming books'),
    ('Clothing', 'Everyday apparel'),
    ('Sports & Outdoors', 'Fitness and outdoor equipment'),
    ('Beauty & Personal Care', 'Personal grooming products');


/* 4. INSERT PRODUCTS */

INSERT INTO products (
    category_id, product_name, price,
    stock_quantity, is_active, created_at
)
VALUES
    (1, 'Wireless Mouse', 19.99, 120, TRUE, '2023-01-10'),
    (1, 'Mechanical Keyboard', 79.99, 45, TRUE, '2023-01-10'),
    (1, 'USB-C Hub', 34.50, 0, TRUE, '2023-02-01'),
    (1, '27-inch Monitor', 249.99, 15, TRUE, '2023-02-15'),
    (1, 'Noise Cancelling Headphones', 129.00, 30, TRUE, '2023-03-01'),

    (2, 'Stainless Steel Kettle', 39.99, 60, TRUE, '2023-01-20'),
    (2, 'Non-stick Frying Pan', 24.99, 80, TRUE, '2023-01-20'),
    (2, 'Air Fryer', 89.99, 25, TRUE, '2023-02-10'),
    (2, 'Coffee Maker', 54.99, 0, TRUE, '2023-02-10'),
    (2, 'Blender', 44.50, 35, TRUE, '2023-03-05'),

    (3, 'Learning SQL', 42.00, 100, TRUE, '2023-01-05'),
    (3, 'Clean Code', 38.50, 70, TRUE, '2023-01-05'),
    (3, 'Computer Networks', 55.00, 40, TRUE, '2023-02-01'),
    (3, 'Cybersecurity Fundamentals', 65.00, 50, TRUE, '2023-02-15'),
    (3, 'Python Programming', 29.99, 0, FALSE, '2023-03-01'),

    (4, 'Cotton T-Shirt', 15.99, 150, TRUE, '2023-01-15'),
    (4, 'Denim Jeans', 49.99, 65, TRUE, '2023-01-15'),
    (4, 'Running Shoes', 69.99, 40, TRUE, '2023-02-10'),
    (4, 'Hoodie', 39.99, 0, TRUE, '2023-02-15'),
    (4, 'Rain Jacket', 59.99, 10, FALSE, '2023-03-01'),

    (5, 'Yoga Mat', 24.99, 80, TRUE, '2023-01-20'),
    (5, 'Dumbbell Set', 99.99, 20, TRUE, '2023-02-01'),
    (5, 'Camping Tent', 149.99, 12, TRUE, '2023-02-15'),
    (5, 'Water Bottle', 12.99, 100, TRUE, '2023-03-01'),
    (5, 'Resistance Bands', 18.99, 0, TRUE, '2023-03-05'),

    (6, 'Moisturizing Cream', 18.50, 95, TRUE, '2023-02-05'),
    (6, 'Electric Toothbrush', 49.99, 40, TRUE, '2023-02-05'),
    (6, 'Hair Dryer', 34.99, 30, TRUE, '2023-02-05'),
    (6, 'Sunscreen SPF50', 15.99, 100, TRUE, '2023-03-01'),
    (6, 'Perfume 50ml', 65.00, 25, TRUE, '2023-03-01');


/* 5. INSERT CUSTOMERS */

INSERT INTO customers (
    first_name, last_name, email, phone, city,
    country, signup_date, loyalty_points, referred_by
)
VALUES
    ('Alice', 'Johnson', 'alice@example.com', '212-555-0101',
     'New York', 'USA', '2023-01-15', 320, NULL),

    ('Brian', 'Kim', 'brian@example.com', NULL,
     'Los Angeles', 'USA', '2023-02-20', 150, 1),

    ('Carla', 'Mendes', 'carla@example.com', '305-555-0103',
     'Miami', 'USA', '2023-03-05', 80, NULL),

    ('David', 'Okoro', 'david@example.com', '312-555-0104',
     'Chicago', 'USA', '2023-03-22', 0, NULL),

    ('Elena', 'Petrova', 'elena@example.com', NULL,
     'Seattle', 'USA', '2023-04-10', 210, 1),

    ('Farid', 'Haidari', 'farid@example.com', '206-555-0106',
     'Seattle', 'USA', '2023-04-18', 45, NULL),

    ('Grace', 'Lin', 'grace@example.com', '415-555-0107',
     'San Francisco', 'USA', '2023-05-02', 500, NULL),

    ('Hassan', 'Ali', 'hassan@example.com', NULL,
     'Houston', 'USA', '2023-05-29', 60, 3),

    ('Isabella', 'Rossi', 'isabella@example.com', '617-555-0109',
     'Boston', 'USA', '2023-06-14', 0, NULL),

    ('Jamal', 'Carter', 'jamal@example.com', '404-555-0110',
     'Atlanta', 'USA', '2023-07-01', 90, NULL),

    ('Kavya', 'Reddy', 'kavya@example.com', NULL,
     'Delhi', 'India', '2023-07-15', 75, NULL),

    ('Lucas', 'Smith', 'lucas@example.com', NULL,
     'London', 'UK', '2023-08-10', 180, 2),

    ('Meera', 'Shah', 'meera@example.com', '202-555-0113',
     NULL, 'India', '2023-08-25', 50, 11),

    ('Nathan', 'Wilson', 'nathan@example.com', NULL,
     NULL, 'Canada', '2023-09-05', 20, NULL),

    ('Amelia', 'Brown', 'amelia@example.com', '202-555-0115',
     'Toronto', 'Canada', '2023-09-20', 250, NULL),

    ('Oliver', 'Martin', 'oliver@example.com', NULL,
     'Sydney', 'Australia', '2023-10-10', 100, NULL),

    ('Aisha', 'Khan', 'aisha@example.com', '202-555-0117',
     'Mumbai', 'India', '2023-11-01', 300, 11),

    ('Leo', 'Anderson', 'leo@example.com', '202-555-0118',
     'London', 'UK', '2023-11-15', 0, NULL),

    ('Nina', 'Scott', 'nina@example.com', NULL,
     NULL, 'USA', '2024-01-05', 0, NULL),

    ('Rohan', 'Kapoor', 'rohan@example.com', NULL,
     'Delhi', 'India', '2024-01-20', 0, 17);


/* 6. INSERT ORDERS */

INSERT INTO orders (
    customer_id, employee_id, order_date,
    status, shipping_city, notes
)
VALUES
    (1, 9, '2023-12-10', 'completed', 'New York', NULL),
    (2, NULL, '2023-12-15', 'completed', 'Los Angeles', NULL),
    (3, 13, '2023-12-20', 'cancelled', 'Miami', 'Customer cancelled'),
    (4, NULL, '2023-12-22', 'cancelled', 'Chicago', NULL),
    (5, 9, '2024-01-05', 'completed', 'Seattle', NULL),
    (6, NULL, '2024-01-10', 'completed', 'Seattle', NULL),
    (7, 13, '2024-01-15', 'completed', 'San Francisco', NULL),
    (8, NULL, '2024-01-20', 'pending', 'Houston', NULL),
    (9, 9, '2024-01-25', 'refunded', 'Boston', NULL),
    (10, NULL, '2024-02-01', 'completed', 'Atlanta', NULL),

    (11, 13, '2024-02-03', 'completed', 'Delhi', NULL),
    (12, NULL, '2024-02-05', 'processing', 'London', NULL),
    (13, 9, '2024-02-08', 'completed', 'Mumbai', NULL),
    (14, NULL, '2024-02-10', 'cancelled', 'Toronto', NULL),
    (15, 13, '2024-02-12', 'completed', 'Toronto', NULL),
    (16, NULL, '2024-02-15', 'pending', 'Sydney', NULL),
    (17, 9, '2024-02-18', 'completed', 'Mumbai', NULL),
    (18, NULL, '2024-02-20', 'cancelled', 'London', NULL),
    (1, 13, '2024-02-25', 'completed', 'New York', NULL),
    (2, NULL, '2024-02-29', 'processing', 'Los Angeles', NULL),

    (3, 9, '2024-03-05', 'completed', 'Miami', NULL),
    (4, NULL, '2024-03-10', 'pending', 'Chicago', NULL),
    (5, 13, '2024-03-15', 'completed', 'Seattle', NULL),
    (6, NULL, '2024-03-20', 'refunded', 'Seattle', NULL),
    (7, 9, '2024-04-01', 'completed', 'San Francisco', NULL),
    (8, NULL, '2024-04-05', 'processing', 'Houston', NULL),
    (9, 13, '2024-04-10', 'completed', 'Boston', NULL),
    (10, NULL, '2024-04-15', 'cancelled', 'Atlanta', NULL),
    (11, 9, '2024-05-01', 'completed', 'Delhi', NULL),
    (12, NULL, '2024-05-10', 'pending', 'London', NULL);


/* 7. INSERT ORDER ITEMS */

INSERT INTO order_items (
    order_id, product_id, quantity, unit_price
)
VALUES
    (1, 1, 2, 19.99),
    (1, 2, 1, 79.99),
    (2, 5, 1, 129.00),
    (3, 7, 2, 24.99),
    (4, 11, 1, 42.00),
    (5, 8, 1, 89.99),
    (5, 6, 1, 39.99),
    (6, 12, 2, 38.50),
    (7, 4, 1, 249.99),
    (8, 16, 3, 15.99),
    (9, 18, 1, 69.99),
    (10, 14, 1, 65.00),

    (11, 11, 2, 42.00),
    (11, 13, 1, 55.00),
    (12, 22, 1, 99.99),
    (13, 17, 2, 49.99),
    (14, 21, 1, 24.99),
    (15, 23, 1, 149.99),
    (16, 24, 3, 12.99),
    (17, 27, 2, 49.99),
    (18, 29, 1, 15.99),
    (19, 2, 1, 79.99),
    (19, 3, 1, 34.50),
    (20, 10, 1, 44.50),

    (21, 30, 1, 65.00),
    (22, 25, 2, 18.99),
    (23, 26, 3, 18.50),
    (24, 20, 1, 59.99),
    (25, 5, 2, 129.00),
    (26, 19, 1, 39.99),
    (27, 14, 2, 65.00),
    (28, 15, 1, 29.99),
    (29, 12, 1, 38.50),
    (29, 13, 1, 55.00),
    (30, 6, 2, 39.99);


/* 8. INSERT PAYMENTS */

INSERT INTO payments (
    order_id, payment_date, amount,
    payment_method, status
)
VALUES
    (1, '2023-12-10', 119.97, 'credit_card', 'success'),
    (2, '2023-12-15', 129.00, 'paypal', 'success'),
    (3, '2023-12-20', 49.98, 'debit_card', 'failed'),
    (4, '2023-12-22', 42.00, 'credit_card', 'failed'),
    (5, '2024-01-05', 129.98, 'credit_card', 'success'),
    (6, '2024-01-10', 77.00, 'paypal', 'success'),
    (7, '2024-01-15', 249.99, 'bank_transfer', 'success'),
    (9, '2024-01-25', 69.99, 'debit_card', 'refunded'),
    (10, '2024-02-01', 65.00, 'paypal', 'success'),

    (11, '2024-02-03', 139.00, 'upi', 'success'),
    (12, '2024-02-05', 99.99, 'credit_card', 'success'),
    (13, '2024-02-08', 99.98, 'upi', 'success'),
    (14, '2024-02-10', 24.99, 'paypal', 'failed'),
    (15, '2024-02-12', 149.99, 'credit_card', 'success'),
    (17, '2024-02-18', 99.98, 'upi', 'success'),
    (19, '2024-02-25', 114.49, 'credit_card', 'success'),
    (20, '2024-02-29', 44.50, 'gift_card', 'success'),

    (21, '2024-03-05', 65.00, 'paypal', 'success'),
    (23, '2024-03-15', 55.50, 'debit_card', 'success'),
    (24, '2024-03-20', 59.99, 'credit_card', 'refunded'),
    (25, '2024-04-01', 258.00, 'bank_transfer', 'success'),
    (26, '2024-04-05', 39.99, 'paypal', 'success'),
    (27, '2024-04-10', 130.00, 'credit_card', 'success'),
    (28, '2024-04-15', 29.99, 'debit_card', 'failed'),
    (29, '2024-05-01', 93.50, 'upi', 'success');



/* ====================== SANITY CHECK ======================= */

SELECT 'departments' AS table_name, COUNT(*) AS row_count
FROM departments
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
UNION ALL
SELECT 'categories', COUNT(*) FROM categories
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;


/* ===================== END OF DATABASE ===================== */
