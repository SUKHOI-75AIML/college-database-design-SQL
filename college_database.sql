
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);


CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL,
    department_id INTEGER,
    credits INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);


CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER,
    department TEXT,
    cgpa REAL
);



INSERT INTO departments VALUES
(1, 'Computer Science'),
(2, 'AIML'),
(3, 'Electronics'),
(4, 'Mechanical');


INSERT INTO courses VALUES
(101, 'Python Programming', 2, 4),
(102, 'Database Management', 1, 3),
(103, 'Machine Learning', 2, 4),
(104, 'Digital Electronics', 3, 3),
(105, 'Engineering Mechanics', 4, 3);

INSERT INTO students VALUES
(1, 'Aishwarya', 19, 'AIML', 9.1),
(2, 'Rahul', 20, 'Computer Science', 8.5),
(3, 'Sneha', 19, 'AIML', 8.8),
(4, 'Arjun', 21, 'Electronics', 7.9),
(5, 'Priya', 20, 'Computer Science', 9.2),
(6, 'Kiran', 19, 'Mechanical', 7.6),
(7, 'Ananya', 20, 'AIML', 9.4),
(8, 'Rohit', 21, 'Electronics', 8.3),
(9, 'Megha', 19, 'Computer Science', 8.7),
(10, 'Vikram', 20, 'Mechanical', 8.1);

SELECT * FROM students;

SELECT name, cgpa FROM students;

SELECT * FROM students
WHERE cgpa > 8.0;

SELECT COUNT(*) AS total_students
FROM students;

SELECT AVG(cgpa) AS average_cgpa
FROM students;

SELECT MAX(cgpa) AS highest_cgpa
FROM students;

SELECT MIN(cgpa) AS lowest_cgpa
FROM students;

SELECT SUM(cgpa) AS total_cgpa
FROM students;

SELECT department, COUNT(*) AS student_count
FROM students
GROUP BY department;

SELECT department, AVG(cgpa) AS average_cgpa
FROM students
GROUP BY department;
