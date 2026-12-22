-- Student Course Registration Database
-- DBMS: MySQL 8.0.16+
CREATE DATABASE IF NOT EXISTS student_course_registration
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE student_course_registration;

-- Drop dependent tables first so this script can be re-run safely.
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id   VARCHAR(5)   NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    building        VARCHAR(100) NOT NULL,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_name UNIQUE (department_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE instructors (
    instructor_id VARCHAR(5)   NOT NULL,
    full_name     VARCHAR(120) NOT NULL,
    department_id VARCHAR(5)   NOT NULL,
    CONSTRAINT pk_instructors PRIMARY KEY (instructor_id),
    CONSTRAINT fk_instructors_department
        FOREIGN KEY (department_id) REFERENCES departments (department_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE students (
    student_id VARCHAR(8)   NOT NULL,
    full_name  VARCHAR(120) NOT NULL,
    email      VARCHAR(150) NOT NULL,
    CONSTRAINT pk_students PRIMARY KEY (student_id),
    CONSTRAINT uq_students_email UNIQUE (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE courses (
    course_code   VARCHAR(12)  NOT NULL,
    course_title  VARCHAR(150) NOT NULL,
    credits       TINYINT      NOT NULL,
    department_id VARCHAR(5)   NOT NULL,
    instructor_id VARCHAR(5)   NOT NULL,
    CONSTRAINT pk_courses PRIMARY KEY (course_code),
    CONSTRAINT chk_courses_credits CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_department
        FOREIGN KEY (department_id) REFERENCES departments (department_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_courses_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors (instructor_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE student_phones (
    student_id   VARCHAR(8) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    CONSTRAINT pk_student_phones PRIMARY KEY (student_id, phone_number),
    CONSTRAINT fk_student_phones_student
        FOREIGN KEY (student_id) REFERENCES students (student_id)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE enrollments (
    student_id  VARCHAR(8)  NOT NULL,
    course_code VARCHAR(12) NOT NULL,
    semester    VARCHAR(30) NOT NULL,
    grade       DECIMAL(5,2) NOT NULL,
    CONSTRAINT pk_enrollments PRIMARY KEY (student_id, course_code, semester),
    CONSTRAINT chk_enrollments_grade CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES students (student_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_code) REFERENCES courses (course_code)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- The composite primary key prevents duplicate registration of the same
-- student in the same course during the same semester.
