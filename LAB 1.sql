#LAB 1

#DDL Commands – Create, Alter (add, modify, rename, drop), Truncate, Drop


Create Database Healthcare_DB;
use healthcare_DB;

Create Table Hospital_Table (
Sr_No int,
Dr_Name varchar(15),
Dept char(15)
);

Alter Table Hospital_Table
Add column Available boolean;

Insert into Hospital_Table values
(1,"Dr. Anand", "Ortho", False),
(2,"Dr. Preeti", "Dental", True),
(3,"Dr. Chaithanya", "Derma", False),
(4,"Dr. Priyanka", "Gynec", True);

Select * from Hospital_Table;

Create Table Patient_Table (
Sr_No int,
Pt_Name varchar(15),
Doctor varchar(15),
Illness char(15)
);

Alter Table Patient_Table
rename column Illness to Disease;

Alter Table Patient_Table
Modify Column Disease varchar(15);

Insert into Patient_Table values
(1, "Harshitha", "Dr. Chaithanya", "Skin Burn"), 
(2, "Priya", "Dr. Priyanka", "Check up");

Select * from Patient_Table;

Create Table Staff_Table(
Sr_No int,
Emp_Id int,
Emp_Name varchar(15),
Role varchar(10),
Salary int,
Contact int);

Alter table Staff_Table
Drop column Sr_No;

Insert into Staff_Table values
(101, "Mittal", "Nurse", 28000, 9080706), 
(102, "Rohit", "Nurse", 25000, 9181716), 
(103, "Neha", "Lab Tech", 45000, 8799879);

Select * from Staff_Table;

Truncate Table Hospital_Table;
Select * from Hospital_Table;

Drop Table Patient_Table;
Show Tables;

Drop Database Healthcare_DB;
