CREATE TABLE STUDENT (
    student_id   NUMBER PRIMARY KEY,
    student_name VARCHAR2(50) NOT NULL,
    major        VARCHAR2(50),
    grade        NUMBER(1),
    phone        VARCHAR2(20)
);

CREATE TABLE PROFESSOR (
    professor_id   NUMBER PRIMARY KEY,
    professor_name VARCHAR2(50) NOT NULL,
    department     VARCHAR2(50),
    phone          VARCHAR2(20)
);

CREATE TABLE COURSE (
    course_id   NUMBER PRIMARY KEY,
    course_name VARCHAR2(100) NOT NULL,
    credit      NUMBER(1)
);

CREATE TABLE LECTURE (
    lecture_id   NUMBER PRIMARY KEY,
    course_id    NUMBER NOT NULL,
    professor_id NUMBER NOT NULL,
    semester     VARCHAR2(20),
    max_student  NUMBER,
    CONSTRAINT fk_lecture_course FOREIGN KEY (course_id)
        REFERENCES COURSE(course_id),
    CONSTRAINT fk_lecture_professor FOREIGN KEY (professor_id)
        REFERENCES PROFESSOR(professor_id)
);

CREATE TABLE ENROLLMENT (
    enroll_id  NUMBER PRIMARY KEY,
    student_id NUMBER NOT NULL,
    lecture_id NUMBER NOT NULL,
    enroll_date DATE DEFAULT SYSDATE,
    grade      VARCHAR2(2),
    CONSTRAINT fk_enroll_student FOREIGN KEY (student_id)
        REFERENCES STUDENT(student_id),
    CONSTRAINT fk_enroll_lecture FOREIGN KEY (lecture_id)
        REFERENCES LECTURE(lecture_id),
    CONSTRAINT uq_enroll UNIQUE (student_id, lecture_id)
);