CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
	city VARCHAR(50)
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10, 2)
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    product_id INT REFERENCES products(id),
    quantity INT,
    order_date DATE
);

INSERT INTO customers (name, city) VALUES
('An','Hà Nội'), ('Bình','HCM'), ('Cường','Đà Nẵng'), ('Dương','Hà Nội'), ('Em','HCM');

INSERT INTO products (name, category, price) VALUES
('Laptop Dell', 'Electronics', 1500.00),
('Chuột Logitech', 'Electronics', 25.50),
('Bàn phím Razer', 'Electronics', 120.00),
('Tủ lạnh LG', 'Home Appliances', 800.00),
('Máy giặt Samsung', 'Home Appliances', 600.00);

INSERT INTO orders (customer_id, product_id, quantity, order_date) VALUES
(1, 1, 2, '2025-10-01'),
(2, 2, 3, '2025-10-02'),
(3, 3, 1, '2025-10-03'),
(4, 4, 2, '2025-10-04'),
(5, 5, 1, '2025-10-05');

--1 
INSERT INTO orders (customer_id, product_id, quantity, order_date) VALUES
(5, 1, 1, '2025-10-10');

--2
update orders set quantity =3 where customer_id = 1;

--3
delete from orders where quantity =0;

--4
select c."name", p."name",(p.price * o.quantity) as tong_tien from customers c right join orders o on c.id = o.customer_id  left join products p on o.product_id = p.id 
order by tong_tien desc;

--5
select c."name", (p.price * o.quantity) as tong_tien from customers c right join orders o on c.id = o.customer_id  left join products p on o.product_id = p.id 
where (p.price * o.quantity) > 2000;

--6
select c."name", c.city from customers c right join orders o on c.id = o.customer_id  left join products p on o.product_id = p.id where c.city like'HCM' and p.category like'Electronics';

--7
select c."name", c.city, (p.price*o.quantity) as tong_tien from customers c right join orders o on c.id = o.customer_id  left join products p on o.product_id = p.id order by (p.price*o.quantity) desc limit 2;

--8
select p.name, p.category, p.price
from products p
left join orders o on p.id = o.product_id
where o.product_id is null;