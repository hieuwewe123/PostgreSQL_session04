
create table students (
    id serial primary key,
    name varchar(50),
    major varchar(50)
);


create table books (
    id serial primary key,
    title varchar(50),
    author varchar(50),
    category varchar(50)
);


create table borrowings (
    id serial primary key,
    student_id int references students(id),
    book_id int references books(id),
    borrow_date date,
    return_date date
);


insert into students (name, major) values
('an', 'cntt'),
('bình', 'toán'),
('cuong', 'cntt'),
('dũng', 'vật lý'),
('em', 'cntt');

insert into books (title, author, category) values
('cơ sở dữ liệu', 'nguyễn văn a', 'cntt'),
('lập trình python', 'trần thị b', 'cntt'),
('giải tích', 'lê văn c', 'toán'),
('vật lý đại cương', 'phạm thị d', 'vật lý'),
('lịch sử việt nam', 'hoàng văn e', 'lịch sử');

insert into borrowings (student_id, book_id, borrow_date, return_date) values
(1, 1, '2025-10-01', null), -- an
(2, 3, '2025-10-02', '2025-10-10'), -- bình
(3, 2, '2025-10-03', null), -- cuong
(4, 4, '2025-10-04', '2025-10-12'), -- dũng
(1, 5, '2025-10-05', null); -- an

-- 1
insert into borrowings (student_id, book_id, borrow_date, return_date)
values (
    (select id from students where name = 'em'),
    (select id from books where title = 'cơ sở dữ liệu'),
    '2025-10-20',
    null
);

-- 2
update borrowings
set return_date = '2025-10-15'
where student_id = (select id from students where name = 'cuong')
and book_id = (select id from books where title = 'lập trình python');

-- 3
delete from borrowings
where student_id in (select id from students where name like 'd%')
and return_date is not null;

-- 4
select s.name, b.title, bo.borrow_date, bo.return_date
from students s
join borrowings bo on s.id = bo.student_id
join books b on bo.book_id = b.id
where bo.return_date is null
order by bo.borrow_date asc;

-- 5
select s.name, count(bo.id) as borrow_count
from students s
join borrowings bo on s.id = bo.student_id
group by s.name
having count(bo.id) > 1;

-- 6
select distinct b.title, b.category
from books b
join borrowings bo on b.id = bo.book_id
where b.category = 'cntt' and bo.return_date is null;

-- 7
select s.name, count(bo.id) as borrow_count
from students s
left join borrowings bo on s.id = bo.student_id
group by s.name
order by count(bo.id) desc
limit 3;