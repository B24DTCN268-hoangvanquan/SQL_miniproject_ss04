CREATE DATABASE ELEARNING;  
USE ELEARING;

CREATE TABLE STUDENT(
	Student_id INT auto_increment primary key,
    Fullname varchar(100) NOT NUll,
    DOB DATE NOT NULL,
    Email varchar(50) unique
);

CREATE TABLE TEACHER(Products
	Teacher_id int auto_increment primary key,
    Teacher_name varchar(100) not null,
    Email varchar(50) unique
    
); 
create table course(
	course_id int auto_increment primary key,
	course_name varchar(100) not null,
    Description varchar(150),
    Session int check(Session >= 0) default 0,
    Teacher_id int ,
    foreign key (Teacher_id) references TEACHER(Teacher_id)
);

CREATE TABLE ENROLLMENT(
	Course_id int,
    Student_id int,
    Regis_date DATE DEFAULT (CURRENT_DATE),
    
    foreign key (Course_id) references COUSRE(Course_id),
    foreign key (Student_id) references STUDENT(Student_id)
    
);

CREATE TABLE SCORE(
	SCORE_ID INT AUTO_INCREMENT PRIMARY KEY,
    COURSE_ID INT,
    STUDENT_ID INT,
    FOREIGN KEY (STUDENT_ID) references STUDENT(STUDENT_id),
    FOREIGN KEY (COURSE_ID) references COURSE(COURSE_id),
    MID_SCORE Decimal(4,2) CHECK (MID_SCORE BETWEEN 0 AND 10),
    FINAL_SCORE DECIMAL(4,2) CHECK (FINAL_SCORE BETWEEN 0 AND 10),
    UNIQUE(COURSE_ID, STUDENT_ID)
    
);

INSERT INTO STUDENT(FULLNAME, DOB, EMAIL)
VALUES ("MINH DUC", "2025-05-05", "minhduc@gamil.com"),
		("MINH DANG", "2025-03-04", "minhdang@gamil.com"),
        ("MINH HOANG", "2025-06-03", "minhhoang@gamil.com");

INSERT INTO TEACHER(TEACHER_NAME, EMAIL)
VALUES (" DUC", "minhduc@gamil.com"),
		(" DANG", "minhdang@gamil.com")
        
INSERT INTO COURSE(COURSE_NAME,DESCRIPTION,SESSION,TEACHER_ID)
VALUES ("DANH DAN", "HOC XONG LA DANH HAY", 12,1),
		("Saxophone", "", 20,2),


-- update
UPDATE STUDENT 
SET FULLNAME = "Tre Rikkei"
WHERE student_id =1 ;

-- DELETE

DELETE FROM TEACHER 
WHERE teacher_id = 2
