CREATE DATABASE ELEARNING_ONL;
USE ELEARNING_ONL;

CREATE TABLE STUDENTS(
	StudentId INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(50) NOT NULL,
    BirthDate DATE NOT NULL,
    Email VARCHAR(20) UNIQUE
);

CREATE TABLE TEACHERS(
	TeacherId INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(50) NOT NULL,
	Email VARCHAR(20) UNIQUE
);

CREATE TABLE COURSE(
	CousreId INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    TeacherId INT,
    DESCRIPTION VARCHAR(150),
    Session SMALLINT DEFAULT 1,
    FOREIGN KEY (TeacherId) REFERENCES TEACHERS(TeacherId)
);
CREATE TABLE ENROLLMENT(
	EnrollmentId INT AUTO_INCREMENT PRIMARY KEY,
    StudentId INT,
    CousreId int,
    EnrollDate DATE DEFAULT(current_date()),
    UNIQUE(StudentId, CousreId),
    FOREIGN KEY (StudentId) REFERENCES STUDENTS(StudentId),
	FOREIGN KEY (CousreId) REFERENCES COURSE(CousreId)
);

CREATE TABLE SCORE(
	ScoreId INT AUTO_INCREMENT PRIMARY KEY,
    MidScore DECIMAL(10,2) CHECK (MidScore between 0.0 and 10.0),
    FinalScore DECIMAL(10,2) CHECK (FinalScore between 0.0 and 10.0),
    StudentId INT,
    CousreId INT,
    UNIQUE(StudentId, CousreId),
	FOREIGN KEY (StudentId) REFERENCES STUDENTS(StudentId),
	FOREIGN KEY (CousreId) REFERENCES COURSE(CousreId)
);

INSERT INTO TEACHERS (FullName, Email)
VALUES
('Nguyen Van A', 'a@gmail.com'),
('Tran Van B', 'b@gmail.com'),
('Le Thi C', 'c@gmail.com'),
('Pham Van D', 'd@gmail.com'),
('Hoang Thi E', 'e@gmail.com');

INSERT INTO STUDENTS
VALUES 
(1,'Tran Thanh Dat', '2007-10-26', 'thanhdat33@gmail.com'),
(2,'Nguyen Nhu Huy', '2000-10-22', 'nhuhuy@gmail.com'),
(3,'Tran Gia Huy', '2007-1-13', 'dangchoine@gmail.com'),
(4,'Nguyen Thi Kim Ngan', '2007-1-1', 'kimngan@gmail.com'),
(5,'Tran Huy Dat', '2007-3-3','huydat@gmail.com');
        
INSERT INTO COURSE (CourseName, TeacherId, Description, Session)
VALUES
('Lap trinh C co ban', 1, 'Hoc lap trinh C tu dau', 20),
('Java OOP', 1, 'Lap trinh huong doi tuong voi Java', 25),
('Co so du lieu MySQL', 2, 'Hoc SQL va thiet ke CSDL', 18),
('Web HTML CSS JS', 2, 'Xay dung website co ban', 22),
('Python co ban', 1, 'Hoc Python tu co ban den nang cao', 30);

INSERT INTO ENROLLMENT (StudentId, CousreId)
VALUES
(1,6),
(1,8),
(2,7),
(3,10),
(4,9),
(5,6);

INSERT INTO SCORE (MidScore, FinalScore, StudentId, CousreId)
VALUES
(7.5, 8.0, 1, 6),
(6.0, 7.0, 1, 7),
(8.0, 9.0, 2, 6),
(5.5, 6.5, 3, 8),
(7.0, 7.5, 4, 7),
(6.5, 7.0, 5, 6);

UPDATE STUDENTS
SET Email = 'datmoi@gmail.com'
WHERE StudentId = 1;

UPDATE COURSE
SET Description = 'Khoa hoc cap nhat moi'
WHERE CousreId = 1;

UPDATE SCORE
SET FinalScore = 9.0
WHERE StudentId = 1 AND CousreId = 6;

DELETE FROM ENROLLMENT
WHERE StudentId = 3 AND CousreId = 8;

DELETE FROM SCORE
WHERE StudentId = 3 AND CousreId = 8;

SELECT * FROM STUDENTS;
SELECT * FROM TEACHERS;
SELECT * FROM COURSE;
SELECT * FROM ENROLLMENT;
SELECT * FROM SCORE;
