-- Basic SQL Practice

CREATE DATABASE company_db;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees
VALUES
(1, 'Ali', 'IT', 50000),
(2, 'Ahmed', 'HR', 45000),
(3, 'Sara', 'Finance', 60000);

SELECT * FROM employees;
