
create table students (
    id serial primary key,
    name varchar(50),
    age int,
    major varchar(50),
    gpa decimal(3,2)
);


create table scholarships (
    id serial primary key,
    student_id int references students(id),
    name varchar(50),
    amount decimal(10,2),
    year int
);


insert into students (name, age, major, gpa) values
('an', 20, 'cntt', 3.5),
('bình', 21, 'toán', 3.2),
('cuong', 22, 'cntt', 3.8),
('dũng', 20, 'vật lý', 3.0),
('em', 21, 'cntt', 2.9);


insert into scholarships (student_id, name, amount, year) values
((select id from students where name = 'an'), 'học bổng xuất sắc', 1000.00, 2025),
((select id from students where name = 'bình'), 'học bổng xuat sắc', 1200.00, 2025),
((select id from students where name = 'cuong'), 'học bổng khuyến khích', 500.00, 2025),
((select id from students where name = 'dũng'), 'học bổng khuyến khích', 400.00, 2025);

-- 1
insert into scholarships (student_id, name, amount, year)
values (
    (select id from students where name = 'em'),
    'học bổng khuyến khích',
    450.00,
    2025
);

-- 2
update students
set gpa = 4.0
where id = (select student_id from scholarships where name = 'học bổng xuất sắc');

-- 3
delete from scholarships
where student_id in (
    select id from students where gpa < 3.0
);

-- 4
select s.name as student_name, s.major, sch.name as scholarship_name, sch.amount
from students s
join scholarships sch on s.id = sch.student_id
where sch.year = 2025
order by sch.amount desc;

-- 5
select s.name as student_name, count(sch.id) as scholarship_count
from students s
join scholarships sch on s.id = sch.student_id
group by s.name
having count(sch.id) > 1;

-- 6
select s.name as student_name, s.major, sch.name as scholarship_name, sch.amount
from students s
join scholarships sch on s.id = sch.student_id
where s.name ilike '%c%' and sch.amount > 1000;

-- 7
select name, age, major, gpa
from students
order by gpa desc
limit 2;