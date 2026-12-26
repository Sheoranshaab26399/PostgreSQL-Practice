
# SQL Practice – TechBazaar

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-025E8C?style=for-the-badge&logo=database&logoColor=white)
![Questions](https://img.shields.io/badge/Practice_Questions-35-success?style=for-the-badge)
![Level](https://img.shields.io/badge/Level-Beginner_to_Intermediate-orange?style=for-the-badge)

## Overview

A structured SQL practice repository built using PostgreSQL and a fictional e-commerce database named **TechBazaar**.

This repository focuses on developing practical SQL skills through real-world database scenarios, relational database design, data manipulation, filtering, sorting, and constraint management.

It contains a complete relational database with **8 interconnected tables, 167 sample records, and 35 practice questions with solutions**.

## Repository Structure

```text
SQL-Practice-TechBazaar/
│
├── database.sql         # Database schema and sample data
├── SQL_Practice.sql     # 35 practice questions with solutions
└── README.md            # Project documentation
```

## Database Overview

The TechBazaar database represents an e-commerce platform that manages employees, departments, customers, products, orders, and payments.

| Table | Description | Records |
|---|---|---:|
| departments | Organizational departments | 6 |
| employees | Employee information and management hierarchy | 15 |
| categories | Product categories | 6 |
| products | Product inventory and pricing | 30 |
| customers | Customer profiles and loyalty information | 20 |
| orders | Customer order details | 30 |
| order_items | Individual products within orders | 35 |
| payments | Payment transactions and their statuses | 25 |
| **Total** | **8 interconnected tables** | **167** |

## Entity Relationship Diagram

```mermaid
erDiagram
    DEPARTMENTS o|--o{ EMPLOYEES : contains
    EMPLOYEES o|--o{ EMPLOYEES : manages
    CATEGORIES ||--o{ PRODUCTS : contains
    CUSTOMERS o|--o{ CUSTOMERS : refers
    CUSTOMERS ||--o{ ORDERS : places
    EMPLOYEES o|--o{ ORDERS : handles
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : included_in
    ORDERS ||--o{ PAYMENTS : receives
```

## SQL Concepts Covered

### 1. Data Query Language (DQL)

- SELECT
- DISTINCT
- Column aliases using AS
- WHERE clause
- AND, OR, NOT operators
- Comparison operators
- BETWEEN and NOT BETWEEN
- IN and NOT IN
- LIKE and ILIKE
- IS NULL and IS NOT NULL
- COALESCE
- ORDER BY
- LIMIT and OFFSET
- COUNT()
- UNION and UNION ALL
- Arithmetic expressions

### 2. Data Manipulation Language (DML)

- INSERT INTO
- Single-row and multi-row insertion
- UPDATE
- Updating multiple columns
- Conditional updates
- Percentage-based calculations
- DELETE
- Conditional deletion

### 3. Data Definition Language (DDL)

- CREATE TABLE
- ALTER TABLE
- ADD COLUMN
- RENAME COLUMN
- DROP COLUMN
- RENAME TABLE
- TRUNCATE TABLE
- DROP TABLE
- Temporary tables

### 4. Database Constraints

- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- UNIQUE
- CHECK
- DEFAULT
- SERIAL
- ON DELETE CASCADE
- Self-referencing foreign keys
- One-to-many relationships
- Many-to-many relationships

## Practice Questions

The repository includes 35 practice questions ranging from beginner to intermediate difficulty.

| Question Range | Category | Questions |
|---|---|---:|
| Q1–Q14 | Data Query Language | 14 |
| Q15–Q18 | Data Manipulation Language | 4 |
| Q19–Q20 | Data Definition Language | 2 |
| Q21–Q30 | Additional DQL | 10 |
| Q31–Q33 | Additional DML | 3 |
| Q34–Q35 | Additional DDL | 2 |
| **Total** | | **35** |

Each question includes:

- A clearly defined problem statement.
- A clean and readable SQL solution.
- Practical database scenarios.
- Appropriate filtering and constraints.
- Concise PostgreSQL syntax.

## Getting Started

### Prerequisites

- PostgreSQL
- VS Code, pgAdmin, DBeaver, or another SQL client
- Basic understanding of relational databases

### Step 1: Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/SQL-Practice-TechBazaar.git
```

```bash
cd SQL-Practice-TechBazaar
```

### Step 2: Create a Database

Connect to your PostgreSQL server and execute:

```sql
CREATE DATABASE techbazaar;
```

### Step 3: Initialize the Database

Connect to the newly created `techbazaar` database.

Open and execute:

```text
database.sql
```

This will create all eight tables, establish their relationships, insert sample records, and display a sanity check.

Alternatively, using the PostgreSQL command-line client:

```bash
psql -U postgres -d techbazaar -f database.sql
```

### Step 4: Practice SQL Queries

Open:

```text
SQL_Practice.sql
```

Read each question, attempt the solution independently, and compare it with the provided solution.

Execute individual queries to observe their results.

## Sample Queries

### Retrieve Active Products Within a Price Range

```sql
SELECT *
FROM products
WHERE category_id IN (1, 3, 5)
    AND price BETWEEN 20 AND 100
    AND is_active
ORDER BY price DESC;
```

### Handle Missing Customer Information

```sql
SELECT first_name,
       last_name,
       COALESCE(phone, 'Unknown') AS phone,
       COALESCE(city, 'Unknown') AS city
FROM customers
WHERE phone IS NULL OR city IS NULL;
```

### Retrieve the Top Five Products by Inventory Value

```sql
SELECT product_name,
       price,
       stock_quantity,
       price * stock_quantity AS inventory_value
FROM products
WHERE is_active AND stock_quantity > 0
ORDER BY inventory_value DESC, product_id
LIMIT 5;
```

### Combine Record Counts Using UNION ALL

```sql
SELECT 'orders' AS table_name, COUNT(*) AS row_count
FROM orders
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'categories', COUNT(*) FROM categories;
```

## Database Validation

After executing `database.sql` in a fresh database, the sanity check should return the following record counts:

| table_name | row_count |
|---|---:|
| departments | 6 |
| employees | 15 |
| categories | 6 |
| products | 30 |
| customers | 20 |
| orders | 30 |
| order_items | 35 |
| payments | 25 |

These counts may change after executing DML practice queries.

## Best Practices

- Use meaningful table and column names.
- Maintain consistent SQL formatting and indentation.
- Use explicit column names instead of SELECT * when appropriate.
- Use parentheses to group logical conditions.
- Handle NULL values using IS NULL and IS NOT NULL.
- Verify affected records before executing UPDATE or DELETE.
- Use constraints to maintain data integrity.
- Use ORDER BY with LIMIT and OFFSET for predictable results.
- Avoid unnecessary complexity in SQL queries.

## Important Notes

- This database uses fictional sample data for educational purposes.
- Execute database.sql in a fresh PostgreSQL database.
- Do not execute all practice queries simultaneously.
- UPDATE, DELETE, ALTER, TRUNCATE, and DROP modify database contents or structure.
- Execute temporary table operations within the same database session.
- The queries have been reviewed for PostgreSQL compatibility but have not been independently execution-tested.

## Future Learning Roadmap

- [x] SQL Fundamentals
- [x] Data Query Language
- [x] Data Manipulation Language
- [x] Data Definition Language
- [x] Database Constraints
- [x] Filtering and Sorting
- [x] NULL Handling
- [x] UNION and UNION ALL
- [ ] Aggregate Functions
- [ ] GROUP BY and HAVING
- [ ] SQL Joins
- [ ] Subqueries
- [ ] CASE Expressions
- [ ] Common Table Expressions (CTEs)
- [ ] Window Functions
- [ ] Views and Indexes
- [ ] Transactions and ACID Properties
- [ ] Query Optimization

## Technologies Used

- PostgreSQL
- SQL
- Visual Studio Code
- Git
- GitHub

## Author

**Kunal Sheoran**

B.Tech Computer Science and Engineering  
Specialization: Cybersecurity and Forensics

This repository documents my hands-on SQL learning journey and will be continuously expanded as I explore advanced database concepts.

---

If you find this repository useful, consider giving it a star.
