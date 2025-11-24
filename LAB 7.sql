#LAB 7

CREATE DATABASE University;
USE University;

CREATE TABLE Departments(
	Dept_id INT PRIMARY KEY,
    Name VARCHAR(10) UNIQUE NOT NULL);
    
CREATE TABLE Students(
	Student_id INT PRIMARY KEY,
    Name VARCHAR(15) NOT NULL,
    EMAIL VARCHAR(25) UNIQUE,
    Dept_id INT,
    FOREIGN KEY (Dept_id) REFERENCES Departments(Dept_id));
    
CREATE TABLE Courses(
	Course_id INT PRIMARY KEY,
    Title VARCHAR(15) NOT NULL,
    Credits INT CHECK (Credits BETWEEN 1 AND 5),
    Dept_id INT,
    FOREIGN KEY (Dept_id) REFERENCES Departments(Dept_id));

CREATE TABLE Enrollments(
	Enrollment_id INT PRIMARY KEY,
    Student_id INT,
    Course_id INT,
    Grade CHAR(2) NULL,
    FOREIGN KEY (Student_id) REFERENCES Students(Student_id),
    FOREIGN KEY (Course_id) REFERENCES Courses(Course_id),
    UNIQUE(Student_id,Course_id));

INSERT INTO Departments(Dept_id,Name) VALUES
	(10, "CSE"),
    (20, "Math");

INSERT INTO Students(Student_id, Name, Email, Dept_id) VALUES
	(101, "Aarav", "aarav@uni.edu", 10),
    (102, "Kira", "kira@uni.edu", 20);
    
INSERT INTO Courses(Course_id, Title, Credits, Dept_id) VALUES
	(501, "DBMS", 3, 10),
    (502, "Linear Algebra", 4, 20);
    
INSERT INTO Enrollments(Enrollment_id, Student_id, Course_id, Grade) VALUES
	(1, 101, 501, NULL),
    (2, 102, 502, 'A');
    
#TASK 1
ALTER TABLE Enrollments
MODIFY COLUMN Grade CHAR(2) 
CHECK (GRADE IN ("A","B","C","D","E") OR GRADE IS NULL);

#TASK 2
START TRANSACTION;

INSERT INTO Students (Student_id, Name, Email, Dept_id)
VALUES (103, 'Maya', 'maya@uni.edu', 20);

INSERT INTO Enrollments (Enrollment_id, Student_id, Course_id, Grade)
VALUES (3, 103, 501, NULL);

COMMIT;
ROLLBACK;

#TASK 3
SELECT S.Name AS Student,
       D.Name AS Department,
       C.Title AS Course
FROM Students S
JOIN Departments D ON S.Dept_id = D.Dept_id
JOIN Enrollments E ON S.Student_id = E.Student_id
JOIN Courses C ON E.Course_id = C.Course_id;

#TASK 4
SELECT D.Name AS Department,
       COUNT(DISTINCT S.Student_id) AS Total_Students,
       AVG(C.Credits) AS Avg_Course_Credits
FROM Departments D
JOIN Students S ON D.Dept_id = S.Dept_id
JOIN Enrollments E ON S.Student_id = E.Student_id
JOIN Courses C ON E.Course_id = C.Course_id
GROUP BY D.Name;

#TASK 5
CREATE VIEW CSE_Toppers AS
SELECT S.Student_id, S.Name AS Student, C.Title AS Course, E.Grade
FROM Students S
JOIN Enrollments E ON S.Student_id = E.Student_id
JOIN Courses C ON E.Course_id = C.Course_id
WHERE S.Dept_id = 10
  AND C.Dept_id = 10
  AND E.Grade = 'A';
SELECT * FROM CSE_Toppers;

UPDATE Enrollments
SET Grade = 'A'
WHERE Student_id = 101 AND Course_id = 501;

SELECT * FROM CSE_Toppers;

DROP DATABASE UNIVERSITY;
