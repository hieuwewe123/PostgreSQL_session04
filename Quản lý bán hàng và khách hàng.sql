create table customers (
    id serial primary key,
    name varchar(50),
    city varchar(50)
);

create table orders (
    id serial primary key,
    customer_id int references customers(id),
    product varchar(50),
    quantity int,
    price decimal(10,2),
    order_date date
);

insert into customers (name, city) values
('an', 'hà nội'),
('bình', 'hcm'),
('cuong', 'đà nẵng'),
('dũng', 'hà nội');

insert into orders (customer_id, product, quantity, price, order_date) values
(1, 'laptop', 2, 1500.00, '2025-10-01'),
(2, 'chuột', 5, 25.50, '2025-10-02'),
(3, 'bàn phím', 3, 120.00, '2025-10-03'),
(1, 'laptop', 1, 1500.00, '2025-10-05'),
(4, 'tủ lạnh', 1, 800.00, '2025-10-06');

--1
insert into management.orders(customer_id, product, quantity, price, order_date) values
(2, 'laptop', 1, 1500.00, '2025-10-10');

--2
update management.orders set quantity = 3 where customer_id = 1;

--3
delete from management.orders where quantity = 0;

--4
select c.name, o.product, (o.price * o.quantity) as total_amount
from management.customers c
join management.orders o on c.id = o.customer_id
order by (o.price * o.quantity) desc;

--5
select c.name, sum(o.price * o.quantity) as total_amount
from management.customers c
join management.orders o on c.id = o.customer_id
group by c.name
having sum(o.price * o.quantity) > 2000;

--6
select distinct c.name, c.city, o.product
from management.customers c
join management.orders o on c.id = o.customer_id
where c.city = 'hà nội' and o.product ilike '%laptop%';

--7
select distinct c.name, c.city, o.product
from management.customers c
join management.orders o on c.id = o.customer_id
where c.city = 'hà nội' and o.product ilike '%laptop%';

--8
select c.name, sum(o.price * o.quantity) as total_amount
from management.customers c
join management.orders o on c.id = o.customer_id
group by c.name
order by sum(o.price * o.quantity) desc
limit 3;
