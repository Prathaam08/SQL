
CREATE TABLE user1(
		user_id SERIAL PRIMARY KEY,
		name VARCHAR(50) NOT NULL,
		email VARCHAR(50) UNIQUE,
		age INT CHECK (age>=18),
		city VARCHAR(50) 
);

INSERT INTO user1(name,email,age,city)
		VALUES('Pratham More', 'morepratham48@gmail.com' ,25, 'Ulhasnagar'),
		('Aniket Sharma', 'aniket.sharma@gmail.com', 23, 'Ambernath'),
		('Rohan Patil', 'rohan.patil@gmail.com', 27, 'Kalyan'),
		('Neha Kulkarni', 'neha.kulkarni@gmail.com', 24, 'Thane'),
		('Vishal Jadhav', 'vishal.jadhav@gmail.com', 26, 'Dombivli');

SELECT * FROM user1

TRUNCATE TABLE user1 RESTART IDENTITY;

UPDATE user1 SET age = 22 WHERE user_id= 1

SELECT * FROM user1 ORDER BY user_id ASC;

UPDATE user1 
SET age = age + 1 
WHERE name LIKE '%More'
