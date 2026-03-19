-- Q1
-- Count total orders per customer

SELECT 
c.customer_id,
c.customer_name,
COUNT(o.order_id) AS total_orders
FROM read_csv_auto('customers.csv') c
LEFT JOIN read_json_auto('orders.json') o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC;
-- Q2
-- Find top 3 customers by total order amount

SELECT 
o.customer_id,
SUM(o.total_amount) AS total_spent
FROM read_json_auto('orders.json') o
GROUP BY o.customer_id
ORDER BY total_spent DESC
LIMIT 3;
-- Q3
-- List all products purchased by customers from Bangalore

SELECT 
c.customer_name,
c.city,
o.order_id,
o.total_amount
FROM read_csv_auto('customers.csv') c
JOIN read_json_auto('orders.json') o
ON c.customer_id = o.customer_id
WHERE c.city = 'Bangalore';
-- Q4
-- Join all 3 files to show customer name, order date, product name and quantity

SELECT 
c.customer_name,
o.order_date,
p.product_name,
o.num_items AS quantity
FROM read_csv_auto('customers.csv') c
JOIN read_json_auto('orders.json') o
ON c.customer_id = o.customer_id
CROSS JOIN read_parquet('products.parquet') p
LIMIT 10;