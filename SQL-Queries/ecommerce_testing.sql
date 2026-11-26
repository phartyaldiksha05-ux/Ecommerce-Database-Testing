-- Ecommerce Database Testing Project
-- Database: EcommerceDB
-- Tool: MySQL 8.0 / MySQL Workbench
--
-- Purpose:
-- Validate customer records, product prices, customer-order relationships,
-- missing data, duplicate emails, and order totals.
--
-- Before running these queries, select the database:
USE EcommerceDB;


-- TC01: Verify customer records
SELECT *
FROM Customers;


-- TC02: Verify product prices in descending order
SELECT product_id, product_name, price
FROM Products
ORDER BY price DESC;


-- TC03: Verify customer-order relationships
SELECT
    Orders.order_id,
    Orders.customer_id,
    Customers.name,
    Orders.amount
FROM Orders
INNER JOIN Customers
    ON Orders.customer_id = Customers.customer_id;


-- TC04: Find customers who have not placed any orders
SELECT
    Customers.customer_id,
    Customers.name
FROM Customers
LEFT JOIN Orders
    ON Customers.customer_id = Orders.customer_id
WHERE Orders.order_id IS NULL;


-- TC05: Verify the total order amount
SELECT SUM(amount) AS total_order_amount
FROM Orders;


-- TC06: Verify the total number of orders
SELECT COUNT(*) AS total_orders
FROM Orders;


-- TC07: Find orders linked to non-existent customers (orphan records)
SELECT
    Orders.order_id,
    Orders.customer_id
FROM Orders
LEFT JOIN Customers
    ON Orders.customer_id = Customers.customer_id
WHERE Customers.customer_id IS NULL;


-- TC08: Find orders with a missing amount
SELECT *
FROM Orders
WHERE amount IS NULL;


-- TC09: Find duplicate customer email addresses
SELECT
    email,
    COUNT(*) AS email_count
FROM Customers
GROUP BY email
HAVING COUNT(*) > 1;


-- Expected results from the practice database:
-- TC01: 4 customer records
-- TC02: 5 products; Mouse price was updated to 600
-- TC03: 3 orders matched with customer records
-- TC04: Amit and Neha
-- TC05: Total order amount = 7000
-- TC06: Total orders = 3
-- TC07: 0 rows
-- TC08: 0 rows
-- TC09: 0 rows
--
-- Note:
-- These queries validate the current data. They do not replace database
-- constraints. For example, a FOREIGN KEY on Orders.customer_id should be
-- considered to enforce customer-order referential integrity.
