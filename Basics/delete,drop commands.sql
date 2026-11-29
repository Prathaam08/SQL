CREATE TABLE employee2(
	employee_id int PRIMARY KEY,
	name varchar(100) NOT NULL,
	role varchar(50),
	department varchar(50),
	hire_date DATE,
	salary NUMERIC(10,2)
);

SELECT * FROM employee2

INSERT INTO employee2(employee_id,name,role,department,hire_date,salary)
		VALUES(101, 'Pratham','AI Engineer','Development','2027-01-15', 1000000), 
			(102, 'Rahul', 'Python Developer', 'Development', '2027-02-20', 450000.00),
			(103, 'Amit', 'Data Scientist', 'Analytics', '2027-04-05', 600000.00),
			(104, 'Sneha', 'AI Engineer', 'Artificial Intelligence', '2027-05-11', 550000.00),
			(105, 'Rohan', 'Backend Developer', 'Development', '2027-04-22', 500000.00),
			(106, 'Karan', 'Machine Learning Engineer', 'AI/ML', '2027-03-30', 650000.00);


DELETE FROM employee2
WHERE employee_id = 105;


ALTER TABLE employee2
DROP COLUMN salary;

DROP TABLE IF EXIST employee2;
DROP DATABASE IF EXIST company;
