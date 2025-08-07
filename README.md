Task 3: SQL Queries Practice
About This
This is my Task 3 for the internship. I made a Students table and wrote SQL queries to get data in different ways. It uses SELECT, WHERE, and other stuff from the task sheet. I tested it in DB Browser for SQLite, but it should work in MySQL too.
How to Use

Open DB Browser for SQLite or MySQL Workbench.
Make a new database (like students.db or CREATE DATABASE students;).
Copy task3.sql and run it. It sets up the table, adds data, and runs queries.
Look at the results for each query.

Table Info

Students:
student_id: Number, unique ID.
name: Student’s name.
age: 15 to 25.
grade: 0 to 100.
department: Like Physics, Biology.
admission_date: Join date.



My Queries

13 Queries:
Gets all data.
Shows name, age, join date.
Physics students with grades 85+.
Names starting with ‘A’.
Grades 80 to 90.
Top 5 by grade.
Biology or Math students.
Sort by age (oldest first).
Unique departments.
Physics or Biology, ‘a’ in name, under 20.
Chemistry or Biology, ‘k’ in name, 20 or less.
Joined after 2023, high grades.
Age 17 students (extra one I tried).



Interview Questions

SELECT * gets all columns (Query 1).
Filter with WHERE (Queries 3, 5, 10, 11).
LIKE ‘A%’ finds patterns (Query 4).
BETWEEN for ranges (Query 5).
LIMIT cuts rows (Query 6).
IN for lists (Query 7).
DESC sorts downward (Query 8).
DISTINCT removes repeats (Query 9).
Default sort is ASC (Query 12).

Notes

I fixed Query 3 (grade > 90 gave nothing, so used 85).
Changed Computer Science to Physics in Query 10.
Learned LIKE and BETWEEN from tutorials.
Used free SQLite, no paid tools.
Done before 10 PM on August 7, 2025.

Files

task3.sql: Code with table, data, queries.
README.md: This file.

Hope it’s good!
