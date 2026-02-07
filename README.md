SomaBox LMS SQL Assignment
1. Project Overview

SomaBox is a Learning Management System (LMS) designed for university students in Rwanda who cannot afford full university tuition. SomaBox offers short courses with certification opportunities. This project demonstrates the practical use of SQL JOINs and Window Functions to analyze and report on student enrollments, course participation, and performance trends.

2. Business Context

Company Type: Educational platform / LMS

Industry: Education / Online learning

Department: Data Analytics / Database Management

Data Challenge:
The platform requires insights into student enrollments, course popularity, and engagement trends to make informed decisions about course offerings and certification allocation.

Expected Outcome:

Identify top courses and most active students.

Detect courses with low or no enrollments.

Segment students for targeted engagement strategies.

3. Database Schema

The database consists of five main tables reflecting the SomaBox LMS operations:

students – Stores student information

instructors – Stores instructor information

courses – Stores course details and associated instructors

enrollments – Tracks which students are enrolled in which courses

certificates – Records certificates issued to students

ER Diagram:![alt text](Screenshots/ER-DIAGRAM.png)


4. SQL Files and Queries

1. Somabox_Database.sql

Creates the database and tables.

Inserts sample data for students, instructors, courses, enrollments, and certificates.

2. JOIN_Queries.sql

Demonstrates INNER JOIN, LEFT JOIN, RIGHT/FULL JOIN, and SELF JOIN operations.

Answers business questions such as:

Which students are enrolled in which courses?

Which students have never enrolled?

Which courses have no enrollments?

How are students related within the same university?

3. Window_Functions.sql

Demonstrates Ranking, Aggregate, Navigation, and Distribution Window Functions.

Examples include:

Ranking students by total enrollments

Calculating running totals and averages for monthly enrollments

Month-over-month growth in enrollments

Quartile segmentation of students by activity

5. Screenshots

All query results have been captured and saved in the Screenshots/ folder. Screenshots include:

Database creation and table verification

INSERT statements results

JOIN query results

Window function results

ER Diagram



6. Results Analysis

Descriptive:

The student Alice Uwase is the most active, enrolled in multiple courses.

Some courses currently have no enrollments, indicating low initial engagement.

Monthly enrollments show a gradual increase over time.

Diagnostic:

Students with multiple enrollments tend to register early, possibly influenced by course popularity and instructor reputation.

Courses with zero enrollments are likely newer or less promoted.

Enrollment trends correlate with the start dates of courses.

Prescriptive:

Promote courses with no or low enrollments to increase engagement.

Identify highly active students for potential mentoring roles or certifications.

Track monthly enrollment trends to adjust course scheduling and instructor allocation.

7. References
•	PostgreSQL Documentation: https://www.postgresql.org/docs/
•	W3Schools. (2025). SQL JOIN Tutorial. Retrieved from
https://www.w3schools.com/sql/sql_join.asp
•	Silberschatz, A., Korth, H. F., & Sudarshan, S. (2019). Database System Concepts (7th ed.). McGraw-Hill Education.
•	Academic references for LMS database design


8. Integrity Statement

All sources were properly cited. Implementations and analysis represent original work. No AI-generated content was copied without attribution or adaptation."# SomaBox-LMS-Database" 
9. all screenshots showing all steps are in a screenshots folder and a pdf documentation.
