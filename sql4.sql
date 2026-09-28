drop database college;
create database college;
use college;

create table teacher(
teacher_id int,
teacher_name varchar(50),
teacher_subject varchar(50)
);

desc teacher;

use college;

create table student(
student_rollno int,
student_name varchar(50),
student_marks int
);

desc student;

insert into student values(101,"neha",85);
insert into student values(102,"seema",86);
insert into student values(103,"rani",87);

insert into teacher values(1,"ram","science");
insert into teacher values(2,"roshni","arts");

select * from teacher;
select * from student;

use college;

insert into student values(104,"riya",84);
insert into student values(105,"siddhi",76);
insert into student values(106,"reema",83);

select * from student;

insert into student values(107,"rina",86);
insert into student values(108,"riddhi",79);
insert into student values(109,"aryan",89);
insert into student values(200,"aditya",81);
insert into student values(201,"ronak",73);
insert into student values(202,"omkar",73);

select * from student;
drop table student;
drop table teacher;

create table student(
student_id int primary key,
student_name varchar (50) not null,
student_marks int
);

create table teacher(
teacher_id int primary key,
teacher_name varchar(50) not null,
teacher_subject varchar(50),
student_id int,
foreign key ( student_id ) references student(student_id)
);

select * from teacher;
desc teacher;

create table employees(
employees_id INT PRIMARY KEY,
national_id VARCHAR(50) UNIQUE,
first_name VARCHAR(50) NOT NULL,
age int CHECK (age >= 18),
country VARCHAR (50) DEFAULT 'India'
);

select * from  employees; 

insert into  employees values(1,"101","neha",21,"nepal");

use college;

insert into  employees values(2,"102","sneha",41,"nepal");

select * from  employees; 

select employees_id, national_id from  employees;

select employees_id, age as employees_age  from  employees;

insert into  employees values(3,"103","mahi",21,"nepal");

use college;

create database school;

drop table teacher;

DROP TABLE teacher;

CREATE TABLE teacher (
    teacher_id INT,
    teacher_name VARCHAR(50),
    teacher_subject VARCHAR(50),
    age INT,
    salary DECIMAL(10,2),
    city VARCHAR(50),
    is_active BOOLEAN
);

create database food;

use food;

desc food;


