CREATE DATABASE StudentManagement;

-- Create Students table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    age INT,
    department VARCHAR(50),
    email VARCHAR(100)
);
-- Insert student records
INSERT INTO Students
(student_id, student_name, age, department, email)
VALUES
(1, 'Ali', 22, 'Computer Science', 'ali@gmail.com'),
(2, 'Ahmed', 23, 'Software Engineering', 'ahmed@gmail.com'),
(3, 'Sara', 21, 'Information Technology', 'sara@gmail.com'),
(4, 'Ayesha', 22, 'Computer Science', 'ayesha@gmail.com'),
(5, 'Usman', 24, 'Data Science', 'usman@gmail.com');

-- Display all students
SELECT * FROM Students;

-- Find a student by ID
SELECT * FROM Students
WHERE student_id = 1;

SELECT * FROM Students
WHERE department = 'Computer Science';

SELECT * FROM Students
WHERE age > 21;

-- Update Ali's age
UPDATE Students
SET age = 23
WHERE student_id = 1;

-- Delete Ahmed's record
DELETE FROM Students
WHERE student_id = 2;

DELETE FROM Students
WHERE department = 'Data Science';

SELECT * FROM Students
ORDER BY age ASC;

SELECT * FROM Students
ORDER BY age DESC;


SELECT * FROM Students
ORDER BY student_name ASC;

SELECT COUNT(*) AS total_students
FROM Students;

SELECT AVG(age) AS average_age
FROM Students;

SELECT SUM(age) AS total_age
FROM Students;

SELECT MIN(age) AS youngest_student
FROM Students;

SELECT MAX(age) AS oldest_student
FROM Students;

SELECT department, COUNT(*) AS total_students
FROM Students
GROUP BY department;

SELECT department, AVG(age) AS average_age
FROM Students
GROUP BY department;

SELECT department, COUNT(*) AS total_students
FROM Students
GROUP BY department
ORDER BY total_students DESC;

SELECT department, COUNT(*) AS total_students
FROM Students
GROUP BY department
HAVING COUNT(*) > 1;

SELECT department, AVG(age) AS average_age
FROM Students
GROUP BY department
HAVING AVG(age) > 21;

-- Create Enrollments table
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_name VARCHAR(100),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Enrollments
VALUES
(1, 1, 'Database Systems'),
(2, 1, 'Python Programming'),
(3, 3, 'Data Analysis'),
(4, 4, 'Web Development');

SELECT
    Students.student_name,
    Enrollments.course_name
FROM Students
INNER JOIN Enrollments
ON Students.student_id = Enrollments.student_id;

SELECT
    Students.student_name,
    Enrollments.course_name
FROM Students
LEFT JOIN Enrollments
ON Students.student_id = Enrollments.student_id;

SELECT
    Students.student_name,
    Enrollments.course_name
FROM Students
RIGHT JOIN Enrollments
ON Students.student_id = Enrollments.student_id;

SELECT
    Students.student_name,
    Enrollments.course_name
FROM Students
FULL OUTER JOIN Enrollments
ON Students.student_id = Enrollments.student_id;

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    manager_id INT
);

INSERT INTO Employees VALUES
(1, 'Ahmed', NULL),
(2, 'Ali', 1),
(3, 'Sara', 1),
(4, 'Usman', 2),
(5, 'Ayesha', 2);

SELECT
    E.employee_name AS Employee,
    M.employee_name AS Manager
FROM Employees E
LEFT JOIN Employees M
ON E.manager_id = M.employee_id;

SELECT student_name AS name
FROM Students

UNION

SELECT employee_name AS name
FROM Employees;

SELECT student_name AS name
FROM Students

UNION ALL

SELECT employee_name AS name
FROM Employees;

SELECT *
FROM Students
WHERE department IN (
    SELECT department
    FROM Students
    GROUP BY department
    HAVING COUNT(*) >= 2
);

SELECT *
FROM Students
WHERE age = (
    SELECT MAX(age)
    FROM Students
);

SELECT *
FROM Students
WHERE age < (
    SELECT AVG(age)
    FROM Students
);

CREATE VIEW StudentDetails AS
SELECT student_id, student_name, department
FROM Students;

SELECT * FROM StudentDetails;

SELECT *
FROM StudentDetails
WHERE department = 'Computer Science';

UPDATE StudentDetails
SET department = 'Data Science'
WHERE student_id = 1;

DROP VIEW StudentDetails;

CREATE INDEX idx_student_name
ON Students(student_name);

SELECT *
FROM Students
WHERE student_name = 'Ali';

CREATE UNIQUE INDEX idx_student_email
ON Students(email);

DROP INDEX idx_student_name;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    student_id INT REFERENCES Students(student_id)
);

CREATE TABLE Teachers (
    teacher_id INT PRIMARY KEY,
    teacher_name VARCHAR(100) NOT NULL
);

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Applicants (
    applicant_id INT PRIMARY KEY,
    age INT CHECK (age >= 18)
);

CREATE TABLE EmployeeDefaultsDemo(
    employee_id INT PRIMARY KEY,
    city VARCHAR(50) DEFAULT 'Rawalpindi'
);

SELECT UPPER(student_name)
FROM Students;

SELECT LOWER(student_name)
FROM Students;

SELECT student_name, LENGTH(student_name)
FROM Students;

SELECT CONCAT(student_name, ' - ', department)
FROM Students;

SELECT ROUND(AVG(age), 2)
FROM Students;

SELECT ABS(-25);

SELECT CEIL(10.3);

SELECT FLOOR(10.8);

SELECT CURRENT_DATE;

SELECT NOW();

SELECT EXTRACT(YEAR FROM CURRENT_DATE);

SELECT AGE(CURRENT_DATE, DATE '2002-05-10');

SELECT
    student_name,
    age,
    CASE
        WHEN age >= 23 THEN 'Senior'
        WHEN age >= 21 THEN 'Intermediate'
        ELSE 'Junior'
    END AS student_category
FROM Students;

SELECT
    student_name,
    department,
    CASE
        WHEN department = 'Computer Science'
            THEN 'Technology'
        WHEN department = 'Data Science'
            THEN 'Analytics'
        ELSE 'Other'
    END AS department_type
FROM Students;

BEGIN;

BEGIN;

UPDATE Students
SET age = 24
WHERE student_id = 1;

COMMIT;

BEGIN;

UPDATE Students
SET age = 30
WHERE student_id = 1;

ROLLBACK;

BEGIN;

UPDATE Students
SET age = 24
WHERE student_id = 1;

SAVEPOINT first_change;

UPDATE Students
SET age = 25
WHERE student_id = 3;

ROLLBACK TO SAVEPOINT first_change;

COMMIT;

CREATE OR REPLACE FUNCTION total_students()
RETURNS INTEGER
LANGUAGE SQL
AS $$
    SELECT COUNT(*)::INTEGER
    FROM Students;
$$;

SELECT total_students();

CREATE OR REPLACE FUNCTION get_student_name(p_id INT)
RETURNS VARCHAR
LANGUAGE SQL
AS $$
    SELECT student_name
    FROM Students
    WHERE student_id = p_id;
$$;

SELECT get_student_name(1);

CREATE OR REPLACE PROCEDURE update_student_age(
    p_id INT,
    p_new_age INT
)
LANGUAGE SQL
AS $$
    UPDATE Students
    SET age = p_new_age
    WHERE student_id = p_id;
$$;

CALL update_student_age(1, 25);

CREATE TABLE student_audit (
    audit_id SERIAL PRIMARY KEY,
    student_id INT,
    action TEXT,
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE FUNCTION log_student_insert()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO student_audit (student_id, action)
    VALUES (NEW.student_id, 'INSERT');

    RETURN NEW;
END;
$$;

CREATE TRIGGER student_insert_trigger
AFTER INSERT ON Students
FOR EACH ROW
EXECUTE FUNCTION log_student_insert();

INSERT INTO Students
VALUES (6, 'Bilal', 22, 'Computer Science', 'bilal@gmail.com');

DROP TRIGGER student_insert_trigger ON Students;

pg_dump -U postgres -d StudentManagement -F c -f student_backup.backup

pg_restore -U postgres -d StudentManagement student_backup.backup

