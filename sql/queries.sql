-- 1. View all records
SELECT * FROM retail_sales;

-- 2. Total number of orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM retail_sales;

-- 3. Total revenue
SELECT SUM(sales) AS total_revenue
FROM retail_sales;

-- 4. Average order value
SELECT AVG(sales) AS avg_order_value
FROM retail_sales;

-- 5. Total customers
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM retail_sales;

-- 6. Total revenue by category
SELECT category, SUM(sales) AS revenue
FROM retail_sales
GROUP BY category
ORDER BY revenue DESC;

-- 7. Top 5 products by revenue
SELECT product_name, SUM(sales) AS revenue
FROM retail_sales
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 5;

-- 8. Orders per customer
SELECT customer_id, COUNT(order_id) AS total_orders
FROM retail_sales
GROUP BY customer_id;

-- 9. Revenue by region
SELECT region, SUM(sales) AS total_revenue
FROM retail_sales
GROUP BY region;

-- 10. Monthly sales trend
SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(sales) AS monthly_revenue
FROM retail_sales
GROUP BY year, month
ORDER BY year, month;

