CREATE SCHEMA elearning;

CREATE TABLE elearning.Students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE elearning.Instructors (
    instructor_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE elearning.Courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    instructor_id INT REFERENCES elearning.Instructors(instructor_id)
);

CREATE TABLE elearning.Enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES elearning.Students(student_id),
    course_id INT REFERENCES elearning.Courses(course_id),
    enroll_date DATE NOT NULL
);

CREATE TABLE elearning.Assignments (
    assignment_id SERIAL PRIMARY KEY,
    course_id INT REFERENCES elearning.Courses(course_id),
    title VARCHAR(100) NOT NULL,
    due_date DATE NOT NULL
);

CREATE TABLE elearning.Submissions (
    submission_id SERIAL PRIMARY KEY,
    assignment_id INT REFERENCES elearning.Assignments(assignment_id),
    student_id INT REFERENCES elearning.Students(student_id),
    submission_date DATE NOT NULL,
    grade DECIMAL(5,2) CHECK (grade >= 0 AND grade <= 100)
);

SELECT schema_name FROM information_schema.schemata;

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'elearning';

SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_schema = 'elearning' AND table_name = 'students';


