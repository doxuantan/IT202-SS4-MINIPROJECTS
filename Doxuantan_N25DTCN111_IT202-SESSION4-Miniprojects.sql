-- Tạo database
CREATE DATABASE OnlineLearning;
USE OnlineLearning;

-- 1. Bảng Student
CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- 2. Bảng Instructor (Teacher)
CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- 3. Bảng Course
CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT CHECK (total_sessions > 0),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

-- 4. Bảng Enrollment
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    UNIQUE (student_id, course_id), -- không cho đăng ký trùng
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- 5. Bảng Result (Score)
CREATE TABLE Result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    mid_score FLOAT CHECK (mid_score BETWEEN 0 AND 10),
    final_score FLOAT CHECK (final_score BETWEEN 0 AND 10),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
); 

-- Student
INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyen Van A', '2003-05-10', 'a@gmail.com'),
('Tran Thi B', '2002-08-20', 'b@gmail.com'),
('Le Van C', '2003-01-15', 'c@gmail.com'),
('Pham Thi D', '2001-12-01', 'd@gmail.com'),
('Hoang Van E', '2004-03-25', 'e@gmail.com');

-- Instructor
INSERT INTO Instructor (full_name, email) VALUES
('Teacher 1', 't1@gmail.com'),
('Teacher 2', 't2@gmail.com'),
('Teacher 3', 't3@gmail.com'),
('Teacher 4', 't4@gmail.com'),
('Teacher 5', 't5@gmail.com');

-- Course
INSERT INTO Course (course_name, description, total_sessions, instructor_id) VALUES
('HTML CSS', 'Basic web', 20, 1),
('JavaScript', 'JS basic', 25, 2),
('MySQL', 'Database', 30, 3),
('Java', 'OOP', 40, 4),
('Python', 'AI basic', 35, 5);

-- Enrollment
INSERT INTO Enrollment (student_id, course_id, enroll_date) VALUES
(1,1,'2026-01-01'),
(1,2,'2026-01-02'),
(2,3,'2026-01-03'),
(3,4,'2026-01-04'),
(4,5,'2026-01-05');

-- Result
INSERT INTO Result (student_id, course_id, mid_score, final_score) VALUES
(1,1,8,9),
(1,2,7,8),
(2,3,6,7),
(3,4,9,9),
(4,5,5,6);

-- Cập nhật email sinh viên
UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

-- Cập nhật mô tả khóa học
UPDATE Course
SET description = 'Updated description'
WHERE course_id = 1;

-- Cập nhật điểm cuối kỳ
UPDATE Result
SET final_score = 10
WHERE student_id = 1 AND course_id = 1;

-- Xóa đăng ký học
DELETE FROM Enrollment
WHERE enrollment_id = 5;

-- Xóa kết quả tương ứng
DELETE FROM Result
WHERE student_id = 4 AND course_id = 5;

-- Danh sách sinh viên
SELECT * FROM Student;

-- Danh sách giảng viên
SELECT * FROM Instructor;

-- Danh sách khóa học
SELECT * FROM Course;

-- Danh sách đăng ký học
SELECT * FROM Enrollment;

-- Danh sách kết quả
SELECT * FROM Result;