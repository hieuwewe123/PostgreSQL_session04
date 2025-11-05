create table customers (
    customer_id serial primary key,
    full_name varchar(100),
    email varchar(100) unique,
    phone varchar(20),
    city varchar(50),
    join_date date
);

create table products (
    product_id serial primary key,
    product_name varchar(100),
    category varchar(50),
    price numeric(10,2),
    stock_quantity int
);

create type order_status as enum('pending', 'confirmed');

create table orders (
    order_id serial primary key,
    customer_id int references customers(customer_id),
    order_date timestamp,
    total_amount numeric(10,2),
    status order_status
);

create table order_detail(
    order_id int,
    foreign key (order_id) references orders(order_id),
    product_id int,
    foreign key (product_id) references products(product_id),
    primary key (order_id,product_id),
    quantity int,
    price float
);

insert into customers (full_name, email, phone, city, join_date) values
('nguyen van a', 'nva@example.com', '0123456789', 'hanoi', '2024-01-01'),
('tran thi b', 'ttb@example.com', '0987654321', 'hcmc', '2024-01-15'),
('le van c', 'lvc@example.com', '0111222333', 'da nang', '2024-02-01'),
('pham thi d', 'ptd@example.com', '0444555666', 'hanoi', '2024-02-15'),
('hoang van e', 'hve@example.com', '0777888999', 'hcmc', '2024-03-01'),
('vu thi f', 'vtf@example.com', '0001112222', 'da nang', '2024-03-15'),
('do van g', 'dvg@example.com', '3334445555', 'hanoi', '2024-04-01'),
('bui thi h', 'bth@example.com', '6667778888', 'hcmc', '2024-04-15'),
('ngo van i', 'nvi@example.com', '9990001111', 'da nang', '2024-05-01'),
('dang thi j', 'dtj@example.com', '2223334444', 'hanoi', '2024-05-15');

insert into products (product_name, category, price, stock_quantity) values
('laptop dell', 'electronics', 1500.00, 10),
('smartphone samsung', 'electronics', 800.00, 20),
('tablet ipad', 'electronics', 500.00, 15),
('headphones sony', 'electronics', 100.00, 30),
('smart tv lg', 'electronics', 1200.00, 5),
('t-shirt cotton', 'clothing', 20.00, 50),
('jeans levi', 'clothing', 60.00, 40),
('dress summer', 'clothing', 45.00, 25),
('sneakers nike', 'clothing', 80.00, 35),
('jacket winter', 'clothing', 150.00, 20),
('python programming', 'books', 40.00, 100),
('data science guide', 'books', 55.00, 80),
('sql mastery', 'books', 30.00, 90),
('machine learning basics', 'books', 65.00, 70),
('web development', 'books', 35.00, 60);

insert into orders (customer_id, order_date, total_amount, status) values
(1, '2025-01-01 10:00:00', 1600.00, 'confirmed'),
(2, '2025-01-02 11:00:00', 900.00, 'pending'),
(3, '2025-01-03 12:00:00', 520.00, 'confirmed'),
(4, '2025-01-04 13:00:00', 200.00, 'pending'),
(5, '2025-01-05 14:00:00', 1250.00, 'confirmed'),
(6, '2025-01-06 15:00:00', 65.00, 'pending'),
(7, '2025-01-07 16:00:00', 105.00, 'confirmed'),
(8, '2025-01-08 17:00:00', 215.00, 'pending');

insert into order_detail (order_id, product_id, quantity, price) values
(1, 1, 1, 1500.00),
(1, 6, 5, 20.00),
(2, 2, 1, 800.00),
(2, 7, 1, 100.00),
(3, 3, 1, 500.00),
(3, 11, 1, 20.00),
(4, 4, 2, 100.00),
(5, 5, 1, 1200.00),
(5, 8, 1, 50.00),
(6, 12, 1, 55.00),
(7, 9, 1, 40.00),
(7, 13, 2, 30.00),
(8, 10, 1, 150.00),
(8, 14, 1, 65.00);

update products
set price = price * 1.10
where category = 'electronics';

update customers
set phone = '0123456790'
where email = 'nva@example.com';

update orders
set status = 'confirmed'
where status = 'pending';

delete from products
where stock_quantity = 0;

delete from customers
where customer_id not in (
    select distinct customer_id from orders
);

-- 1
select * 
from customers
where full_name ilike '%van%';

-- 2
select * 
from products
where price between 50 and 500;

-- 3
select * 
from customers
where phone is null;

-- 4
select product_name, price 
from products
order by price desc
limit 5;

-- 5
select * 
from orders
order by order_id
limit 5 offset 0;  -- trang 1

-- 6
select city, count(distinct customer_id) as total_customers
from customers
group by city;

-- 7
select * 
from orders
where order_date::date between '2025-01-02' and '2025-01-06';

-- 8
select p.product_id, p.product_name 
from products p
where not exists (
    select 1 
    from order_detail od
    where od.product_id = p.product_id
);

