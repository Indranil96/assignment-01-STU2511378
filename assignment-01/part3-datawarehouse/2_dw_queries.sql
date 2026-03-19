-- Q1
-- Calculate total sales amount by product category

SELECT 
p.category,
SUM(f.sales_amount) AS total_sales
FROM fact_sales f
JOIN dim_product p
ON f.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;
-- Q2
-- Calculate monthly sales trend

SELECT 
d.year,
d.month,
SUM(f.sales_amount) AS monthly_sales
FROM fact_sales f
JOIN dim_date d
ON f.date_id = d.date_id
GROUP BY d.year, d.month
ORDER BY d.year, d.month;
-- Q3
-- Find top 2 stores by total sales

SELECT 
s.store_name,
SUM(f.sales_amount) AS total_sales
FROM fact_sales f
JOIN dim_store s
ON f.store_id = s.store_id
GROUP BY s.store_name
ORDER BY total_sales DESC
LIMIT 2;