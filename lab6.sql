-- Lab 3.1: Create departments table
USE school_db;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

INSERT INTO departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

-- Create employees table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2),
    dept_id INT FOREIGN KEY REFERENCES departments(dept_id)
);

INSERT INTO employees VALUES
(101, 'John', 55000, 1),
(102, 'Alice', 60000, 2),
(103, 'David', 45000, 2),
(104, 'Sophia', 70000, 3);

-- INNER JOIN
SELECT e.emp_id, e.emp_name, e.salary, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;


-- Lab 3.2: LEFT JOIN
SELECT d.dept_id, d.dept_name, e.emp_name
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id;

-- Lab 3.3: GROUP BY count
SELECT d.dept_name, COUNT(e.emp_id) AS total_employees
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;


-- Lab 3.4: AVG aggregate
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Lab 3.5: Stored procedure by department
CREATE PROCEDURE GetEmployeesByDept
    @DeptName VARCHAR(50)
AS
BEGIN
    SELECT e.emp_id, e.emp_name, e.salary, d.dept_name
    FROM employees e
    INNER JOIN departments d ON e.dept_id = d.dept_id
    WHERE d.dept_name = @DeptName;
END;

-- Execute
EXEC GetEmployeesByDept 'IT';

-- Lab 3.6: Stored procedure by course_id
CREATE PROCEDURE GetCourseDetails
    @CourseID INT
AS
BEGIN
    SELECT * FROM courses WHERE course_id = @CourseID;
END;

-- Execute
EXEC GetCourseDetails 2;

-- Lab 3.7: View with employees + department
CREATE VIEW vw_EmployeeDept AS
SELECT e.emp_id, e.emp_name, e.salary, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;

-- View usage
SELECT * FROM vw_EmployeeDept;


-- Lab 3.8: Alter view
ALTER VIEW vw_EmployeeDept AS
SELECT e.emp_id, e.emp_name, e.salary, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id
WHERE e.salary >= 50000;

-- Test
SELECT * FROM vw_EmployeeDept;


-- Lab 3.9: Log trigger for insert
CREATE TABLE emp_log (
    log_id INT IDENTITY(1,1) PRIMARY KEY,
    emp_id INT,
    action VARCHAR(20),
    log_date DATETIME DEFAULT GETDATE()
);

CREATE TRIGGER trg_EmpInsert
ON employees
AFTER INSERT
AS
BEGIN
    INSERT INTO emp_log (emp_id, action)
    SELECT emp_id, 'INSERT'
    FROM inserted;
END;


-- Lab 3.10: Add column last_modified
ALTER TABLE employees ADD last_modified DATETIME;

-- Update trigger
CREATE TRIGGER trg_EmpUpdate
ON employees
AFTER UPDATE
AS
BEGIN
    UPDATE employees
    SET last_modified = GETDATE()
    WHERE emp_id IN (SELECT emp_id FROM inserted);
END;
