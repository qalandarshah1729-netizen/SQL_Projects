-- SELECT statement
SELECT * FROM employees;

-- Select specific columns
SELECT name, salary FROM employees;

-- WHERE condition
SELECT * FROM employees
WHERE salary > 45000;

-- ORDER BY ascending
SELECT * FROM employees
ORDER BY salary ASC;

-- ORDER BY descending
SELECT * FROM employees
ORDER BY salary DESC;

-- Find employees from IT department
SELECT * FROM employees
WHERE department = 'IT';
