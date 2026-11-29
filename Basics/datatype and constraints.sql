CREATE TABLE users(
		user_id INT PRIMARY KEY,
		name VARCHAR(50) NOT NULL,
		email VARCHAR(50) UNIQUE,
		age INT CHECK (age>=18),
		reg_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users(user_id,name,email,age)
		VALUES(101, 'Pratham More', 'morepratham48@gmail.com' ,22);

SELECT * FROM users