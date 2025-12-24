-- Total Sales and Profit
SELECT SUM(sales) AS total_sales,
       SUM(profit) AS total_profit
FROM sales;

-- Monthly Profit Trend
SELECT DATE_TRUNC('month', order_date) AS month,
       SUM(profit) AS monthly_profit
FROM sales
GROUP BY month
ORDER BY month;

-- Sales by Category
SELECT category,
       SUM(sales) AS total_sales
FROM sales
GROUP BY category
ORDER BY total_sales DESC;

-- Top 10 Customers by Sales
SELECT customer_name,
       SUM(sales) AS total_sales
FROM sales
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- Average Order Value
SELECT AVG(sales) AS avg_order_value
FROM sales;

-- Profit by Segment
SELECT segment,
       SUM(profit) AS total_profit
FROM sales
GROUP BY segment
ORDER BY total_profit DESC;

-- Sales by Region
SELECT state,
       SUM(sales) AS total_sales
FROM sales
GROUP BY state
ORDER BY total_sales DESC;
