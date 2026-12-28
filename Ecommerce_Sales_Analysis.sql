

/*
=========================================================
PROJECT: E-COMMERCE SALES ANALYSIS
DATABASE SETUP
SQL DIALECT: MySQL
=========================================================
*/

-- 1. Create the database
CREATE DATABASE Ecommerce_Sales_DB;

-- 2. Select the database
USE Ecommerce_Sales_DB;


-- 3. Create Customers table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(100) NOT NULL
);


-- 4. Create Products table
CREATE TABLE Products (
    ProductID VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(100) NOT NULL,
    Price DECIMAL(12,2) NOT NULL
);


-- 5. Create Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    ProductID VARCHAR(10) NOT NULL,
    Quantity INT NOT NULL,
    OrderDate DATE NOT NULL,

    CONSTRAINT fk_orders_customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    CONSTRAINT fk_orders_products
        FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID),

    CONSTRAINT chk_order_quantity
        CHECK (Quantity > 0)
);

/*
=========================================================
SECTION 0B: INSERT SAMPLE DATA
=========================================================
*/

-- 1. Insert customers
INSERT INTO Customers (CustomerID, CustomerName, City)
VALUES
(1, 'James', 'Lagos'),
(2, 'Sarah', 'Abuja'),
(3, 'David', 'Port Harcourt'),
(4, 'Grace', 'Lagos'),
(5, 'Peter', 'Ibadan');


-- 2. Insert products
INSERT INTO Products (ProductID, ProductName, Category, Price)
VALUES
('P01', 'Laptop', 'Electronics', 500000),
('P02', 'Phone', 'Electronics', 250000),
('P03', 'Mouse', 'Accessories', 15000),
('P04', 'Keyboard', 'Accessories', 30000),
('P05', 'Monitor', 'Electronics', 150000);


-- 3. Insert orders
INSERT INTO Orders
(OrderID, CustomerID, ProductID, Quantity, OrderDate)
VALUES
(101, 1, 'P01', 1, '2026-01-15'),
(102, 2, 'P02', 2, '2026-01-20'),
(103, 1, 'P03', 2, '2026-02-05'),
(104, 3, 'P04', 1, '2026-02-12'),
(105, 5, 'P05', 2, '2026-02-20'),
(106, 2, 'P03', 3, '2026-03-03'),
(107, 1, 'P02', 1, '2026-03-08'),
(108, 4, 'P01', 1, '2026-03-15'),
(109, 3, 'P05', 1, '2026-03-20'),
(110, 5, 'P04', 2, '2026-03-25');


-- Verify customer records
SELECT * FROM Customers;

-- Verify product records
SELECT * FROM Products;

-- Verify order records
SELECT * FROM Orders;

-- Confirm record counts
SELECT COUNT(*) AS Total_Customers FROM Customers;
SELECT COUNT(*) AS Total_Products FROM Products;
SELECT COUNT(*) AS Total_Orders FROM Orders;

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


/*
=========================================================
SECTION 3: BASIC SALES ANALYSIS
=========================================================
*/

-- 1. Calculate total revenue
SELECT
    SUM(O.Quantity * P.Price) AS Total_Revenue
FROM Orders AS O
INNER JOIN Products AS P
    ON O.ProductID = P.ProductID;


-- 2. Calculate total quantity sold
SELECT
    SUM(Quantity) AS Total_Quantity_Sold
FROM Orders;


-- 3. Calculate average revenue per order
SELECT
    ROUND(AVG(O.Quantity * P.Price), 2) AS Average_Order_Revenue
FROM Orders AS O
INNER JOIN Products AS P
    ON O.ProductID = P.ProductID;


-- 4. Calculate revenue generated by each order
SELECT
    O.OrderID,
    P.ProductName,
    O.Quantity,
    P.Price,
    O.Quantity * P.Price AS Order_Revenue
FROM Orders AS O
INNER JOIN Products AS P
    ON O.ProductID = P.ProductID
ORDER BY Order_Revenue DESC;


-- 5. Calculate revenue and quantity by product
SELECT
    P.ProductName,
    SUM(O.Quantity) AS Total_Quantity,
    SUM(O.Quantity * P.Price) AS Total_Revenue
FROM Orders AS O
INNER JOIN Products AS P
    ON O.ProductID = P.ProductID
GROUP BY P.ProductID, P.ProductName
ORDER BY Total_Revenue DESC;


-- 6. Calculate revenue by product category
SELECT
    P.Category,
    SUM(O.Quantity) AS Total_Quantity,
    SUM(O.Quantity * P.Price) AS Total_Revenue
FROM Orders AS O
INNER JOIN Products AS P
    ON O.ProductID = P.ProductID
GROUP BY P.Category
ORDER BY Total_Revenue DESC;


-- 7. Calculate monthly revenue
SELECT
    MONTH(O.OrderDate) AS Order_Month,
    SUM(O.Quantity * P.Price) AS Total_Revenue
FROM Orders AS O
INNER JOIN Products AS P
    ON O.ProductID = P.ProductID
GROUP BY MONTH(O.OrderDate)
ORDER BY Order_Month;


/*
=========================================================
SECTION 4: CUSTOMER ANALYSIS
=========================================================
*/

-- 1. Calculate total spending and order count per customer
SELECT
    C.CustomerID,
    C.CustomerName,
    COUNT(O.OrderID) AS Total_Orders,
    COALESCE(
        SUM(O.Quantity * P.Price), 0
    ) AS Total_Spending
FROM Customers AS C
LEFT JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
LEFT JOIN Products AS P
    ON O.ProductID = P.ProductID
GROUP BY C.CustomerID, C.CustomerName
ORDER BY Total_Spending DESC;


-- 2. Rank customers by total spending
WITH Customer_Revenue AS (
    SELECT
        C.CustomerID,
        C.CustomerName,
        COALESCE(
            SUM(O.Quantity * P.Price), 0
        ) AS Total_Spending
    FROM Customers AS C
    LEFT JOIN Orders AS O
        ON C.CustomerID = O.CustomerID
    LEFT JOIN Products AS P
        ON O.ProductID = P.ProductID
    GROUP BY C.CustomerID, C.CustomerName
)
SELECT
    CustomerName,
    Total_Spending,
    DENSE_RANK() OVER (
        ORDER BY Total_Spending DESC
    ) AS Spending_Rank
FROM Customer_Revenue
ORDER BY Spending_Rank;


-- 3. Identify customers who have never placed an order
SELECT
    C.CustomerID,
    C.CustomerName
FROM Customers AS C
LEFT JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;


-- 4. Identify customers with more than one order
SELECT
    C.CustomerName,
    COUNT(O.OrderID) AS Total_Orders
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName
HAVING COUNT(O.OrderID) > 1
ORDER BY Total_Orders DESC;


-- 5. Calculate customer spending by city
SELECT
    C.City,
    COUNT(DISTINCT C.CustomerID) AS Number_of_Customers,
    SUM(O.Quantity * P.Price) AS Total_Revenue
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
INNER JOIN Products AS P
    ON O.ProductID = P.ProductID
GROUP BY C.City
ORDER BY Total_Revenue DESC;


/*
=========================================================
SECTION 5: PRODUCT AND CATEGORY PERFORMANCE ANALYSIS
=========================================================
*/

-- 1. Calculate total revenue and quantity by product
SELECT
    P.ProductID,
    P.ProductName,
    P.Category,
    SUM(O.Quantity) AS Total_Quantity_Sold,
    SUM(O.Quantity * P.Price) AS Total_Revenue
FROM Products AS P
INNER JOIN Orders AS O
    ON P.ProductID = O.ProductID
GROUP BY P.ProductID, P.ProductName, P.Category
ORDER BY Total_Revenue DESC;


-- 2. Calculate revenue contribution by product
WITH Product_Revenue AS (
    SELECT
        P.ProductID,
        P.ProductName,
        SUM(O.Quantity * P.Price) AS Total_Revenue
    FROM Products AS P
    INNER JOIN Orders AS O
        ON P.ProductID = O.ProductID
    GROUP BY P.ProductID, P.ProductName
)
SELECT
    ProductName,
    Total_Revenue,
    ROUND(
        Total_Revenue /
        (SELECT SUM(Total_Revenue) FROM Product_Revenue) * 100,
        2
    ) AS Revenue_Contribution
FROM Product_Revenue
ORDER BY Total_Revenue DESC;


-- 3. Calculate average revenue per order line by product
SELECT
    P.ProductName,
    ROUND(
        AVG(O.Quantity * P.Price), 2
    ) AS Average_Order_Revenue
FROM Products AS P
INNER JOIN Orders AS O
    ON P.ProductID = O.ProductID
GROUP BY P.ProductID, P.ProductName
ORDER BY Average_Order_Revenue DESC;


-- 4. Rank products by revenue within each category
WITH Product_Revenue AS (
    SELECT
        P.Category,
        P.ProductID,
        P.ProductName,
        SUM(O.Quantity * P.Price) AS Total_Revenue
    FROM Products AS P
    INNER JOIN Orders AS O
        ON P.ProductID = O.ProductID
    GROUP BY P.Category, P.ProductID, P.ProductName
),
Ranking AS (
    SELECT
        Category,
        ProductName,
        Total_Revenue,
        DENSE_RANK() OVER (
            PARTITION BY Category
            ORDER BY Total_Revenue DESC
        ) AS Product_Rank
    FROM Product_Revenue
)
SELECT
    Category,
    ProductName,
    Total_Revenue,
    Product_Rank
FROM Ranking
ORDER BY Category, Product_Rank;


-- 5. Identify the highest-revenue product in each category
WITH Product_Revenue AS (
    SELECT
        P.Category,
        P.ProductName,
        SUM(O.Quantity * P.Price) AS Total_Revenue
    FROM Products AS P
    INNER JOIN Orders AS O
        ON P.ProductID = O.ProductID
    GROUP BY P.Category, P.ProductID, P.ProductName
),
Ranking AS (
    SELECT
        Category,
        ProductName,
        Total_Revenue,
        DENSE_RANK() OVER (
            PARTITION BY Category
            ORDER BY Total_Revenue DESC
        ) AS Product_Rank
    FROM Product_Revenue
)
SELECT
    Category,
    ProductName,
    Total_Revenue
FROM Ranking
WHERE Product_Rank = 1;


/*
=========================================================
SECTION 6: ADVANCED SALES ANALYSIS
=========================================================
*/

-- 1. Monthly revenue trends
WITH Monthly_Revenue AS (
    SELECT
        MONTH(O.OrderDate) AS Order_Month,
        SUM(O.Quantity * P.Price) AS Total_Revenue
    FROM Orders AS O
    INNER JOIN Products AS P
        ON O.ProductID = P.ProductID
    GROUP BY MONTH(O.OrderDate)
)
SELECT
    Order_Month,
    Total_Revenue
FROM Monthly_Revenue
ORDER BY Order_Month;


-- 2. Month-over-month revenue growth
WITH Monthly_Revenue AS (
    SELECT
        MONTH(O.OrderDate) AS Order_Month,
        SUM(O.Quantity * P.Price) AS Total_Revenue
    FROM Orders AS O
    INNER JOIN Products AS P
        ON O.ProductID = P.ProductID
    GROUP BY MONTH(O.OrderDate)
),
Revenue_Comparison AS (
    SELECT
        Order_Month,
        Total_Revenue,
        LAG(Total_Revenue) OVER (
            ORDER BY Order_Month
        ) AS Previous_Revenue
    FROM Monthly_Revenue
)
SELECT
    Order_Month,
    Total_Revenue,
    Previous_Revenue,
    ROUND(
        (Total_Revenue - Previous_Revenue)
        / NULLIF(Previous_Revenue, 0) * 100,
        2
    ) AS MoM_Growth_Percent
FROM Revenue_Comparison
ORDER BY Order_Month;


-- 3. Identify products generating above-average revenue
WITH Product_Revenue AS (
    SELECT
        P.ProductName,
        SUM(O.Quantity * P.Price) AS Total_Revenue
    FROM Products AS P
    INNER JOIN Orders AS O
        ON P.ProductID = O.ProductID
    GROUP BY P.ProductID, P.ProductName
)
SELECT
    ProductName,
    Total_Revenue
FROM Product_Revenue
WHERE Total_Revenue > (
    SELECT AVG(Total_Revenue)
    FROM Product_Revenue
)
ORDER BY Total_Revenue DESC;


-- 4. Customer spending segmentation
WITH Customer_Spending AS (
    SELECT
        C.CustomerID,
        C.CustomerName,
        SUM(O.Quantity * P.Price) AS Total_Spending
    FROM Customers AS C
    INNER JOIN Orders AS O
        ON C.CustomerID = O.CustomerID
    INNER JOIN Products AS P
        ON O.ProductID = P.ProductID
    GROUP BY C.CustomerID, C.CustomerName
),
Segmentation AS (
    SELECT
        CustomerID,
        CustomerName,
        Total_Spending,
        CASE
            WHEN Total_Spending >= 700000 THEN 'High Value'
            WHEN Total_Spending >= 300000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS Customer_Segment
    FROM Customer_Spending
)
SELECT
    CustomerName,
    Total_Spending,
    Customer_Segment
FROM Segmentation
ORDER BY Total_Spending DESC;


-- 5. Revenue contribution by customer segment
WITH Customer_Spending AS (
    SELECT
        C.CustomerID,
        C.CustomerName,
        SUM(O.Quantity * P.Price) AS Total_Spending
    FROM Customers AS C
    INNER JOIN Orders AS O
        ON C.CustomerID = O.CustomerID
    INNER JOIN Products AS P
        ON O.ProductID = P.ProductID
    GROUP BY C.CustomerID, C.CustomerName
),
Segmentation AS (
    SELECT
        CustomerID,
        CustomerName,
        Total_Spending,
        CASE
            WHEN Total_Spending >= 700000 THEN 'High Value'
            WHEN Total_Spending >= 300000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS Customer_Segment
    FROM Customer_Spending
),
Total_Revenue AS (
    SELECT SUM(Total_Spending) AS Grand_Total
    FROM Segmentation
)
SELECT
    S.Customer_Segment,
    COUNT(*) AS Number_of_Customers,
    SUM(S.Total_Spending) AS Revenue_By_Segment,
    AVG(S.Total_Spending) AS Average_Spending,
    ROUND(
        SUM(S.Total_Spending) / T.Grand_Total * 100,
        2
    ) AS Revenue_Contribution
FROM Segmentation AS S
CROSS JOIN Total_Revenue AS T
GROUP BY S.Customer_Segment, T.Grand_Total
ORDER BY Revenue_By_Segment DESC;


-- 6. Rank customers within each spending segment
WITH Customer_Spending AS (
    SELECT
        C.CustomerID,
        C.CustomerName,
        SUM(O.Quantity * P.Price) AS Total_Spending
    FROM Customers AS C
    INNER JOIN Orders AS O
        ON C.CustomerID = O.CustomerID
    INNER JOIN Products AS P
        ON O.ProductID = P.ProductID
    GROUP BY C.CustomerID, C.CustomerName
),
Segmentation AS (
    SELECT
        CustomerID,
        CustomerName,
        Total_Spending,
        CASE
            WHEN Total_Spending >= 700000 THEN 'High Value'
            WHEN Total_Spending >= 300000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS Customer_Segment
    FROM Customer_Spending
),
Ranking AS (
    SELECT
        CustomerName,
        Customer_Segment,
        Total_Spending,
        DENSE_RANK() OVER (
            PARTITION BY Customer_Segment
            ORDER BY Total_Spending DESC
        ) AS Spending_Rank
    FROM Segmentation
)
SELECT
    CustomerName,
    Customer_Segment,
    Total_Spending,
    Spending_Rank
FROM Ranking
WHERE Spending_Rank <= 2
ORDER BY Customer_Segment, Spending_Rank;

