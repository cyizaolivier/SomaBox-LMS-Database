
-- 1. INNER JOIN: Retrieve enrollments with valid students and courses
SELECT e.enrollment_id, s.full_name AS student_name, c.course_name
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- 2. LEFT JOIN: Students who have never enrolled
SELECT s.student_id, s.full_name, e.enrollment_id
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- 3. RIGHT JOIN (or LEFT JOIN with NULL check): Courses with no enrollments
SELECT c.course_id, c.course_name, e.enrollment_id
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

-- 4. FULL OUTER JOIN: All students & courses including unmatched
SELECT s.full_name AS student_name, e.enrollment_id, c.course_name
FROM students s
FULL OUTER JOIN enrollments e ON s.student_id = e.student_id
FULL OUTER JOIN courses c ON e.course_id = c.course_id;

-- 5. SELF JOIN: Students in the same university
SELECT s1.full_name AS student1, s2.full_name AS student2, s1.university
FROM students s1
INNER JOIN students s2 
    ON s1.university = s2.university
    AND s1.student_id < s2.student_id;
