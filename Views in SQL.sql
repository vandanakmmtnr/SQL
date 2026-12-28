create database companyDB;
USE CompanyDB;
CREATE TABLE Department(DeptID INT PRIMARY KEY,DeptName VARCHAR(50));
INSERT INTO Department Values(1,"HR"),
                             (2,"IT"),
                             (3,"FINANCE"),
                             (4,"SALES");
                             
SELECT*FROM Department;

CREATE TABLE Employees(
EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    DeptID INT,
    Salary INT
);
INSERT INTO Employees 
VALUES
(101, 'Anu', 'HR', 1, 30000),
(102, 'Rahul', 'IT', 2, 45000),
(103, 'Meera', 'IT', 2, 50000),
(104, 'Arjun', 'Sales', 3, 35000),
(105, 'Sneha', 'Sales', 3, 40000),
(106, 'Vishnu', 'Finance', 4, 55000),
(107, 'Asha', 'HR', 1, 32000);

select*from Employees;

-- Syntax

-- CREATE VIEW VIEW NAME AS SELECT COUMN1,COLUMN2,..FROM TABLE WHERE CONDITION
CREATE VIEW IT_EMPLOYEES AS SELECT EmpID,deptID,salary FROM employees where department="IT";
SELECT * FROM IT_EMPLOYEES;


-- SIMPLE VIEW
      Create view employee_view as select name,Department,salary from employees;
      select*from employee_view;
      
     --  COMPLEX VIEW
     
	 CREATE VIEW Employee_Department_view AS SELECT e.NAME,d.DeptName,e.Salary FROM employees e INNER JOIN Department d ON e.DeptID = d.DeptID;
     SELECT*FROM Employee_Department_view;
     
     
          CREATE VIEW Department_Employee_count AS SELECT Department,count(*)AS employee_count FROM employees GROUP BY Department;
          select*from Department_Employee_count;
       --  Q2.Find the total salary of each department (sum,group by)
          CREATE VIEW Dept_salary_view AS SELECT Department,sum(salary) AS Total_salary from employees GROUP BY Department;
          select*from Dept_salary_view;

