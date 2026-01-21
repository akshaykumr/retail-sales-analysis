-- 11. Top 10 customers by total spending
SELECT customer_id, SUM(sales) AS total_spent
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;

-- 12. Customer segmentation based on spending
SELECT 
    customer_id,
    SUM(sales) AS total_spent,
    CASE 
        WHEN SUM(sales) >= 5000 THEN 'High Value'
        WHEN SUM(sales) BETWEEN 2000 AND 4999 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM retail_sales
GROUP BY customer_id;

-- 13. Average revenue per category
SELECT category, AVG(sales) AS avg_revenue
FROM retail_sales
GROUP BY category;

-- 14. Month with highest sales
SELECT 
    MONTH(order_date) AS month,
    SUM(sales) AS revenue
FROM retail_sales
GROUP BY month
ORDER BY revenue DESC
LIMIT 1;

-- 15. Product contribution percentage
SELECT 
    product_name,
    SUM(sales) AS product_revenue,
    ROUND(
        (SUM(sales) / (SELECT SUM(sales) FROM retail_sales)) * 100, 2
    ) AS revenue_percentage
FROM retail_sales
GROUP BY product_name
ORDER BY revenue_percentage DESC;

-- 16. Repeat customers
SELECT customer_id, COUNT(order_id) AS order_count
FROM retail_sales
GROUP BY customer_id
HAVING COUNT(order_id) > 1;

-- 17. Region-wise average sales
SELECT region, AVG(sales) AS avg_sales
FROM retail_sales
GROUP BY region;

-- 18. Category-wise monthly trend
SELECT 
    category,
    MONTH(order_date) AS month,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY category, month
ORDER BY category, month;

-- 19. Lowest performing products
SELECT product_name, SUM(sales) AS revenue
FROM retail_sales
GROUP BY product_name
ORDER BY revenue ASC
LIMIT 5;

-- 20. Revenue growth analysis (yearly)
SELECT 
    YEAR(order_date) AS year,
    SUM(sales) AS total_revenue
FROM retail_sales
GROUP BY year
ORDER BY year;

