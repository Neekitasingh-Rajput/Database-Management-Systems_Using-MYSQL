#LAB 5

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

# WHERE clause
SELECT * FROM Patients
WHERE Age > 30;

#GROUP BY clause
SELECT Doctor_ID, COUNT(*) AS Total_Patients
FROM Patients
GROUP BY Doctor_ID;

#HAVING clause
SELECT Doctor_ID, COUNT(*) AS Total_Patients
FROM Patients
GROUP BY Doctor_ID
HAVING COUNT(*) > 1;

#ORDER BY Clause
SELECT * FROM Doctors
ORDER BY Fees DESC;

#GROUP BY real-time Example
SELECT Disease, COUNT(*) AS Total_Cases
FROM Patients
GROUP BY Disease;

# Descending
SELECT * FROM Patients
ORDER BY Age DESC;

#Single query
SELECT DISTINCT Doctor_ID, COUNT(*) AS Total_Patients
FROM Patients
WHERE Age > 25
GROUP BY Doctor_ID
HAVING COUNT(*) > 1
ORDER BY Total_Patients DESC
LIMIT 3;

Drop database healthcare;
