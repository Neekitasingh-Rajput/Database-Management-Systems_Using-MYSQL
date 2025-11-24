#LAB 6 and 7

CREATE DATABASE Healthcare;
USE Healthcare;

CREATE TABLE Doctors (
    Doctor_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Specialization VARCHAR(50),
    Fees DECIMAL(8,2)
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Disease VARCHAR(50),
    Doctor_ID INT,
    FOREIGN KEY (Doctor_ID) REFERENCES Doctors(Doctor_ID)
);

INSERT INTO Doctors VALUES
(1, 'Dr. Mehta', 'Cardiologist', 800.00),
(2, 'Dr. Sharma', 'Neurologist', 1000.00),
(3, 'Dr. Patel', 'Dermatologist', 600.00),
(4, 'Dr. Iyer', 'Orthopedic', 750.00),
(5, 'Dr. Khan', 'Pediatrician', 700.00);

INSERT INTO Patients VALUES
(101, 'Neha', 25, 'Migraine', 2),
(102, 'Rohit', 40, 'Heart Disease', 1),
(103, 'Aarav', 30, 'Skin Allergy', 3),
(104, 'Meera', 35, 'Migraine', 2),
(105, 'Kabir', 10, 'Fever', 5);

#Inner Join
SELECT Patients.Name AS Patient, Patients.Disease, 
       Doctors.Name AS Doctor, Doctors.Specialization
FROM Patients
INNER JOIN Doctors ON Patients.Doctor_ID = Doctors.Doctor_ID;

#Left Outer Join
SELECT Patients.Name AS Patient, Doctors.Name AS Doctor
FROM Patients
LEFT JOIN Doctors ON Patients.Doctor_ID = Doctors.Doctor_ID;

#Right Outer Join
SELECT Doctors.Name AS Doctor, Doctors.Specialization, 
Patients.Name AS Patient
FROM Patients
RIGHT JOIN Doctors ON Patients.Doctor_ID = Doctors.Doctor_ID;

#Full Outer Join (as UNION of Left and Right)
SELECT Patients.Name AS Patient, Doctors.Name AS Doctor
FROM Patients
LEFT JOIN Doctors ON Patients.Doctor_ID = Doctors.Doctor_ID
UNION
SELECT Patients.Name AS Patient, Doctors.Name AS Doctor
FROM Patients
RIGHT JOIN Doctors ON Patients.Doctor_ID = Doctors.Doctor_ID;

Drop database healthcare;