#Practice lab

CREATE DATABASE Practice_lab;
USE Practice_lab;

/* NOT NULL CONSTRAINT*/
CREATE TABLE company2(
	Id INTEGER, 
	LastName TEXT NOT NULL, 
    FirstName TEXT NOT NULL,
    Address VARCHAR(35));

/* COMPOSITE PRIMARY KEY*/
CREATE TABLE Student(
SID int NOT NULL,
LastName varchar(255) NOT NULL,
FirstName varchar(255),
Age int
);

/* ADDING NOT NULL CONSTRAINT*/
alter table student
modify Firstname varchar(12) not null;

ALTER TABLE Student
ADD CONSTRAINT PK_Person PRIMARY KEY (SID,Lastname);

DROP TABLE Student;

/* ADDING PRIMARY KEY CONSTRAINT*/
CREATE TABLE Student(
SID int NOT NULL,
LastName varchar(255) NOT NULL,
FirstName varchar(255),
Age int,
PRIMARY KEY (SID)
);

/* FOREIGN KEY CONSTRAINT*/
CREATE TABLE Course
(
	CID int NOT NULL,
	CourseName varchar(30),
Student_ID int,
PRIMARY KEY (CID),
FOREIGN KEY (Student_ID) REFERENCES Student (SID)
);

DROP TABLE Course;

/* ADDING FOREIGN KEY AFTER CREATING TABLE*/
CREATE TABLE Course(

CID int PRIMARY KEY,
CourseName varchar(30),
Student_ID int
);

ALTER TABLE Course
ADD FOREIGN KEY (Student_ID) REFERENCES Student(SID);

/* UNIQUE CONSTRAINT*/
CREATE TABLE company_registration(
	compId INTEGER primary key, 
	compName VARCHAR(40) UNIQUE, 
    date_of_registration date not null
    );
    
/* CHECK CONSTRAINT*/
CREATE TABLE Comp_employees(
	ID int primary key,
    Name varchar(45) NOT NULL,
    Age int CHECK (Age=18)
    );
    
/* DEFAULT CONSTRAINT*/
CREATE TABLE CompBranch(
	branchID int NOT NULL,
    street varchar(25) NOT NULL,
    city varchar(25),
    Country varchar(25) DEFAULT "INDIA");
    
    
/* AUTO INCREMENT CONSTRAINT*/
CREATE TABLE Orders(
	oid int NOT NULL AUTO_INCREMENT,
    oname CHAR(30) NOT NULL, 
    PRIMARY KEY (oid));

DROP DATABASE Practice_lab;
