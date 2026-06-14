-- ==================================================
-- Project: Sales Performance Analysis
-- Tool: MySQL
-- Dataset: Superstore Dataset from Kaggle
-- Objective: Analyze sales trends, profit, customers,
--            products, and regional performance
-- ==================================================

-- 1.Database Creation
CREATE DATABASE sales_analysis;
USE sales_analysis;
USE sales_analysis;

-- 2.Table Creation
CREATE TABLE superstore (
    row_id INT,
    order_id VARCHAR(50),
    order_date VARCHAR(20),
    ship_date VARCHAR(20),
    ship_mode VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(100),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(255),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(10,2)
);

SHOW TABLES;

-- 3.Retrieving first 10 values
SELECT * 
FROM superstore
LIMIT 10;

-- 4.Overall Business Performance
SELECT 
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore;

-- 5.Category-wise Sales Analysis
SELECT 
    category,
    ROUND(SUM(sales),2) AS total_sales
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;

-- 6.Top 10 Products by Revenue
SELECT 
    product_name,
    ROUND(SUM(sales),2) AS revenue
FROM superstore
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;

-- 7.Regional Sales and Profit Analysis
SELECT
    region,
    ROUND(SUM(sales),2) AS sales,
    ROUND(SUM(profit),2) AS profit
FROM superstore
GROUP BY region
ORDER BY sales DESC;

-- 8.Monthly Sales Trend Analysis
SELECT
    DATE_FORMAT(STR_TO_DATE(order_date,'%d-%m-%Y'), '%Y-%m') AS month,
    ROUND(SUM(sales),2) AS monthly_sales
FROM superstore
GROUP BY month
ORDER BY month;

-- 9.Top 10 Valuable Customers
SELECT
    customer_name,
    ROUND(SUM(sales),2) AS total_spent
FROM superstore
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 10;

-- 10.Most Profitable Product Sub-Categories
SELECT
    sub_category,
    ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit DESC;

-- 11.Impact of Discount on Profit
SELECT
    discount,
    ROUND(AVG(profit),2) AS average_profit
FROM superstore
GROUP BY discount
ORDER BY discount;

-- 12.Customer Segment Analysis
SELECT
    segment,
    ROUND(SUM(sales),2) AS sales,
    ROUND(SUM(profit),2) AS profit
FROM superstore
GROUP BY segment
ORDER BY sales DESC;

-- 13.Products Creating Highest Loss
SELECT
    product_name,
    ROUND(SUM(profit),2) AS loss
FROM superstore
GROUP BY product_name
HAVING loss < 0
ORDER BY loss ASC
LIMIT 10;