-- =====================================================================
-- data.sql  |  Nümunə məlumatlar  |  schema.sql-dən SONRA işə salın
-- =====================================================================

-- Fakültələr (4)
INSERT INTO departments (dept_id, dept_name, dept_building) VALUES
(1, 'Kompüter elmləri', 'A korpusu'),
(2, 'Riyaziyyat',       'C korpusu'),
(3, 'İqtisadiyyat',     'B korpusu'),
(4, 'Fizika',           'D korpusu');

-- Müəllimlər (6)
INSERT INTO instructors (instructor_id, full_name, dept_id) VALUES
(1, 'R. Həsənov',    1),
(2, 'N. İsmayılov',  1),
(3, 'L. Əliyeva',    2),
(4, 'F. Quliyev',    3),
(5, 'S. Məmmədova',  4),
(6, 'T. Abdullayev', 3);

-- Kurslar (10) — PHYS210 qəsdən heç bir tələbə tərəfindən götürülməyib
INSERT INTO courses (course_code, course_title, credits, instructor_id) VALUES
('CS101',   'Proqramlaşdırmaya giriş', 4, 1),
('CS205',   'Verilənlər bazası',       4, 2),
('CS310',   'Alqoritmlər',             3, 2),
('MATH101', 'Riyazi analiz',           4, 3),
('MATH150', 'Ehtimal və statistika',   3, 3),
('MATH201', 'Xətti cəbr',              3, 3),
('ECON110', 'Mikroiqtisadiyyat',       3, 4),
('ECON220', 'Makroiqtisadiyyat',       3, 6),
('PHYS101', 'Ümumi fizika',            4, 5),
('PHYS210', 'Optika',                  3, 5);

-- Tələbələr (15)
INSERT INTO students (student_id, full_name, email) VALUES
('S101', 'Aysel Məmmədova',  'aysel@uni.edu'),
('S102', 'Tural Kərimov',    'tural@uni.edu'),
('S103', 'Leyla Hüseynova',  'leyla@uni.edu'),
('S104', 'Elvin Əliyev',     'elvin@uni.edu'),
('S105', 'Nigar Quliyeva',   'nigar@uni.edu'),
('S106', 'Rauf Həsənov',     'rauf@uni.edu'),
('S107', 'Aytən Babayeva',   'ayten@uni.edu'),
('S108', 'Kamran Əhmədov',   'kamran@uni.edu'),
('S109', 'Səbinə Rəhimova',  'sebine@uni.edu'),
('S110', 'Orxan Nəbiyev',    'orxan@uni.edu'),
('S111', 'Günel Səfərova',   'gunel@uni.edu'),
('S112', 'Murad Cəfərov',    'murad@uni.edu'),
('S113', 'Ülviyyə Rüstəmova','ulviyye@uni.edu'),
('S114', 'Elçin Vəliyev',    'elcin@uni.edu'),
('S115', 'Fidan Mirzəyeva',  'fidan@uni.edu');

-- Telefonlar (bəzi tələbələrin birdən çox nömrəsi var)
INSERT INTO student_phones (student_id, phone_number) VALUES
('S101', '050-111-2233'), ('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'), ('S103', '077-666-7788'),
('S104', '050-123-4567'),
('S105', '055-234-5678'), ('S105', '070-345-6789'),
('S106', '077-456-7890'),
('S107', '051-567-8901'),
('S108', '050-678-9012'), ('S108', '055-789-0123'),
('S109', '070-890-1234'),
('S110', '077-901-2345'),
('S111', '051-012-3456'),
('S112', '050-234-1111'),
('S113', '055-345-2222'), ('S113', '070-456-3333'),
('S114', '077-567-4444'),
('S115', '051-678-5555');

-- Qeydiyyatlar (50): 3 semestr — Payız 2025, Yaz 2026, Payız 2026
-- Payız 2026: S101, S103, S104, S108 hər biri 3-dən çox kurs götürür.
-- S104 CS101-i Payız 2025-də kəsilib, Payız 2026-da təkrar götürüb.
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
-- Payız 2026
('S101', 'CS101',   'Payız 2026', 91),
('S101', 'MATH201', 'Payız 2026', 78),
('S101', 'CS205',   'Payız 2026', 85),
('S101', 'MATH101', 'Payız 2026', 72),
('S102', 'CS101',   'Payız 2026', 65),
('S102', 'CS205',   'Payız 2026', 88),
('S102', 'MATH150', 'Payız 2026', 70),
('S103', 'MATH201', 'Payız 2026', 95),
('S103', 'ECON220', 'Payız 2026', 87),
('S103', 'MATH101', 'Payız 2026', 93),
('S103', 'CS101',   'Payız 2026', 80),
('S104', 'CS101',   'Payız 2026', 58),
('S104', 'MATH101', 'Payız 2026', 61),
('S104', 'PHYS101', 'Payız 2026', 66),
('S104', 'ECON110', 'Payız 2026', 74),
('S104', 'CS205',   'Payız 2026', 69),
('S105', 'CS205',   'Payız 2026', 92),
('S105', 'CS310',   'Payız 2026', 89),
('S105', 'MATH201', 'Payız 2026', 84),
('S106', 'PHYS101', 'Payız 2026', 77),
('S106', 'MATH101', 'Payız 2026', 81),
('S107', 'ECON110', 'Payız 2026', 90),
('S107', 'ECON220', 'Payız 2026', 86),
('S107', 'MATH150', 'Payız 2026', 79),
('S108', 'CS101',   'Payız 2026', 73),
('S108', 'CS310',   'Payız 2026', 68),
('S108', 'MATH201', 'Payız 2026', 64),
('S108', 'PHYS101', 'Payız 2026', 70),
('S109', 'ECON220', 'Payız 2026', 95),
('S109', 'ECON110', 'Payız 2026', 91),
('S110', 'CS205',   'Payız 2026', 55),
('S110', 'CS101',   'Payız 2026', 60),
-- Yaz 2026
('S101', 'MATH150', 'Yaz 2026', 83),
('S102', 'MATH101', 'Yaz 2026', 67),
('S103', 'ECON110', 'Yaz 2026', 82),
('S105', 'CS101',   'Yaz 2026', 90),
('S106', 'CS101',   'Yaz 2026', 71),
('S111', 'ECON110', 'Yaz 2026', 76),
('S112', 'PHYS101', 'Yaz 2026', 81),
('S113', 'ECON220', 'Yaz 2026', 89),
('S114', 'CS101',   'Yaz 2026', 62),
('S115', 'MATH150', 'Yaz 2026', 94),
-- Payız 2025
('S104', 'CS101',   'Payız 2025', 40),
('S110', 'CS101',   'Payız 2025', 52),
('S111', 'MATH101', 'Payız 2025', 70),
('S112', 'CS101',   'Payız 2025', 85),
('S113', 'MATH150', 'Payız 2025', 78),
('S114', 'ECON110', 'Payız 2025', 68),
('S115', 'PHYS101', 'Payız 2025', 90),
('S109', 'ECON110', 'Payız 2025', 84);
