USE EmployeeManagementSystem

--View all employees

SELECT * FROM EMPLOYEE;

--Update employee salary

UPDATE EMPLOYEE
SET Salary = 55000
WHERE EmpID = 1117;

--Delete an employee

DELETE FROM EMPLOYEE
WHERE EmpID = 1115;

--Search employee by ID

SELECT * FROM EMPLOYEE
WHERE EmpID = 1116;

--Find employees earning more than 40000

SELECT * FROM EMPLOYEE
WHERE Salary > 60000;

--Add new employee

INSERT INTO EMPLOYEE(EmpID,EmpName,Age,Gender,Salary,HireDate,DeptID) VALUES
(1120,'Deeksha',26,'Female',90000,'2026-11-26',102);

SELECT * FROM EMPLOYEE

--Find employee details with department names

SELECT EMPLOYEE.EmpID, EMPLOYEE.EmpName,EMPLOYEE.Salary,Department.DeptName
FROM EMPLOYEE
INNER JOIN Department
ON EMPLOYEE.DeptID = Department.DeptID;


--Find employees that belong to IT Department

SELECT EMPLOYEE.EmpName,Department.DeptName
FROM EMPLOYEE
INNER JOIN Department
ON EMPLOYEE.DeptID = Department.DeptID
WHERE Department.DeptName = 'IT';


--Aggregate functions

--To count total number of employees
SELECT COUNT(*) AS TotalEmployees
FROM EMPLOYEE;

--To find the average salary
SELECT AVG(Salary) AS AverageSalary
FROM EMPLOYEE;

--To find maximum salary 
SELECT MAX(Salary) AS HighestSalary
FROM EMPLOYEE;

--To find the employee who is getting the highest salary
SELECT * FROM EMPLOYEE
WHERE Salary=(SELECT Max(Salary) FROM EMPLOYEE);

--Counting total no of employees
SELECT DeptID,
COUNT(*) AS TotalEmployees
FROM EMPLOYEE
GROUP BY DeptID; 

--add data
INSERT INTO EMPLOYEE(EmpID,EmpName,Age,Gender,Salary,HireDate,DeptID) VALUES
(1134,'Divya',26,'Female',90000,'2026-11-26',102),
(1132,'Bhargav',25,'Male',85000,'2026-11-22',103);


--Department which hired more number of employees in the last month

SELECT TOP 1
D.DeptName,Count(E.EmpID) AS TotalHired FROM EMPLOYEE E
INNER JOIN Department D
ON E.DeptID=D.DeptID
WHERE E.HireDate>=DATEADD(MONTH,-1,DATEFROMPARTS(YEAR(GETDATE()),MONTH(GETDATE()),1))
AND E.HireDate<DATEFROMPARTS(YEAR(GETDATE()),MONTH(GETDATE()),1)
GROUP BY D.DeptName
ORDER BY TotalHired Desc