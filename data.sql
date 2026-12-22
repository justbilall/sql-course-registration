-- Sample data for the Student Course Registration Database
USE student_course_registration;

INSERT INTO departments (department_id, department_name, building) VALUES
    ('D01', 'Kompüter elmləri', 'A korpusu'),
    ('D02', 'Riyaziyyat', 'C korpusu'),
    ('D03', 'İqtisadiyyat', 'B korpusu'),
    ('D04', 'Mühəndislik', 'D korpusu');

INSERT INTO instructors (instructor_id, full_name, department_id) VALUES
    ('I01', 'R. Həsənov', 'D01'),
    ('I02', 'N. İsmayılov', 'D01'),
    ('I03', 'L. Əliyeva', 'D02'),
    ('I04', 'F. Quliyev', 'D03'),
    ('I05', 'S. Məmmədli', 'D04'),
    ('I06', 'A. Rzayeva', 'D02');

INSERT INTO students (student_id, full_name, email) VALUES
    ('S101', 'Aysel Məmmədova', 'aysel@uni.edu'),
    ('S102', 'Tural Kərimov', 'tural@uni.edu'),
    ('S103', 'Leyla Hüseynova', 'leyla@uni.edu'),
    ('S104', 'Murad Əliyev', 'murad@uni.edu'),
    ('S105', 'Nigar Rzayeva', 'nigar@uni.edu'),
    ('S106', 'Kamran Abbasov', 'kamran@uni.edu'),
    ('S107', 'Günel Məmmədli', 'gunel@uni.edu'),
    ('S108', 'Elvin Həsənli', 'elvin@uni.edu'),
    ('S109', 'Zəhra Quliyeva', 'zehra@uni.edu'),
    ('S110', 'Orxan Cəfərov', 'orxan@uni.edu'),
    ('S111', 'Fidan İsmayılova', 'fidan@uni.edu'),
    ('S112', 'Rauf Əlizadə', 'rauf@uni.edu'),
    ('S113', 'Ayan Hacıyeva', 'ayan@uni.edu'),
    ('S114', 'Emin Vəliyev', 'emin@uni.edu'),
    ('S115', 'Samirə Qasımova', 'samira@uni.edu');

INSERT INTO student_phones (student_id, phone_number) VALUES
    ('S101', '050-111-2233'),
    ('S101', '055-444-5566'),
    ('S102', '070-222-3344'),
    ('S103', '051-333-4455'),
    ('S103', '077-666-7788'),
    ('S104', '050-333-1100'),
    ('S105', '055-222-9900'),
    ('S106', '070-777-1212'),
    ('S107', '050-888-3434'),
    ('S108', '051-555-7878'),
    ('S109', '055-123-4567'),
    ('S110', '070-555-8080'),
    ('S111', '050-456-7890'),
    ('S112', '077-123-9876'),
    ('S113', '051-777-6655'),
    ('S114', '055-888-1212'),
    ('S115', '070-111-2323');

INSERT INTO courses (course_code, course_title, credits, department_id, instructor_id) VALUES
    ('CS101', 'Proqramlaşdırmaya giriş', 4, 'D01', 'I01'),
    ('CS205', 'Verilənlər bazası', 3, 'D01', 'I02'),
    ('CS220', 'Alqoritmlər və verilənlər strukturları', 5, 'D01', 'I02'),
    ('MATH201', 'Xətti cəbr', 3, 'D02', 'I03'),
    ('MATH210', 'Statistika', 4, 'D02', 'I06'),
    ('ECON110', 'Mikroiqtisadiyyat', 3, 'D03', 'I04'),
    ('ECON205', 'Makroiqtisadiyyat', 4, 'D03', 'I04'),
    ('ENG150', 'Mühəndislik qrafikası', 5, 'D04', 'I05'),
    ('ENG220', 'Texniki mexanika', 3, 'D04', 'I05'),
    ('STAT210', 'Ehtimal nəzəriyyəsi', 4, 'D02', 'I06');

INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
    ('S101', 'CS101', 'Payız 2026', 91),
    ('S101', 'MATH201', 'Payız 2026', 78),
    ('S101', 'CS205', 'Payız 2026', 85),
    ('S101', 'STAT210', 'Payız 2026', 88),
    ('S102', 'CS101', 'Payız 2026', 65),
    ('S102', 'CS205', 'Payız 2026', 88),
    ('S102', 'ECON110', 'Payız 2026', 82),
    ('S102', 'MATH210', 'Payız 2026', 90),
    ('S103', 'MATH201', 'Payız 2026', 95),
    ('S103', 'ECON110', 'Payız 2026', 82),
    ('S103', 'STAT210', 'Payız 2026', 92),
    ('S104', 'CS101', 'Payız 2026', 87),
    ('S104', 'ENG150', 'Payız 2026', 90),
    ('S105', 'CS205', 'Payız 2026', 79),
    ('S105', 'MATH210', 'Payız 2026', 84),
    ('S105', 'ENG150', 'Payız 2026', 88),
    ('S106', 'ECON205', 'Payız 2026', 93),
    ('S107', 'CS220', 'Payız 2026', 89),
    ('S107', 'STAT210', 'Payız 2026', 94),
    ('S107', 'MATH201', 'Payız 2026', 81),
    ('S108', 'ECON110', 'Payız 2026', 77),
    ('S108', 'ENG150', 'Payız 2026', 83),
    ('S109', 'CS101', 'Payız 2026', 96),
    ('S109', 'CS220', 'Payız 2026', 91),
    ('S110', 'MATH210', 'Payız 2026', 86),
    ('S110', 'ECON205', 'Payız 2026', 80),
    ('S111', 'ENG150', 'Payız 2026', 92),
    ('S111', 'CS205', 'Payız 2026', 74),
    ('S112', 'CS220', 'Payız 2026', 88),
    ('S113', 'ECON110', 'Payız 2026', 90),
    ('S113', 'STAT210', 'Payız 2026', 87),
    ('S101', 'CS220', 'Yaz 2027', 90),
    ('S101', 'MATH210', 'Yaz 2027', 85),
    ('S102', 'CS101', 'Yaz 2027', 75),
    ('S102', 'ENG150', 'Yaz 2027', 80),
    ('S103', 'CS205', 'Yaz 2027', 93),
    ('S103', 'ECON205', 'Yaz 2027', 88),
    ('S104', 'MATH201', 'Yaz 2027', 86),
    ('S104', 'STAT210', 'Yaz 2027', 91),
    ('S105', 'ECON110', 'Yaz 2027', 78),
    ('S106', 'ENG150', 'Yaz 2027', 89),
    ('S107', 'CS101', 'Yaz 2027', 84),
    ('S108', 'MATH210', 'Yaz 2027', 87),
    ('S109', 'ECON205', 'Yaz 2027', 90),
    ('S110', 'CS205', 'Yaz 2027', 82),
    ('S111', 'STAT210', 'Yaz 2027', 94),
    ('S112', 'ECON110', 'Yaz 2027', 81),
    ('S113', 'CS220', 'Yaz 2027', 89),
    ('S114', 'ENG150', 'Yaz 2027', 77);

-- Dataset checks: 4 departments, 6 instructors, 15 students, 10 courses, 49 enrollments.
-- ENG220 intentionally has no enrolments; S115 intentionally has no course registrations.
-- S101 and S102 each take more than three courses in Payız 2026.
