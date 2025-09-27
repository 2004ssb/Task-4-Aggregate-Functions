-- database creation
CREATE DATABASE CompanyDB;

-- use that database which we created
USE CompanyDB;

-- creating the table
CREATE TABLE Employee(
ID INT PRIMARY KEY,
Name VARCHAR(100),
Address VARCHAR(300),
Age INT,
Salary DECIMAL(10,2),
Designation VARCHAR(100));

-- insert the value into the table
INSERT INTO  Employee
(ID , Name, Address , Age , Salary, Designation)
VALUE
(1, "sakshi","vashi sec11 ,juhugoan" , 21, 60000 , "developer"),
(2, "samiksha","mulund west near haldiram" , 25, 120000,  "senoir developer"),
(3, "sushmita","matunga devi-joti", 42,90000 , "manager"),
(4, "sambhaji", "gansoli west",49 ,150000 ,"manager"),
(5, "akshay","airoli nirbhuvan society" ,30, 90000, "manager"),
(6, "samidha","koperkhairane havale", 27,80000, "accountant");

-- it can show the content of employee table
SELECT * FROM Employee;

-- insert the data with null value
INSERT INTO Employee (ID, Name, Address, Age, Salary, Designation)
VALUES
(7,'John Doe',NULL,28,75000,'developer'),         -- Address is NULL
(8,'Priya Sharma','Delhi, India',NULL,60000,'analyst'), -- Age is NULL
(9,'Alex Kim','New York',35,NULL,'tester');       -- Salary is NULL


-- Example: assume Designation has a DEFAULT 'staff'
INSERT INTO Employee (ID, Name, Address, Age, Salary)
VALUES (10,'Sara Lee','Seoul',29,50000);

-- update
UPDATE Employee
SET Age = 30
WHERE ID = 8;

UPDATE Employee
SET Salary = 65000
WHERE ID = 9;

-- delete the specific role
DELETE FROM Employee
WHERE ID = 10;


-- retrived the specific column (Name and Salary)
SELECT Name, Salary FROM Employee;

-- Filter rows with WHERE
-- Employees with salary greater than 80,000
SELECT * FROM Employee
WHERE Salary > 80000;

-- Combine conditions using AND / OR
-- Employees who are Managers and earn more than 90,000
SELECT * FROM Employee
WHERE Designation = 'manager' AND Salary > 90000;

-- Pattern matching with LIKE
-- Employees whose name starts with 'S'
SELECT * FROM Employee
WHERE Name LIKE 'S%';

-- Range filtering with BETWEEN
-- Employees aged between 25 and 40
SELECT * FROM Employee
WHERE Age BETWEEN 25 AND 40;

-- Sort results with ORDER BY
-- Employees ordered by Salary descending
SELECT * FROM Employee
ORDER BY Salary DESC;

-- Limit output rows
-- Show only top 3 highest paid employees
SELECT * FROM Employee
ORDER BY Salary DESC
LIMIT 3;

-- Use aliasing for readability
SELECT Name AS EmployeeName, Salary AS MonthlySalary
FROM Employee;

-- aggregate functions

-- Total number of employees
SELECT COUNT(*) AS TotalEmployees
FROM Employee;

-- Average salary of all employees
SELECT AVG(Salary) AS AverageSalary
FROM Employee;

-- Total salary expense for the company
SELECT SUM(Salary) AS TotalSalaryExpense
FROM Employee;

-- Minimum and maximum salary
SELECT MIN(Salary) AS MinimumSalary,
       MAX(Salary) AS MaximumSalary
FROM Employee;

-- Group employees by Designation and count how many in each role
SELECT Designation, COUNT(*) AS NumberOfEmployees
FROM Employee
GROUP BY Designation;

-- Group employees by Designation and find the average salary in each role
SELECT Designation, AVG(Salary) AS AvgSalary
FROM Employee
GROUP BY Designation;

-- Group employees by Age range using WHERE + GROUP BY
-- Example: Employees older than 30, grouped by Designation
SELECT Designation, COUNT(*) AS EmployeesOver30
FROM Employee
WHERE Age > 30
GROUP BY Designation
ORDER BY EmployeesOver30 DESC;

