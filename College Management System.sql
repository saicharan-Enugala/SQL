-- Create Database
CREATE DATABASE college_management;

-- Use Database
USE college_management;

-- Create Tables

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    age INT CHECK(age >= 17),
    branch VARCHAR(50),
    admission_date DATE
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50) NOT NULL,
    credits INT CHECK(credits > 0)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);

-- Insert Students (20 Records)
INSERT INTO students (name, age, branch, admission_date) VALUES
('John Doe', 20, 'CSE', '2023-06-15'),
('Alice Smith', 21, 'ECE', '2022-07-10'),
('Bob Johnson', 19, 'MECH', '2023-01-05'),
('Charlie Brown', 22, 'CSE', '2022-08-20'),
('David Wilson', 20, 'EEE', '2023-02-12'),
('Emily Davis', 21, 'IT', '2022-09-18'),
('Frank Harris', 20, 'CSE', '2023-03-14'),
('Grace Lee', 19, 'ECE', '2023-04-25'),
('Henry King', 22, 'MECH', '2022-07-01'),
('Ivy Green', 21, 'CSE', '2022-11-10'),
('Jack White', 20, 'IT', '2023-01-29'),
('Karen Young', 23, 'EEE', '2022-06-30'),
('Liam Scott', 19, 'ECE', '2023-05-20'),
('Mia Adams', 20, 'CSE', '2023-02-05'),
('Noah Baker', 21, 'MECH', '2022-08-15'),
('Olivia Perez', 22, 'IT', '2023-04-10'),
('Paul Carter', 20, 'EEE', '2023-06-01'),
('Quinn Turner', 19, 'ECE', '2023-03-03'),
('Ruby Mitchell', 21, 'CSE', '2023-02-27'),
('Sam Rogers', 22, 'MECH', '2022-09-12');

-- Insert Courses (6 Records)
INSERT INTO courses (course_name, credits) VALUES
('Database Systems', 4),
('Operating Systems', 3),
('Data Structures', 4),
('Computer Networks', 3),
('Software Engineering', 3),
('Artificial Intelligence', 4);

--  Insert Enrollments (35+ Records)
INSERT INTO enrollments (student_id, course_id, enrollment_date, grade) VALUES
(1, 1, '2023-07-01', 'A'),
(1, 2, '2023-07-01', 'B'),
(2, 1, '2022-08-01', 'A'),
(2, 3, '2022-08-01', 'B'),
(3, 2, '2023-02-01', 'A'),
(3, 4, '2023-02-01', 'C'),
(4, 1, '2022-09-05', 'B'),
(4, 5, '2022-09-05', 'A'),
(5, 3, '2023-02-20', 'B'),
(5, 6, '2023-02-20', 'A'),
(6, 1, '2022-10-10', 'C'),
(6, 4, '2022-10-10', 'B'),
(7, 2, '2023-03-15', 'A'),
(7, 3, '2023-03-15', 'A'),
(8, 4, '2023-05-01', 'B'),
(8, 5, '2023-05-01', 'C'),
(9, 1, '2022-08-10', 'A'),
(9, 6, '2022-08-10', 'A'),
(10, 3, '2022-11-20', 'B'),
(10, 4, '2022-11-20', 'A'),
(11, 2, '2023-02-05', 'C'),
(11, 5, '2023-02-05', 'B'),
(12, 6, '2022-07-15', 'A'),
(12, 1, '2022-07-15', 'A'),
(13, 2, '2023-05-25', 'B'),
(13, 4, '2023-05-25', 'B'),
(14, 1, '2023-02-15', 'A'),
(14, 3, '2023-02-15', 'A'),
(15, 5, '2022-09-20', 'B'),
(15, 6, '2022-09-20', 'A'),
(16, 1, '2023-04-15', 'A'),
(16, 2, '2023-04-15', 'B'),
(17, 3, '2023-06-10', 'A'),
(17, 4, '2023-06-10', 'B'),
(18, 1, '2023-03-10', 'B'),
(18, 6, '2023-03-10', 'A'),
(19, 2, '2023-03-05', 'A'),
(19, 4, '2023-03-05', 'B'),
(20, 5, '2022-10-10', 'A'),
(20, 3, '2022-10-10', 'B');

--  Example Queries

-- Students with their courses and grades
SELECT s.student_id, s.name, s.branch, c.course_name, e.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
ORDER BY s.name;

-- Branch-wise student count
SELECT branch, COUNT(*) AS total_students
FROM students
GROUP BY branch;

-- Courses with average grade score
SELECT c.course_name,
       AVG(CASE grade
               WHEN 'A' THEN 4
               WHEN 'B' THEN 3
               WHEN 'C' THEN 2
               WHEN 'D' THEN 1
           END) AS avg_grade
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Students with no enrollments
SELECT s.student_id, s.name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.student_id IS NULL;

-- Courses with more than 5 students enrolled
SELECT c.course_name, COUNT(e.student_id) AS student_count
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name
HAVING COUNT(e.student_id) > 5;

--  List students enrolled in "Database Systems"
SELECT s.name, s.branch, e.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Database Systems';

--  Show highest scoring student per course
SELECT c.course_name, s.name, e.grade
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN students s ON e.student_id = s.student_id
WHERE e.grade = (
    SELECT MIN(grade) FROM enrollments e2
    WHERE e2.course_id = c.course_id
);

-- Count of students per course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- List students enrolled in more than 2 courses
SELECT s.student_id, s.name, COUNT(e.course_id) AS total_courses
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.name
HAVING COUNT(e.course_id) > 2;

-- Students who scored grade 'A' in all their courses
SELECT s.student_id, s.name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.student_id
    AND e.grade <> 'A'
);

--  Show courses with no enrollments
SELECT c.course_name
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.course_id IS NULL;

--  Average age of students per branch
SELECT branch, AVG(age) AS avg_age
FROM students
GROUP BY branch;

--  Find top 3 students with the most enrollments
SELECT s.name, COUNT(e.course_id) AS total_courses
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.name
ORDER BY total_courses DESC
LIMIT 3;

-- Show each branch’s most popular course (highest enrollment)
SELECT branch, course_name, student_count FROM (
    SELECT s.branch, c.course_name, COUNT(e.student_id) AS student_count,
           RANK() OVER (PARTITION BY s.branch ORDER BY COUNT(e.student_id) DESC) AS rnk
    FROM students s
    JOIN enrollments e ON s.student_id = e.student_id
    JOIN courses c ON e.course_id = c.course_id
    GROUP BY s.branch, c.course_name
) ranked
WHERE rnk = 1;

--  Students who joined in the last 6 months
SELECT * FROM students
WHERE admission_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

