-- Lab 1.5: Create teachers table
CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY IDENTITY(1,1),
    teacher_name VARCHAR(100) NOT NULL,
    subject VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE
);


-- Lab 1.6: Add teacher_id foreign key to students table
ALTER TABLE students
ADD teacher_id INT;

ALTER TABLE students
ADD CONSTRAINT FK_Student_Teacher
FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id);


-- Lab 1.7: Create courses table
CREATE TABLE courses (
    course_id INT PRIMARY KEY IDENTITY(1,1),
    course_name VARCHAR(100),
    course_credits INT
);


-- Lab 1.8: Create another database
CREATE DATABASE university_db;

-- Lab 1.9: Add new column
ALTER TABLE courses
ADD course_duration VARCHAR(50);


-- Lab 1.10: Drop a column
ALTER TABLE courses
DROP COLUMN course_credits;


-- Lab 1.11: Drop teachers
DROP TABLE teachers;


-- Lab 1.12: Drop students
DROP TABLE students;

-- Verify (should return error if table removed)
SELECT * FROM students;

