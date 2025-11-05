CREATE TABLE products (
id SERIAL PRIMARY KEY,
name VARCHAR(50),
category VARCHAR(50),
price DECIMAL(10, 2),
stock INT
);

INSERT INTO products (name, category, price, stock) VALUES
('Laptop Dell', 'Electronics', 1500.00, 5),
('Chuột Logitech', 'Electronics', 25.50, 50),
('Bàn phím Razer', 'Electronics', 120.00, 20),
('Tủ lạnh LG', 'Home Appliances', 800.00, 3),
('Máy giặt Samsung', 'Home Appliances', 600.00, 2);

--1
INSERT INTO products (name, category, price, stock) VALUES
('Điều hòa Panasonic', 'Home Appliances', 400.00, 10);

--2
UPDATE products
SET stock = 7
WHERE name = 'Laptop Dell';

--3
DELETE FROM products
WHERE stock = 0;

--4
SELECT name, category, price, stock
FROM products
ORDER BY price ASC;

--5
SELECT DISTINCT category
FROM products;

--6
SELECT name, category, price, stock
FROM products
WHERE price BETWEEN 100 AND 1000;

--7
SELECT name, category, price, stock
FROM products
WHERE name ILIKE '%LG%' OR name ILIKE '%Samsung%';

--8
SELECT name, category, price, stock
FROM products
ORDER BY price DESC
LIMIT 2;

SELECT name, category, price, stock
FROM products
ORDER BY price DESC
LIMIT 2 OFFSET 1;