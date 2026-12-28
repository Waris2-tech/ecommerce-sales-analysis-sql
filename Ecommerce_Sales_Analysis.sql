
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


/*
=========================================================
SECTION 2: DATA QUALITY ASSESSMENT
=========================================================
*/

-- 1. Check for duplicate Order IDs
SELECT
    OrderID,
    COUNT(*) AS Duplicate_Count
FROM Orders
GROUP BY OrderID
HAVING COUNT(*) > 1;


-- 2. Check for missing values in Orders
SELECT *
FROM Orders
WHERE CustomerID IS NULL
   OR ProductID IS NULL
   OR Quantity IS NULL
   OR OrderDate IS NULL;


-- 3. Check for invalid quantities
SELECT *
FROM Orders
WHERE Quantity <= 0;


-- 4. Check for invalid customer references
SELECT
    O.OrderID,
    O.CustomerID
FROM Orders AS O
LEFT JOIN Customers AS C
    ON O.CustomerID = C.CustomerID
WHERE C.CustomerID IS NULL;


-- 5. Check for invalid product references
SELECT
    O.OrderID,
    O.ProductID
FROM Orders AS O
LEFT JOIN Products AS P
    ON O.ProductID = P.ProductID
WHERE P.ProductID IS NULL;

