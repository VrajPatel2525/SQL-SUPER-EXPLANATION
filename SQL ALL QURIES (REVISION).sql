CREATE DATABASE college_db;

use college_db;

create table students(
	id int primary key auto_increment,
    name varchar(50),
    age int,
    city varchar(50),
    marks int
);

insert into students(name,age,city,marks)
values	
	("vraj",20,"surat",85),
    ("yug",22,"surat",90),
    ("yash",25,"Mehsana",94),
    ("nayan",19,"patan",91),
    ("Nik",24,"surat",80),
    ("aryan",21,"navsari",92),
    ("ruddy",19,"mehsana",88);
    
select * from students;    

create table course(
	course_id int primary key auto_increment,
    std_id int,
    course_name varchar(50),
    
    foreign key (std_id)
    references students(id)
);

insert into course(std_id,course_name)
values	
	(1,"SQL"),
    (2,"NODE.JS"),
    (3,"PYTHON"),
    (4,"POWER BI");

select * from course;

-- create view std_view as
-- select name,age,city
-- from students;
-- INSERT INTO students(name,age,city)
-- VALUES('Vraj',20,'Surat');
-- select * from std_view;

-- SELECT *
-- FROM students s
-- WHERE EXISTS (
--     SELECT *
--     FROM course c
--     WHERE s.id=c.std_id
-- );


-- select avg(marks) from students;
-- select * from students
-- where marks > (
-- 	select avg(marks)
--     from students
-- );


-- select students.name,
--  course.course_name
--  from students
--  left join course
--  on students.id=course.std_id;
 
-- select students.name,
--  course.course_name
--  from students
--  right join course
--  on students.id=course.std_id;
 
-- select students.name,
--  course.course_name
--  from students
--  inner join course
--  on students.id=course.std_id;


-- SELECT city, COUNT(*)
-- FROM students
-- GROUP BY city
-- HAVING COUNT(*) > 1;

-- select city, count(*) from students group by city;
-- select avg(marks) from students;
-- select max(marks) from students;
-- select min(marks) from students;
-- select sum(marks) from students;


-- alter table student

-- where city like "s____";
-- where city like "%t";
-- where city not like "s%";

-- limit 1,1;
-- order by age asc;
-- order by city desc;

-- delete from students
-- where id = 4;

-- update students
-- set age=18,
-- 	city="Bharuch"
-- where id = 4;


-- where age between 20 and 24;
-- where city='surat'
-- or age <= 22;

-- DROP TABLE students;
-- truncate table students;

-- DROP TABLE course;
-- truncate table course;


show tables; 

DESC  students;    
DESC  course;  
