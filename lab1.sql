-- Lab 1.1: Create database and students table
CREATE DATABASE school_db;
GO

USE school_db;
GO

CREATE TABLE students (
    student_id INT PRIMARY KEY IDENTITY(1,1),
    student_name VARCHAR(100),
    age INT,
    class VARCHAR(50),
    address VARCHAR(200)
);

-- Lab 1.2: Insert records
INSERT INTO students (student_name, age, class, address) VALUES
('Amit Sharma', 12, '6th', 'Delhi'),
('Priya Mehta', 11, '5th', 'Mumbai'),
('Ravi Kumar', 14, '8th', 'Chennai'),
('Sneha Patel', 10, '4th', 'Ahmedabad'),
('Karan Singh', 13, '7th', 'Jaipur');

-- Retrieve all records
SELECT * FROM students;

-- Lab 1.3: Select specific columns
SELECT student_name, age FROM students;


-- Lab 1.4: Students with age > 10
SELECT * FROM students
WHERE age > 10;

