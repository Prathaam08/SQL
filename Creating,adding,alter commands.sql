CREATE TABLE employee(
	employee_id serial PRIMARY KEY,
	name varchar(100) NOT NULL,
	role varchar(50),
	departments varchar(50),
	hire_date DATE,
	salary NUMERIC(10,2)
);

SELECT * FROM employee;

INSERT INTO employee(name,role,departments,hire_date,salary)
	VALUES('Pratham','AI Engineer','Development','2027-01-15', 1000000), 
			('Rahul', 'Python Developer', 'Development', '2027-02-20', 450000.00),
			('Amit', 'Data Scientist', 'Analytics', '2027-04-05', 600000.00),
			('Sneha', 'AI Engineer', 'Artificial Intelligence', '2027-05-11', 550000.00),
			('Rohan', 'Backend Developer', 'Development', '2027-04-22', 500000.00),
			('Karan', 'Machine Learning Engineer', 'AI/ML', '2027-03-30', 650000.00);


ALTER TABLE employee
RENAME COLUMN department to departments;


TRUNCATE TABLE employee RESTART IDENTITY;
	

