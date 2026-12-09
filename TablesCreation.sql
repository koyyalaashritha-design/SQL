USE EmployeeManagementSystem

CREATE TABLE Department(
DeptID INT PRIMARY KEY,
DeptName VARCHAR(50)
);

INSERT INTO Department(DeptID,DeptName) VALUES
(101,'HR'),
(102,'IT'),
(103,'FINANCE'),
(104,'MARKETING'),
(105,'SALES');

SELECT * FROM Department

CREATE TABLE EMPLOYEE(
EmpID INT PRIMARY KEY,
EmpName VARCHAR(50),
Age INT,
Gender VARCHAR(10),
Salary DECIMAL(10,2),
HireDate DATE,
DeptID INT,
FOREIGN KEY(DeptID) REFERENCES Department(DeptID)
);

INSERT INTO EMPLOYEE(EmpID,EmpName,Age,Gender,Salary,HireDate,DeptID) VALUES
(1115,'Sanjay',26,'Male',80000,'2023-11-24',102),
(1116,'Sajesh',28,'Male',45000,'2025-09-17',101),
(1117,'Manya',25,'Female',60000,'2024-05-14',104),
(1118,'Ashritha',23,'Female',50000,'2026-11-16',102),
(1119,'Bharath',27,'Male',75000,'2024-08-09',103);

SELECT * FROM EMPLOYEE

CREATE TABLE AttendanceDetails (
AttendanceID INT PRIMARY KEY,
EmpID INT,
AttendanceDate DATE,
Status Varchar(10)
FOREIGN KEY(EmpID) REFERENCES EMPLOYEE(EmpID)
);

INSERT INTO AttendanceDetails(AttendanceID,EmpID,AttendanceDate,Status) VALUES
(10045,1116,'2026-12-03','Present'),
(10056,1118,'2026-12-03','Present'),
(10081,1115,'2026-12-03','Absent'),
(10014,1119,'2026-12-03','Present');

SELECT * FROM AttendanceDetails

CREATE TABLE SalaryHistory(
HistoryID INT PRIMARY KEY,
EmpID INT,
OldSalary DECIMAL(10,2),
NewSalary DECIMAL(10,2),
ChangeDate DATE
FOREIGN KEY(EmpID) REFERENCES EMPLOYEE(EmpID)
);

INSERT INTO SalaryHistory (HistoryID,EmpID,OldSalary,NewSalary,ChangeDate) VALUES
(1,1115,80000,120000,'2026-12-15'),
(2,1116,45000,60000,'2026-12-15'),
(3,1117,60000,75000,'2026-12-15'),
(4,1118,50000,63000,'2026-12-15'),
(5,1119,75000,90000,'2026-12-15');

SELECT * FROM SalaryHistory


