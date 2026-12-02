-- Solmirix sample database
-- Sample e-commerce orders dataset for SQL ingestion/testing
-- Compatible with MySQL 8.0

CREATE DATABASE IF NOT EXISTS solmirix;
USE solmirix;

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(80),
    product VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    amount DECIMAL(12,2) NOT NULL
);

INSERT INTO orders
(order_id, order_date, customer_name, city, product, quantity, unit_price, amount)
VALUES
('ORD-000001', '2026-01-16', 'Sita Adhikari', 'Birendranagar', 'Cooking Oil 1L', 5, 320.00, 1600.00),
('ORD-000002', '2026-03-04', 'Gita Maharjan', 'Birgunj', 'Sugar 1kg', 2, 130.00, 260.00),
('ORD-000003', '2026-02-04', 'Gita Maharjan', 'Birendranagar', 'Rice 5kg', 8, 850.00, 6800.00),
('ORD-000004', '2026-01-04', 'Aarav Shrestha', 'Dharan', 'Rice 5kg', 1, 850.00, 850.00),
('ORD-000005', '2026-02-12', 'Nisha Thapa', 'Kathmandu', 'Wheat Flour 5kg', 3, 420.00, 1260.00),
('ORD-000006', '2026-02-18', 'Rohan Karki', 'Pokhara', 'Milk 1L', 6, 95.00, 570.00),
('ORD-000007', '2026-03-09', 'Anita Rai', 'Dharan', 'Tea 500g', 2, 480.00, 960.00),
('ORD-000008', '2026-03-15', 'Bikash Gurung', 'Pokhara', 'Cooking Oil 1L', 4, 320.00, 1280.00),
('ORD-000009', '2026-04-02', 'Puja Joshi', 'Lalitpur', 'Sugar 1kg', 5, 130.00, 650.00),
('ORD-000010', '2026-04-11', 'Suman Lama', 'Kathmandu', 'Rice 5kg', 2, 850.00, 1700.00),
('ORD-000011', '2026-04-17', 'Mina Bhandari', 'Birgunj', 'Milk 1L', 10, 95.00, 950.00),
('ORD-000012', '2026-05-01', 'Kiran Tamang', 'Hetauda', 'Wheat Flour 5kg', 4, 420.00, 1680.00),
('ORD-000013', '2026-05-08', 'Sabina KC', 'Kathmandu', 'Tea 500g', 1, 480.00, 480.00),
('ORD-000014', '2026-05-19', 'Prakash Oli', 'Nepalgunj', 'Cooking Oil 1L', 3, 320.00, 960.00),
('ORD-000015', '2026-06-03', 'Rita Shahi', 'Pokhara', 'Rice 5kg', 6, 850.00, 5100.00),
('ORD-000016', '2026-06-14', 'Dipesh Shah', 'Biratnagar', 'Sugar 1kg', 7, 130.00, 910.00),
('ORD-000017', '2026-07-02', 'Manisha Poudel', 'Lalitpur', 'Milk 1L', 8, 95.00, 760.00),
('ORD-000018', '2026-07-21', 'Nabin Basnet', 'Dharan', 'Wheat Flour 5kg', 2, 420.00, 840.00),
('ORD-000019', '2026-08-05', 'Alisha Gurung', 'Kathmandu', 'Tea 500g', 3, 480.00, 1440.00),
('ORD-000020', '2026-08-22', 'Suraj Yadav', 'Birgunj', 'Rice 5kg', 4, 850.00, 3400.00);

-- Quick validation queries
SELECT COUNT(*) AS total_orders FROM orders;
SELECT * FROM orders ORDER BY order_date;
SELECT city, COUNT(*) AS order_count, SUM(amount) AS total_sales
FROM orders
GROUP BY city
ORDER BY total_sales DESC;
