#LAB 2

#DML Commands- INSERT, UPDATE, SELECT and DELETE.

CREATE DATABASE Healthcare;
USE Healthcare;

CREATE TABLE Patient_Table
(Sr_No int,
Name char(10),
Department char(20),
Doctor char(15),
Admission_Date Date,
Fees int);

INSERT INTO Patient_Table VALUES
(1, "Alex", "Psychiatric Ward", "Dr. Anand", 20240718, 1500000),
(2, "Bob", "Cardiology", "Dr. Preeti", 20250818, 300000),
(3, "Calvin", "Surgery", "Dr. Mohit", 20250117, 1500000),
(4, "David", "Neurology", "Dr. Neekita", 20250713, 1450000);

SET SQL_SAFE_UPDATES = 0;
UPDATE Patient_Table SET Fees = 1000000 WHERE Sr_No = 3;

DELETE FROM Patient_Table WHERE Sr_No = 4;

Drop database Healthcare;
