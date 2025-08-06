create table staff (
  staff_id serial primary key,
  staff_name varchar(100) not null,
  email_staff varchar(100) unique,
  role varchar(50),
  joining_date date,
  salary numeric(10,2)
);

select * from staff;

--------also add contraint to not allow date before 2000-----------------------------

alter table staff add constraint range_of_date check(joining_date >= '2000-01-01');

--------add constraint to not allow negative values -----------------------------------

create table employees (
  id SERIAL primary key,
  name VARCHAR(100),
  department VARCHAR(50),
  age INT,
  salary decimal(10,2),
  experience INT
);

select * from employees;

alter table employees add constraint not_allow_negative check (age >=0);

---select student_count from college-------------------------------------------------------------------
----where not NULL student_count-----------------------------------------------------------------------
--- order by student_count desc limit 1-----------------------------------------------------------------

create table collage(
student_id serial primary key,
student_name varchar(100),
student_count int
);

select * from collage;

insert into collage(student_id,student_name,student_count)values
(1,'abc college',1000),
(2,'lmn university',1400),
(3,'pqr institute',1800),
(4,'str academy',600),
(5,'us university',null),
(6,'uk university',1900);

select * from collage;

---select student_count from college-------------------------------------------------

select student_count from collage;

----where not NULL student_count----------------------------------------------------------

select * from collage where student_count is not null;

--- order by student_count desc limit 1--------------------------------------------------------------

select student_count from collage order by student_count desc limit 5;


---select student_count from college-------------------------------------------------------------------
----where not NULL student_count-----------------------------------------------------------------------
--- order by student_count desc limit 1-----------------------------------------------------------------

select student_count from collage where student_count is not null order by student_count desc limit 1;


select * from collage;



