CREATE DATABASE IF NOT EXISTS training_center;

USE training_center;

CREATE TABLE students (
    student_id   INT          PRIMARY KEY AUTO_INCREMENT,
    full_name    VARCHAR(100) NOT NULL,
    gender       ENUM('Nam', 'Nữ') NOT NULL,
    age          TINYINT UNSIGNED NOT NULL
);

CREATE TABLE courses (
    course_id    INT            PRIMARY KEY AUTO_INCREMENT,
    course_name  VARCHAR(100)   NOT NULL,
    tuition_fee  DECIMAL(10, 0) NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id INT  PRIMARY KEY AUTO_INCREMENT,
    student_id    INT  NOT NULL,
    course_id     INT  NOT NULL,
    enroll_date   DATE NOT NULL,
    score         DECIMAL(4, 1),

    FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);


INSERT INTO students (full_name, gender, age) VALUES
    ('Nguyễn Văn An',    'Nam', 20),
    ('Trần Thị Bình',    'Nữ',  21),
    ('Lê Hoàng Cường',   'Nam', 22),
    ('Phạm Thị Dung',    'Nữ',  20),
    ('Hoàng Văn Em',     'Nam', 23),
    ('Võ Thị Phương',    'Nữ',  21),
    ('Đặng Minh Quân',   'Nam', 24),
    ('Bùi Thị Hương',    'Nữ',  22),
    ('Ngô Thanh Tùng',   'Nam', 20),
    ('Lý Thị Kim Ngân',  'Nữ',  23);


INSERT INTO courses (course_name, tuition_fee) VALUES
    ('Java',    3500000),
    ('Python',  3000000),
    ('MySQL',   2500000),
    ('ReactJS', 4000000),
    ('Testing', 2000000);


INSERT INTO enrollments (student_id, course_id, enroll_date, score) VALUES
    (1,  1, '2026-01-05', 8.5),
    (1,  2, '2026-01-10', 7.0),
    (2,  1, '2026-01-06', 9.0),
    (2,  3, '2026-01-12', 6.5),
    (3,  2, '2026-01-08', 7.5),
    (3,  4, '2026-01-15', 8.0),
    (4,  3, '2026-01-09', 5.5),
    (4,  5, '2026-01-20', 6.0),
    (5,  1, '2026-01-11', 8.0),
    (5,  4, '2026-01-18', 9.5),
    (6,  2, '2026-01-14', 7.0),
    (7,  5, '2026-01-16', 6.5),
    (8,  3, '2026-01-17', 8.5),
    (9,  4, '2026-01-19', 7.5),
    (10, 1, '2026-01-22', 9.0);


-- Câu 1
SELECT *
FROM students;


-- Câu 2
SELECT
    full_name AS 'Tên sinh viên',
    age       AS 'Tuổi'
FROM students;


-- Câu 3
UPDATE students
SET age = 25
WHERE student_id = 1;


-- Câu 4
DELETE FROM enrollments
WHERE enrollment_id = 15;


-- Câu 5
SELECT COUNT(*) AS 'Tổng số sinh viên'
FROM students;


-- Câu 6
SELECT
    MAX(score)           AS 'Điểm cao nhất',
    MIN(score)           AS 'Điểm thấp nhất',
    ROUND(AVG(score), 2) AS 'Điểm trung bình'
FROM enrollments;


-- Câu 7
SELECT SUM(tuition_fee) AS 'Tổng học phí (VNĐ)'
FROM courses;


-- Câu 8
SELECT
    c.course_name       AS course_name,
    COUNT(e.student_id) AS total_student
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_student DESC;


-- Câu 9
SELECT
    c.course_name          AS 'Khóa học',
    ROUND(AVG(e.score), 2) AS 'Điểm TB'
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY c.course_name;


-- Câu 10
SELECT
    c.course_name       AS 'Khóa học',
    COUNT(e.student_id) AS 'Số sinh viên'
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.student_id) > 2;


-- Câu 11
SELECT
    s.full_name AS 'Tên sinh viên',
    e.score     AS 'Điểm'
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.score = (SELECT MAX(score) FROM enrollments);


-- Câu 12
SELECT
    s.full_name AS 'Tên sinh viên',
    e.score     AS 'Điểm'
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.score = (SELECT MIN(score) FROM enrollments);


-- Câu 13
SELECT DISTINCT
    s.full_name AS 'Tên sinh viên',
    e.score     AS 'Điểm'
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.score > (SELECT AVG(score) FROM enrollments)
ORDER BY e.score DESC;


-- Câu 14
SELECT
    course_name AS 'Khóa học',
    tuition_fee AS 'Học phí (VNĐ)'
FROM courses
WHERE tuition_fee = (SELECT MAX(tuition_fee) FROM courses);


-- Câu 15
SELECT
    s.full_name   AS 'Tên sinh viên',
    c.course_name AS 'Khóa học',
    e.score       AS 'Điểm'
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses  c ON e.course_id  = c.course_id
ORDER BY s.full_name, c.course_name;


-- Câu 16
SELECT
    s.full_name   AS 'Tên sinh viên',
    c.course_name AS 'Khóa học',
    e.enroll_date AS 'Ngày đăng ký'
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses  c ON e.course_id  = c.course_id
ORDER BY e.enroll_date;


-- Câu 17
SELECT
    c.course_name       AS 'Khóa học',
    COUNT(e.student_id) AS 'Số sinh viên'
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY COUNT(e.student_id) DESC;


-- Câu 18
SELECT
    c.course_name          AS 'Khóa học',
    ROUND(AVG(e.score), 2) AS 'Điểm TB'
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY AVG(e.score) DESC;


-- Câu 19
SELECT
    c.course_name       AS 'Khóa học',
    COUNT(e.student_id) AS 'Số sinh viên'
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.student_id) = (
    SELECT MAX(cnt)
    FROM (
        SELECT COUNT(student_id) AS cnt
        FROM enrollments
        GROUP BY course_id
    ) AS sub
);


-- Câu 20
SELECT
    s.full_name        AS 'Tên sinh viên',
    COUNT(e.course_id) AS 'Số khóa học'
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
HAVING COUNT(e.course_id) = (
    SELECT MAX(cnt)
    FROM (
        SELECT COUNT(course_id) AS cnt
        FROM enrollments
        GROUP BY student_id
    ) AS sub
);


-- Câu 21
SELECT
    s.full_name                        AS 'Tên sinh viên',
    c.course_name                      AS 'Khóa học',
    e.score                            AS 'Điểm',
    ROUND(avg_by_course.avg_score, 2)  AS 'Điểm TB khóa học'
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses  c ON e.course_id  = c.course_id
JOIN (
    SELECT course_id, AVG(score) AS avg_score
    FROM enrollments
    GROUP BY course_id
) AS avg_by_course ON e.course_id = avg_by_course.course_id
WHERE e.score > avg_by_course.avg_score
ORDER BY c.course_name, e.score DESC;
