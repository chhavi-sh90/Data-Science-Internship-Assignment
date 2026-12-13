-- =========================================
-- DAY 3: SQL PRACTICE
-- Topics: SELECT, WHERE, ORDER BY
-- =========================================

-- 1. Display all records
SELECT *
FROM students;

-- 2. Display specific columns
SELECT name, marks
FROM students;

-- 3. Find students scoring more than 80
SELECT *
FROM students
WHERE marks > 80;

-- 4. Display students from Delhi
SELECT *
FROM students
WHERE city = 'Delhi';

-- 5. Sort students by marks (highest first)
SELECT *
FROM students
ORDER BY marks DESC;

-- 6. Find students scoring between 70 and 90
SELECT *
FROM students
WHERE marks BETWEEN 70 AND 90;

---GROUP BY and Aggregate Functions
-- 7. Count total students in each city
SELECT city, COUNT(*) AS total_students
FROM students
GROUP BY city;

-- 8. Calculate average marks
SELECT AVG(marks) AS average_marks
FROM students;

-- 9. Find maximum marks
SELECT MAX(marks) AS highest_marks
FROM students;

-- 10. Find cities having more than one student
SELECT city, COUNT(*) AS total_students
FROM students
GROUP BY city
HAVING COUNT(*) > 1;

--inner join
SELECT s.name, m.subject, m.marks
FROM students s
INNER JOIN marks m
ON s.student_id = m.student_id;

--left join
SELECT s.name, m.subject, m.marks
FROM students s
LEFT JOIN marks m
ON s.student_id = m.student_id;

--right join
SELECT s.name, m.subject, m.marks
FROM students s
RIGHT JOIN marks m
ON s.student_id = m.student_id;


-- full outer join
SELECT s.name, m.subject, m.marks
FROM students s
FULL OUTER JOIN marks m
ON s.student_id = m.student_id;

--subquires
SELECT name, marks
FROM students
WHERE marks > (
    SELECT AVG(marks)
    FROM students
);

-- Primary Key and Foreign Key
-- Creating a students table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- Creating a marks table
CREATE TABLE marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject VARCHAR(50),
    marks INT,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);
