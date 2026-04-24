-- create a new database if that database is not exist
CREATE DATABASE IF NOT EXISTS student_db;

-- use an existing database
USE student_db;

-- create a new table if that table is not exist
CREATE TABLE IF NOT EXISTS students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL
);

-- add a new record in existing table
INSERT INTO students (name, email) VALUES 
('Alice', 'alice@gmail.com'),
('Bob', 'bob@gmail.com')
;

SELECT * FROM students;

-- update an existing record in existing table
UPDATE students
SET NAME = 'Alfred Schmidt', email = 'alfred@gmail.com'
WHERE id = 3;

SELECT * FROM students;

-- delete an existing record into existing table
DELETE FROM students WHERE email = 'alfred@gmail.com';
SELECT * FROM students;

-- add a new column into existing table with default value
ALTER TABLE students 
	ADD COLUMN phone VARCHAR(12) DEFAULT '09012345678';
    
SELECT * FROM students;

-- rename an existing column into existing table
ALTER TABLE students
	RENAME COLUMN phone TO mobile_phone;
    
SELECT * FROM students;

-- remove an existing column into existing table
ALTER TABLE students
	DROP COLUMN mobile_phone;
    
SELECT * FROM students;

-- add a new column into existing table with check constraint
ALTER TABLE students 
	ADD COLUMN age INT CHECK (age >= 18);
    
SELECT * FROM students;

-- will be receive error because age < 18 
-- -> violate constraint age >= 18
INSERT INTO students (name, email, phone, age) VALUES 
('Alice', 'alice@gmail.com', '090123456789', 17)
;

-- will be insert successfully
INSERT INTO students (name, email, phone, age) VALUES 
('Charlie', 'charlie@gmail.com', '090123456789', 18)
;

SELECT * FROM students;

-- drop a table if it is existing
DROP TABLE IF EXISTS students;

-- drop a database if it is existing
DROP DATABASE IF EXISTS student_db;

