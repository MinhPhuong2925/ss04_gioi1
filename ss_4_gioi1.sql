CREATE TABLE students(student_id SERIAL PRIMARY KEY,
         name VARCHAR(50),
         major VARCHAR(50),
         gpa NUMERIC(2,1));

CREATE TABLE scholarships(scholarship_id SERIAL PRIMARY KEY,
             student_id INT REFERENCES students(student_id),
             scholarship_name VARCHAR(100),
             amount NUMERIC(10,2),
             year INT);

INSERT INTO scholarships (student_id, scholarship_name, amount, year)
SELECT student_id, 'Học bổng khuyến khích', 450, 2025
FROM students
WHERE name = 'Em';

UPDATE students
SET gpa = 4.0
WHERE student_id IN (
    SELECT student_id
    FROM scholarships
    WHERE scholarship_name = 'Học bổng xuất sắc'
);

DELETE FROM scholarships
WHERE student_id IN (
    SELECT student_id
    FROM students
    WHERE gpa < 3.0
);

SELECT s.name, s.major, sch.scholarship_name, sch.amount
FROM students s
JOIN scholarships sch ON s.student_id = sch.student_id
WHERE sch.year = 2025
ORDER BY sch.amount DESC;

SELECT s.student_id, s.name, COUNT(sch.scholarship_id) AS so_hoc_bong
FROM students s
JOIN scholarships sch ON s.student_id = sch.student_id
GROUP BY s.student_id, s.name
HAVING COUNT(sch.scholarship_id) > 1;

SELECT s.name, sch.scholarship_name, sch.amount
FROM students s
JOIN scholarships sch ON s.student_id = sch.student_id
WHERE s.name ILIKE '%C%'
  AND sch.amount > 1000;

SELECT *
FROM students
ORDER BY gpa DESC
LIMIT 2;

SELECT *
FROM students
ORDER BY gpa DESC
LIMIT 2 OFFSET 2;
