-- College Database Design Assignment

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    head TEXT NOT NULL
);

CREATE TABLE courses (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    credits INTEGER NOT NULL CHECK (credits BETWEEN 1 AND 6),
    department_id INTEGER NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER NOT NULL CHECK (age BETWEEN 16 AND 40),
    department TEXT NOT NULL,
    cgpa REAL NOT NULL CHECK (cgpa BETWEEN 0.0 AND 10.0)
);

CREATE TABLE enrollments (
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    semester TEXT NOT NULL,
    PRIMARY KEY (student_id, course_id, semester),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO departments (id, name, head) VALUES
(1, 'Computer Science', 'Dr. Rao'),
(2, 'Electronics', 'Dr. Sen'),
(3, 'Mechanical', 'Dr. Iyer'),
(4, 'Civil', 'Dr. Verma');

INSERT INTO courses (id, title, credits, department_id) VALUES
(101, 'Data Structures', 4, 1),
(102, 'Database Systems', 4, 1),
(201, 'Digital Circuits', 3, 2),
(202, 'Signals and Systems', 4, 2),
(301, 'Thermodynamics', 4, 3),
(401, 'Structural Analysis', 4, 4);

INSERT INTO students (id, name, age, department, cgpa) VALUES
(1, 'Aarav Sharma', 20, 'Computer Science', 8.6),
(2, 'Isha Patel', 19, 'Electronics', 7.9),
(3, 'Rohan Mehta', 21, 'Mechanical', 8.2),
(4, 'Neha Gupta', 20, 'Computer Science', 9.1),
(5, 'Vikram Nair', 22, 'Civil', 7.5),
(6, 'Sneha Reddy', 19, 'Electronics', 8.8),
(7, 'Karan Singh', 21, 'Mechanical', 6.9),
(8, 'Pooja Das', 20, 'Computer Science', 8.0),
(9, 'Aditya Kulkarni', 22, 'Civil', 8.4),
(10, 'Meera Joshi', 19, 'Electronics', 9.3);

INSERT INTO enrollments (student_id, course_id, semester) VALUES
(1, 101, 'Sem-3'),
(1, 102, 'Sem-4'),
(2, 201, 'Sem-3'),
(3, 301, 'Sem-5'),
(4, 102, 'Sem-4'),
(5, 401, 'Sem-6'),
(6, 202, 'Sem-4'),
(7, 301, 'Sem-5'),
(8, 101, 'Sem-3'),
(9, 401, 'Sem-6'),
(10, 201, 'Sem-3');

-- 1. Basic Queries
SELECT * FROM students;
SELECT name, cgpa FROM students;
SELECT * FROM students WHERE cgpa > 8.0;

-- 2. Aggregate Functions
SELECT COUNT(*) FROM students;
SELECT AVG(cgpa) FROM students;
SELECT MAX(cgpa) FROM students;
SELECT MIN(cgpa) FROM students;
SELECT SUM(cgpa) FROM students;

-- 3. GROUP BY Queries
SELECT department, COUNT(*)
FROM students
GROUP BY department;

SELECT department, AVG(cgpa)
FROM students
GROUP BY department;
