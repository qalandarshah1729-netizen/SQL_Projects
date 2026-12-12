-- My First SQL Project

-- Create a database
CREATE DATABASE company_db;

-- Create an employees table
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

-- Insert employee records
INSERT INTO employees
VALUES
(1, 'Ali', 'IT', 50000),
(2, 'Ahmed', 'HR', 45000),
(3, 'Sara', 'Finance', 60000);

-- Display all employees
SELECT * FROM employees;

-- Find employees with salary above 50000
SELECT *
FROM employees
WHERE salary > 50000;
