--  schema.sql.Tələbələrin kurslara qeydiyyatı-MySQL 8
-- Fayl boş verilənlər bazasında xətasız və yeniden işləyir.
-- İstifadə: əvvəlcə bazanı seçin (sizin_baza;), sonra bu faylı işə salın.

-- Köhnə cədvəllər asılılığın tərsinə (uşaq -> valideyn) silinir
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

-- 1) Fakültələr
CREATE TABLE departments (
    dept_id       INT AUTO_INCREMENT PRIMARY KEY,
    dept_name     VARCHAR(100) NOT NULL UNIQUE,
    dept_building VARCHAR(50)  NOT NULL
);

-- 2) Müəllimlər (hər müəllim bir fakültəyə aiddir)
CREATE TABLE instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    dept_id       INT NOT NULL,
    CONSTRAINT fk_instructors_dept
        FOREIGN KEY (dept_id) REFERENCES departments (dept_id)
);

-- 3) Kurslar (hər kursu bir müəllim tədris edir)
CREATE TABLE courses (
    course_code   VARCHAR(10)  PRIMARY KEY,
    course_title  VARCHAR(150) NOT NULL,
    credits       INT          NOT NULL,
    instructor_id INT          NOT NULL,
    CONSTRAINT chk_courses_credits CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors (instructor_id)
);

-- 4) Tələbələr
CREATE TABLE students (
    student_id VARCHAR(10)  PRIMARY KEY,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE
);

-- 5) Tələbə telefonları (bir tələbənin bir neçə nömrəsi ola bilər)
CREATE TABLE student_phones (
    phone_id     INT AUTO_INCREMENT PRIMARY KEY,
    student_id   VARCHAR(10) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    CONSTRAINT uq_student_phone UNIQUE (student_id, phone_number),
    CONSTRAINT fk_phones_student
        FOREIGN KEY (student_id) REFERENCES students (student_id)
        ON DELETE CASCADE
);

-- 6) Qeydiyyatlar (tələbə - kurs - semestr)
-- Mürəkkəb birincil açar eyni tələbənin eyni semestrdə eyni kursa
-- iki dəfə yazılmasının qarşısını alır; kursu başqa semestrdə təkrar
-- götürmək mümkündür.
CREATE TABLE enrollments (
    student_id  VARCHAR(10) NOT NULL,
    course_code VARCHAR(10) NOT NULL,
    semester    VARCHAR(20) NOT NULL,
    grade       INT,
    PRIMARY KEY (student_id, course_code, semester),
    CONSTRAINT chk_enrollments_grade CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (student_id) REFERENCES students (student_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_enroll_course
        FOREIGN KEY (course_code) REFERENCES courses (course_code)
);
