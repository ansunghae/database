INSERT INTO STUDENT VALUES (1, '안성해', '컴퓨터소프트웨어', 2, '010-9106-3576');
INSERT INTO STUDENT VALUES (2, '이학생', '컴퓨터소프트웨어', 3, '010-2222-2222');

INSERT INTO PROFESSOR VALUES (1, '박교수', '컴퓨터소프트웨어', '010-3333-3333');

INSERT INTO COURSE VALUES (1, '데이터베이스', 3);
INSERT INTO COURSE VALUES (2, '운영체제', 3);

INSERT INTO LECTURE VALUES (1, 1, 1, '2025-1', 30);
INSERT INTO LECTURE VALUES (2, 2, 1, '2025-1', 40);

INSERT INTO ENROLLMENT VALUES (1, 1, 1, SYSDATE, NULL);
INSERT INTO ENROLLMENT VALUES (2, 2, 2, SYSDATE, NULL);

-- 1
SELECT * FROM STUDENT;

-- 2
SELECT student_name, major FROM STUDENT;

-- 3
SELECT * FROM STUDENT WHERE grade = 2;

-- 4
SELECT * FROM COURSE;

-- 5
SELECT course_name, credit FROM COURSE;

-- 6
SELECT * FROM PROFESSOR;

-- 7
SELECT professor_name FROM PROFESSOR WHERE department = '컴퓨터소프트웨어';

-- 8
SELECT * FROM LECTURE;

-- 9
SELECT semester, max_student FROM LECTURE;

-- 10
SELECT * FROM ENROLLMENT;

-- 11
SELECT s.student_name, c.course_name
FROM ENROLLMENT e
JOIN STUDENT s ON e.student_id = s.student_id
JOIN LECTURE l ON e.lecture_id = l.lecture_id
JOIN COURSE c ON l.course_id = c.course_id;

-- 12
SELECT COUNT(*) FROM STUDENT;

-- 13
SELECT COUNT(*) FROM ENROLLMENT;

-- 14
SELECT major, COUNT(*) FROM STUDENT GROUP BY major;

-- 15
SELECT course_id, COUNT(*) FROM LECTURE GROUP BY course_id;

-- 16
SELECT student_name FROM STUDENT WHERE student_id IN
    (SELECT student_id FROM ENROLLMENT);

-- 17
SELECT course_name FROM COURSE WHERE credit >= 3;

-- 18
SELECT * FROM LECTURE WHERE max_student >= 30;

-- 19
SELECT professor_name FROM PROFESSOR WHERE professor_id =
    (SELECT professor_id FROM LECTURE WHERE lecture_id = 1);

-- 20
SELECT s.student_name, e.enroll_date
FROM STUDENT s JOIN ENROLLMENT e
ON s.student_id = e.student_id;

-- 21
UPDATE STUDENT SET phone = '010-9999-9999' WHERE student_id = 1;

-- 22
UPDATE STUDENT SET grade = 3 WHERE student_id = 1;

-- 23
UPDATE ENROLLMENT SET grade = 'A+' WHERE enroll_id = 1;

-- 24
UPDATE LECTURE SET max_student = 35 WHERE lecture_id = 1;

-- 25
UPDATE COURSE SET credit = 4 WHERE course_id = 1;

-- 26
DELETE FROM ENROLLMENT WHERE enroll_id = 2;

-- 27
DELETE FROM STUDENT WHERE student_id = 2;

-- 28
DELETE FROM LECTURE WHERE lecture_id = 2;

-- 29
DELETE FROM COURSE WHERE course_id = 2;

-- 30
DELETE FROM PROFESSOR WHERE professor_id = 1;