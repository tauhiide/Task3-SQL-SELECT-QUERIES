
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT CHECK (age >= 15 AND age <= 25),
    grade FLOAT CHECK (grade >= 0 AND grade <= 100),
    department VARCHAR(50),
    admission_date DATE
);

INSERT INTO Students (student_id, name, age, grade, department, admission_date) VALUES
(1, 'Anubhav Sharma', 17, 85.5, 'Physics', '2024-10-08'),
(2, 'Pranya Shweta', 18, 92.0, 'Biology', '2024-09-10'),
(3, 'Vishal Sitaraman', 21, 78.5, 'Physics', '2023-09-15'),
(4, 'Sanjil Jadhav', 17, 88.0, 'Mathematics', '2024-10-06'),
(5, 'Ronit Roy', 20, 65.0, 'Biology', '2023-08-20'),
(6, 'Anaita Shetty', 18, 92.0, 'Physics', '2024-09-01'),
(7, 'Kinjal Jayas', 20, 70.5, 'Chemistry', '2023-09-11'),
(8, 'Karun Nayar', 17, 95.0, 'Biology', '2024-10-15'),
(9, 'Aditya Joshi', 23, 82.5, 'Mathematics', '2023-09-11'),
(10, 'Twinkle Kundan', 20, 88.0, 'Physics', '2024-09-04');

# Query 1: Get all data from Students table
SELECT * FROM Students;

# Query 2: Show name, age, and admission date
SELECT name, age, admission_date 
FROM Students;

# Query 3: Find Physics students with grades over 85
# I tried grade > 90 but got no results, so used 85
SELECT name,grade,department 
FROM Students 
WHERE department = 'Physics' AND grade >= 85;

# Query 4: I used LIKE to find names starting with 'A'
SELECT student_id, name, age 
FROM Students 
WHERE name LIKE 'A%';

# Query 5: Get students with grades from 80 to 90
SELECT name, grade 
FROM Students 
WHERE grade BETWEEN 80 AND 90;

# Query 6: Show top 5 students by grade
SELECT name, grade 
FROM Students 
ORDER BY grade DESC 
LIMIT 5;

# Query 7: Find Biology or Math students
SELECT name,department 
FROM Students 
WHERE department IN ('Biology', 'Mathematics');

# Query 8: Sort by age, oldest first
SELECT name, age 
FROM Students 
ORDER BY age DESC;

# Query 9: Get unique departments
SELECT DISTINCT department 
FROM Students;

# Query 10: Find Physics or Biology students with 'a' in name, under 20
SELECT name, age, department 
FROM Students 
WHERE (department = 'Physics' OR department = 'Biology') 
  AND name LIKE '%a%' 
  AND age < 20;

# Query 11: Find Chemistry or Biology students with 'k' in name, 20 or younger
SELECT name, age, department 
FROM Students 
WHERE (department = 'Chemistry' OR department = 'Biology') 
  AND name LIKE '%k%' 
  AND age <= 20;

# Query 12: Show students joined after 2023 with high grades
SELECT student_id, name, admission_date, grade 
FROM Students 
WHERE admission_date > '2023-01-01' 
  AND grade >= 85 
ORDER BY name ASC 
LIMIT 3;

# Query 13: Extra query to check age 17 students
SELECT name, age 
FROM Students 
WHERE age = 17;