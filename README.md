# E-commerce Sales Analysis Using SQL

## Project Overview

This project analyzes a fictional e-commerce business using MySQL to evaluate sales performance, customer spending patterns, product performance, and monthly revenue trends.

The goal is to demonstrate practical SQL skills and translate raw sales data into meaningful business insights that can support better decision-making.

## Business Objectives

- Calculate total revenue and sales volume.
- Identify top-performing products and categories.
- Analyze customer spending and purchasing patterns.
- Evaluate monthly revenue performance.
- Segment customers based on spending.
- Identify business opportunities through data-driven analysis.

## Tools and Technologies

- **Database:** MySQL
- **SQL Environment:** MySQL Workbench
- **Version Control:** GitHub

## Database Structure

The project uses three relational tables:

| Table | Description |
|---|---|
| Customers | Customer details and city |
| Products | Product names, categories, and prices |
| Orders | Customer purchases, quantities, and dates |

The Orders table connects Customers and Products through foreign keys.

## SQL Techniques Applied

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate functions
- INNER JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- CASE statements
- Window functions: DENSE_RANK, RANK and LAG
- CROSS JOIN
- Data quality checks
- Month-over-month revenue analysis

## Key Business Findings

- **Total Revenue:** ₦2,365,000
- **Total Orders:** 10
- **Total Units Sold:** 16
- **Highest Revenue Product:** Laptop (₦1,000,000)
- **Highest Spending Customer:** James (₦780,000)
- **Best Performing Month:** March (₦1,005,000)

## Customer Segmentation

Customers were classified according to their total spending:

| Segment | Customers | Revenue |
|---|---:|---:|
| High Value | 1 | ₦780,000 |
| Medium Value | 3 | ₦1,405,000 |
| Low Value | 1 | ₦180,000 |

## Business Recommendations

1. **Customer Retention:** Investigate the purchasing behaviour of high-spending customers and develop strategies to improve customer retention.
2. **Product Performance:** Investigate the factors driving Laptop sales and assess whether successful sales and inventory strategies can be applied to other products.
3. **Sales Growth:** Investigate the factors responsible for March's revenue increase and identify opportunities to sustain sales performance.

## Project Files

- `Ecommerce_Sales_Analysis.sql` — Database setup, sample data, data quality checks, and SQL analysis queries.
- `README.md` — Project documentation.
-  [SQL Project Report (PDF)](SQL_Project_Report.pdf)

## Dataset Information

This is a fictional educational dataset created for SQL learning and portfolio demonstration. It contains five customers, five products, and ten order records covering January to March 2026.

Revenue is calculated as:

**Revenue = Quantity × Product Price**

## Conclusion

This project demonstrates how SQL can be used to explore relational databases, assess data quality, analyze sales performance, identify customer patterns, and communicate business insights.

It represents a practical application of SQL.
