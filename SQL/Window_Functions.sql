

-- 1. Ranking Functions: Top students by enrollment count
SELECT s.full_name, COUNT(e.enrollment_id) AS total_enrollments,
       RANK() OVER (ORDER BY COUNT(e.enrollment_id) DESC) AS rank,
       DENSE_RANK() OVER (ORDER BY COUNT(e.enrollment_id) DESC) AS dense_rank,
       ROW_NUMBER() OVER (ORDER BY COUNT(e.enrollment_id) DESC) AS row_number
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id;

-- 2. Aggregate Window Functions: Running totals & averages
SELECT
    DATE_TRUNC('month', enrollment_date) AS month,
    COUNT(*) AS monthly_enrollments,
    SUM(COUNT(*)) OVER (
        ORDER BY DATE_TRUNC('month', enrollment_date)
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total,
    AVG(COUNT(*)) OVER (
        ORDER BY DATE_TRUNC('month', enrollment_date)
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS avg_enrollments
FROM enrollments
GROUP BY month
ORDER BY month;

-- 3. Navigation Functions: LAG/LEAD for month-over-month growth
SELECT
    DATE_TRUNC('month', enrollment_date) AS month,
    COUNT(*) AS monthly_enrollments,
    LAG(COUNT(*)) OVER (ORDER BY DATE_TRUNC('month', enrollment_date)) AS prev_month,
    COUNT(*) - LAG(COUNT(*)) OVER (ORDER BY DATE_TRUNC('month', enrollment_date)) AS month_growth
FROM enrollments
GROUP BY month
ORDER BY month;

-- 4. Distribution Functions: NTILE for quartile segmentation
SELECT
    s.full_name,
    COUNT(e.enrollment_id) AS total_enrollments,
    NTILE(4) OVER (ORDER BY COUNT(e.enrollment_id) DESC) AS quartile
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id
ORDER BY quartile;
