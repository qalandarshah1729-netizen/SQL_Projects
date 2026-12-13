
-- ==========================================
-- PROJECT: SQL SELECT, WHERE AND ORDER BY
-- DATABASE: company_db
-- DESCRIPTION: Retrieving, filtering and
-- sorting employee records.
-- ==========================================

-- 1. Display all employees
SELECT *
FROM employees;

-- 2. Display specific columns
SELECT name, salary
FROM employees;

-- 3. Find employees earning more than 45000
SELECT *
FROM employees
WHERE salary > 45000;

-- 4. Sort employees by salary (Ascending)
SELECT *
FROM employees
ORDER BY salary ASC;

-- 5. Sort employees by salary (Descending)
SELECT *
FROM employees
ORDER BY salary DESC;

-- 6. Find employees in IT department
SELECT *
FROM employees
WHERE department = 'IT';

-- 7. Find employees earning between 45000 and 60000
SELECT *
FROM employees
WHERE salary BETWEEN 45000 AND 60000;

-- 8. Find employees from IT or HR
SELECT *
FROM employees
WHERE department IN ('IT', 'HR');

-- 9. Search employee names starting with A
SELECT *
FROM employees
WHERE name LIKE 'A%';

-- 10. Display employees with highest salary first
SELECT name, department, salary
FROM employees
ORDER BY salary DESC
LIMIT 1;
