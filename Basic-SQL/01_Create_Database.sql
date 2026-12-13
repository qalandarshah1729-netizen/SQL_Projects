
-- ==========================================
-- PROJECT: Basic SQL Practice
-- DATABASE: Company Database
-- DESCRIPTION: Creating a database, table,
-- inserting records and retrieving data.
-- ==========================================

-- STEP 1: Create Database
CREATE DATABASE company_db;

-- STEP 2: Create Employees Table
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

-- STEP 3: Insert Employee Records
INSERT INTO employees (id, name, department, salary)
VALUES
(1, 'Ali', 'IT', 50000),
(2, 'Ahmed', 'HR', 45000),
(3, 'Sara', 'Finance', 60000);

-- STEP 4: Display All Employees
SELECT * FROM employees;

-- STEP 5: Display Employees With Salary Above 45000
SELECT *
FROM employees
WHERE salary > 45000;

-- STEP 6: Sort Employees By Salary
SELECT *
FROM employees
ORDER BY salary DESC;
