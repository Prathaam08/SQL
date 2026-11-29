create table students(
		student_id int PRIMARY KEY,
		name VARCHAR(50) NOT NULL,
		email VARCHAR(100) UNIQUE,
		age int check (age>17),
		city VARCHAR(50) default 'Mumbai',
		fees NUMERIC(10,2)
);

create table employees(
		employee_id int PRIMARY KEY,
		employee_name VARCHAR(50) NOT NULL,
		email VARCHAR(100) UNIQUE,
		salary numeric(10,2)
);

alter table employees
add column department varchar(50);

insert into students(student_id,name,email,age,city,fees)
		values(1 , 'pratham more','morepratham@gmail.com', 25 , 'ulhasnagar' , 40000),
		(2 , 'nikhil patil','nikhil@gmail.com', 23 , 'vikroli' , 20000),
		(3 , 'adesh waghe','adesh@gmail.com', 27 , 'chembur' , 50000),
		(4 , 'sahil katke','sahil@gmail.com', 24 , 'bhandup' , 60000),
		(5 , 'vinayak bidgar','vinayak@gmail.com', 26 , 'juinagar' , 10000),
		(6 , 'pradeep yadav','pradeep@gmail.com', 22 , 'govandi' , 70000),
		(7 , 'nitin jadhav','nitin@gmail.com', 28 , 'ulhasnagar' , 80000),
		(8 , 'om bhoi','om@gmail.com', 21 , 'Kalyan' , 20000),
		(9 , 'rupesh patil','rupesh@gmail.com', 23 , 'ulhasnagar' , 90000),
		(10 , 'rohit more','rohit@gmail.com', 25 , 'Kalyan' , 50000);

-- Operations

select * from students order by student_id asc;

--Change Pratham's fees to 50000.
update students 
set fees=50000 where student_id=1

-- Change all students from Kalyan to Mumbai.
update students
set city = 'mumbai'
where city = 'Kalyan'

-- Change the city of students older than 25 to Pune.
select city,age from students;
update students
set city = 'pune'
where age >25;

-- Update the age of student ID 5 to 27.
UPDATE students
set age = 27 
where student_id = 5

-- Delete the student whose ID is 10.
delete from students
where student_id=10

-- Delete all students belonging to Pune.
delete from students
where city = 'mumbai'

-- Delete students whose fees are below 40000.
delete from students
where fees <= 40000

-- Delete the entire employees table.
drop table employees

-- Delete students whose age is between 20 and 23.
delete from students
WHERE age BETWEEN 20 AND 23;


-- Data types and table structure

create table products(
		product_id int primary key,
		product_name varchar(50) not null,
		price numeric(10,2) check (price< 0),
		quantity int,
		manufactured_date date
);

select * from products
		