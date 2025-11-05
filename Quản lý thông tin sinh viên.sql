CREATE TABLE students (
id SERIAL PRIMARY KEY,
name VARCHAR(50),
age INT,
major VARCHAR(50),
gpa DECIMAL(3,2)
);

INSERT INTO students (name, age, major, gpa) VALUES
('An', 20, 'CNTT', 3.5),
('Bình', 21, 'Toán', 3.2),
('Cuong', 22, 'CNTT', 3.8),
('Dũng', 20, 'Vật lý', 3.0),
('Em', 21, 'CNTT', 2.9);

--1
insert into students(name, age, major, gpa) VALUES
('Hùng',23,'Hóa học',3.4);

--2
update students set gpa = 3.6 where name = 'Bình';

--3
delete from students where students.gpa<3.0;

--4
select name, major from students order by GPA DESC ;

--5
select name from students where major = 'CNTT';

--6
select name, age, major, gpa from students where gpa in(3.0,3.6);

--7
select name, age, major, gpa from students where name ilike'c%';

--8
select name, age, major, gpa from students order by name ASC limit 3;

select name, age, major, gpa from students  limit 3 offset 1;
