#LAB 4

CREATE DATABASE Healthcare;
USE Healthcare;

CREATE TABLE Doctors (
    Sr_No INT NOT NULL,
    Doctor_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Specialization VARCHAR(50),
    Experience INT CHECK (Experience >= 0),
    Email VARCHAR(100) UNIQUE,
    Fees DECIMAL(8,2) DEFAULT 500.00
);

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Age INT CHECK (Age BETWEEN 0 AND 120),
    Disease VARCHAR(50),
    Doctor_ID INT,
    Admission_Date DATE DEFAULT (CURDATE()),
    FOREIGN KEY (Doctor_ID) REFERENCES Doctors(Doctor_ID)
);

INSERT INTO Doctors (Sr_No, Name, Specialization, Experience, Email, Fees)
VALUES
(1, 'Dr. Aryan Mehta', 'Cardiology', 12, 'aryan@hospital.com', 800.00),
(2, 'Dr. Sneha Rao', 'Neurology', 9, 'sneha@hospital.com', 1000.00),
(3, 'Dr. Rahul Shah', 'Orthopedics', 6, 'rahul@hospital.com', 750.00),
(4, 'Dr. Alka Joshi', 'Dermatology', 4, 'alka@hospital.com', 600.00),
(5, 'Dr. Nikhil Bansal', 'Pediatrics', 3, 'nikhil@hospital.com', DEFAULT);

INSERT INTO Patients (Name, Age, Disease, Doctor_ID)
VALUES
('Neha Sharma', 28, 'Asthma', 1),
('Karan Patel', 42, 'Migraine', 2),
('Riya Malhotra', 33, 'Back Pain', 3),
('Aman Verma', 24, 'Acne', 4),
('Tina Desai', 6, 'Flu', 5);


SET SQL_SAFE_UPDATES = 0;
UPDATE Doctors
SET Fees = Fees + (Fees * 0.10)
WHERE Experience > 5;

Select * FROM Doctors;
Select * FROM Patients;

SELECT * FROM Patients
WHERE Age > 40;

SELECT * FROM Doctors
WHERE Experience > 5 AND Fees < 1000;

-- IN Operator
SELECT * FROM Doctors
WHERE Specialization IN ('Cardiology', 'Neurology');

-- NOT IN Operator
SELECT * FROM Patients
WHERE Disease NOT IN ('Fever', 'Cold');

-- BETWEEN Operator
SELECT * FROM Doctors
WHERE Fees BETWEEN 500 AND 1000;

-- LIKE Operator
SELECT * FROM Doctors
WHERE Name LIKE 'Dr. A%';

-- IS NULL Operator
SELECT * FROM Patients
WHERE Disease IS NULL;

INSERT INTO Doctors (Sr_No, Name, Specialization, Experience, Email)
VALUES (1, 'Dr. Aryan', 'Cardiology', 10, 'aryan@hospital.com');

INSERT INTO Patients (Name, Age, Disease, Doctor_ID)
VALUES ('Neha Singh', 27, 'Asthma', 1);

DELETE FROM Doctors
WHERE Specialization NOT IN ('Cardiology', 'Orthopedics');

UPDATE Patients
SET Disease = 'Recovered'
WHERE Age < 30 AND Disease = 'Asthma';

SELECT * FROM Patients
WHERE Age BETWEEN 20 AND 40
  AND Disease IN ('Cold', 'Flu')
  AND Doctor_ID IS NOT NULL;

Drop database healthcare;
