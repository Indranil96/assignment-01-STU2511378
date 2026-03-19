-- Task 1.1: Normalized Relational Schema for orders_flat.csv
-- Customers table

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    customer_email VARCHAR(100),
    customer_city VARCHAR(50)
);
-- Insert sample customers

INSERT INTO customers VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Mumbai'),
(2, 'Priya Singh', 'priya@gmail.com', 'Delhi'),
(3, 'Amit Patel', 'amit@gmail.com', 'Mumbai'),
(4, 'Sneha Das', 'sneha@gmail.com', 'Kolkata'),
(5, 'Rohit Verma', 'rohit@gmail.com', 'Mumbai');
-- Products table

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2)
);
-- Insert sample products

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Smartphone', 'Electronics', 25000),
(103, 'Headphones', 'Electronics', 3000),
(104, 'Office Chair', 'Furniture', 7000),
(105, 'Coffee Maker', 'Appliances', 4500);
-- Sales Representatives table

CREATE TABLE sales_representatives (
    sales_rep_id INT PRIMARY KEY,
    sales_rep_name VARCHAR(100),
    sales_rep_email VARCHAR(100),
    office_address VARCHAR(200)
);
-- Insert sample sales representatives

INSERT INTO sales_representatives VALUES
(201, 'Anil Mehta', 'anil@company.com', 'Mumbai Office'),
(202, 'Karan Kapoor', 'karan@company.com', 'Delhi Office'),
(203, 'Neha Gupta', 'neha@company.com', 'Mumbai Office'),
(204, 'Riya Sen', 'riya@company.com', 'Kolkata Office'),
(205, 'Vikram Rao', 'vikram@company.com', 'Bangalore Office');
-- Orders table

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    product_id INT,
    sales_rep_id INT,
    quantity INT,

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (sales_rep_id) REFERENCES sales_representatives(sales_rep_id)
);
-- Insert sample orders

INSERT INTO orders VALUES
(1001, '2024-01-10', 1, 101, 201, 1),
(1002, '2024-01-12', 2, 102, 202, 2),
(1003, '2024-01-15', 3, 103, 203, 3),
(1004, '2024-01-18', 4, 104, 204, 1),
(1005, '2024-01-20', 5, 105, 205, 2);