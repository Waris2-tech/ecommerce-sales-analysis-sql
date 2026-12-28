
/*
=========================================================
PROJECT: E-COMMERCE SALES ANALYSIS USING SQL
DATABASE: E-Commerce Sales Database
SQL DIALECT: MySQL

PROJECT OBJECTIVE:
Analyze e-commerce sales data to understand revenue
performance, product performance, customer spending,
and monthly sales trends.

TABLES:
1. Customers
2. Products
3. Orders

REVENUE CALCULATION:
Quantity * Product Price

=========================================================
SECTION 1: DATABASE EXPLORATION
=========================================================
*/

-- 1. Explore the Customers table
SELECT *
FROM Customers;

-- 2. Explore the Products table
SELECT *
FROM Products;

-- 3. Explore the Orders table
SELECT *
FROM Orders;

-- 4. Count the total number of customers
SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- 5. Count the total number of products
SELECT COUNT(*) AS Total_Products
FROM Products;

-- 6. Count the total number of orders
SELECT COUNT(*) AS Total_Orders
FROM Orders;

-- 7. Identify the available product categories
SELECT DISTINCT Category
FROM Products;

