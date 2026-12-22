-- Queries for the Student Course Registration Database
USE student_course_registration;

-- Q1: Bütün tələbələri ada görə sıralayın (A-Z).
SELECT student_id, full_name, email
FROM students
ORDER BY full_name ASC;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstərin.
SELECT course_code, course_title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;

-- Q3: Adı A hərfi ilə başlayan tələbələri tapın (LIKE istifadə edin).
SELECT student_id, full_name
FROM students
WHERE full_name LIKE 'A%'
ORDER BY full_name;

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin (JOIN).
SELECT s.student_id,
       s.full_name AS student_name,
       c.course_title,
       e.semester,
       e.grade
FROM enrollments AS e
JOIN students AS s ON s.student_id = e.student_id
JOIN courses AS c ON c.course_code = e.course_code
ORDER BY e.semester, s.full_name, c.course_code;

-- Q5: Hər kursu müəllimin adı və kursun aid olduğu fakültənin adı ilə birlikdə göstərin.
SELECT c.course_code,
       c.course_title,
       i.full_name AS instructor_name,
       d.department_name
FROM courses AS c
JOIN instructors AS i ON i.instructor_id = c.instructor_id
JOIN departments AS d ON d.department_id = c.department_id
ORDER BY c.course_code;

-- Q6: Hər kursdakı tələbələrin sayını göstərin, 0 tələbəsi olan kurslar da daxil olmaqla.
SELECT c.course_code,
       c.course_title,
       COUNT(DISTINCT e.student_id) AS student_count
FROM courses AS c
LEFT JOIN enrollments AS e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
ORDER BY c.course_code;

-- Q7: Hər kursun orta qiymətini göstərin, ən azı 3 fərqli tələbəsi olan kurslar üçün.
SELECT c.course_code,
       c.course_title,
       ROUND(AVG(e.grade), 2) AS average_grade,
       COUNT(DISTINCT e.student_id) AS student_count
FROM courses AS c
JOIN enrollments AS e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
HAVING COUNT(DISTINCT e.student_id) >= 3
ORDER BY average_grade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tapın.
SELECT s.student_id,
       s.full_name,
       COUNT(*) AS course_count
FROM students AS s
JOIN enrollments AS e ON e.student_id = s.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC, s.full_name;

-- Q9: Orta qiyməti bütün qeydiyyatların orta qiymətindən yüksək olan tələbələri tapın (alt sorğu).
SELECT s.student_id,
       s.full_name,
       ROUND(AVG(e.grade), 2) AS student_average
FROM students AS s
JOIN enrollments AS e ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY student_average DESC;

-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstərin.
-- LEFT JOIN sayəsində həmin semestrdə kurs götürməyən tələbələr də 0 kreditlə görünür.
SELECT s.student_id,
       s.full_name,
       COALESCE(SUM(c.credits), 0) AS total_credits
FROM students AS s
LEFT JOIN enrollments AS e
       ON e.student_id = s.student_id
      AND e.semester = 'Payız 2026'
LEFT JOIN courses AS c ON c.course_code = e.course_code
GROUP BY s.student_id, s.full_name
ORDER BY total_credits DESC, s.full_name;

-- Q11: UPDATE - S101 tələbəsinin CS101 kursu üzrə Payız 2026 qiymətini düzəldin.
UPDATE enrollments
SET grade = 93.00
WHERE student_id = 'S101'
  AND course_code = 'CS101'
  AND semester = 'Payız 2026';

-- Q12: DELETE - S108 tələbəsi MATH210 kursundan Yaz 2027 semestrində çıxır.
DELETE FROM enrollments
WHERE student_id = 'S108'
  AND course_code = 'MATH210'
  AND semester = 'Yaz 2027';
