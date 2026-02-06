

-- Create database
CREATE DATABASE somabox;
\c somabox;

-- Students Table
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    university VARCHAR(100),
    registration_date DATE NOT NULL
);

-- Instructors Table
CREATE TABLE instructors (
    instructor_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    specialization VARCHAR(100)
);

-- Courses Table
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    instructor_id INT REFERENCES instructors(instructor_id),
    start_date DATE,
    end_date DATE
);

-- Enrollments Table
CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    enrollment_date DATE NOT NULL
);

-- Certificates Table
CREATE TABLE certificates (
    certificate_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    issue_date DATE NOT NULL
);

-- Sample Data

-- Students
INSERT INTO students (full_name, email, university, registration_date) VALUES
('Alice Uwase', 'alice@example.com', 'University of Rwanda', '2026-01-05'),
('John Mugabo', 'john@example.com', 'Adventist University', '2026-01-07'),
('Clara Niyonsaba', 'clara@example.com', 'University of Kigali', '2026-01-10'),
('Eric Habimana', 'eric@example.com', 'INSEAD Rwanda', '2026-01-12'),
('Fiona Uwera', 'fiona@example.com', 'African Leadership University', '2026-01-15');

-- Instructors
INSERT INTO instructors (full_name, email, specialization) VALUES
('Dr. Emmanuel Kayitare', 'emmanuel@example.com', 'Data Science'),
('Prof. Jane Mukasonga', 'jane@example.com', 'Web Development'),
('Mr. Patrick Uwizeyimana', 'patrick@example.com', 'UI/UX Design');

-- Courses
INSERT INTO courses (course_name, instructor_id, start_date, end_date) VALUES
('Intro to Python', 1, '2026-02-01', '2026-03-01'),
('Web Development Basics', 2, '2026-02-05', '2026-03-05'),
('UI/UX Design Principles', 3, '2026-02-10', '2026-03-10'),
('Data Analytics', 1, '2026-03-01', '2026-04-01');

-- Enrollments
INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2026-02-01'),
(1, 2, '2026-02-05'),
(2, 1, '2026-02-02'),
(3, 3, '2026-02-11'),
(4, 2, '2026-02-06'),
(5, 4, '2026-03-01');

-- Certificates
INSERT INTO certificates (student_id, course_id, issue_date) VALUES
(1, 1, '2026-03-02'),
(2, 1, '2026-03-03'),
(3, 3, '2026-03-12');
