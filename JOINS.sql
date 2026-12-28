CREATE DATABASE ABS;
use ABS;
create table Department(DepartmenT_ID INT,Department_name VARCHAR(20));

Insert into Department values(1, "IT"),
                              (2,"HR"),
                              (3,"Finance"),
                              (4,"Marketing");
                              SELECT * FROM Department;
					
                              
delete from Department Where DepartmenT_ID = 1;

CREATE TABLE EMPLOYEE (emp_id INT,emp_name CHAR(20),Department_id INT,Join_date DATE);
INSERT INTO EMPLOYEE VALUES(101,"Arun",1,"2022-01-15"),
							(102,"Meera",1,"2022-05-20"),
                            (103,"Rahul",2,"2021-03-10"),
                            (104,"Anu",2,"2023-07-01"),
                            (105,"John",3,"2022-09-12"),
                            (106,"Sara",Null,"2024-01-01");
						Select*from EMPLOYEE;
                        
                        
CREATE TABLE Employee_manager(emp_id int,emp_name char(20),Manager_id int);
Insert into Employee_manager values ( 101,"ARUN",103),
                             (102,"Meera",103),
                             (103,"Rahul",null),
                             (104,"Anu",103);
                             
                             Select*from Employee_manager;
                             
  CREATE TABLE Category (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50)
);

INSERT INTO Category VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Furniture'),
(4, 'Groceries'),
(5, 'Sports');
select*from Category;
          CREATE TABLE Supplier (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100),
    City VARCHAR(50)
);

INSERT INTO Supplier VALUES
(1, 'Tech World', 'Kochi'),
(2, 'Fashion Hub', 'Kozhikode'),
(3, 'Home Mart', 'Thrissur'),
(4, 'Fresh Suppliers', 'Alappuzha'),
(5, 'Sports Zone', 'Kollam'),
(6, 'Global Traders', 'Kannur');     
            CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CategoryID INT,
    Price DECIMAL(10,2),
    Stock INT,
    ProductDate DATE,
    FOREIGN KEY (CategoryID)
    REFERENCES Category(CategoryID)
);

INSERT INTO Product VALUES
(101, 'Laptop', 1, 55000.00, 25, '2024-01-15'),
(102, 'Smartphone', 1, 25000.00, 40, '2024-02-10'),
(103, 'Headphones', 1, 2500.00, 60, '2023-11-20'),
(104, 'T-Shirt', 2, 799.00, 100, '2024-03-05'),
(105, 'Jeans', 2, 1499.00, 75, '2023-12-12'),
(106, 'Office Chair', 3, 8500.00, 20, '2024-01-25'),
(107, 'Dining Table', 3, 18000.00, 10, '2023-10-18'),
(108, 'Rice 5KG', 4, 350.00, 150, '2024-04-01'),
(109, 'Cooking Oil', 4, 180.00, 200, '2024-04-10'),
(110, 'Football', 5, 1200.00, 50, '2024-02-25'),
(111, 'Cricket Bat', 5, 3500.00, 30, '2023-09-15'),
(112, 'Smart Watch', NULL, 4500.00, 35, '2024-05-12');
select*from Product;

# iNNER JOIN – Scenario-Based Questions

-- Question 1 – E-commerce Product & Category

-- An e-commerce company wants to generate a report showing only the products that are properly assigned to a category. The report should display:

-- Product ID
-- Product Name
-- Category Name
-- Price
select p.productid,p.productname,c.categoryname,p.price from Product p inner join Category c ON p. CATEGORYID = c. Categoryid;

-- Task: Write an SQL query using INNER JOIN to generate this report.


-- Question 2 – Product & Supplier

-- A retail company wants to identify which supplier provides each product. Only products that have a matching supplier record should be included in the report.

-- The report should display:

-- Product Name
-- Supplier Name
-- Supplier City
-- Product Price


-- Task: Write an SQL query using INNER JOIN between the Product, ProductSupplier, and Supplier tables.
--
SELECT e.emp_name , d.DepartmenT_id From EMPLOYEE e LEFT JOIN Department d ON e.Department_id= d.DepartmenT_id;
SELECT e.emp_name, d.DepartmenT_id From EMPLOYEE e RIGHT JOIN Department d ON e.Department_id=d.DepartmenT_id;

select Department_name FROM department UNION select "IT";
SELECT Department_name FROM Department UNION ALL SELECT "IT";

SELECT ABS(-50);
SELECT ABS(-50) AS POSITIVE;
SELECT CEIL(10.2);
SELECT CEILING(10.9);
SELECT FLOOR(10.9);
SELECT POWER(2,3);
SELECT UPPER("arun");
select substring("DATABASE",1,4);
SELECT CURRENT_TIME;
SELECT CURRENT_TIMESTAMP;
SELECT YEAR ("2025-05-12");
SELECT MONTH("2025-05-12");
SELECT DAY("2023-09-03");
CREATE VIEW  Department_emloyees as select emp_name,department_id from employee where department_id=1;

CREATE VIEW EMP_DEPARTMENT_VIEW AS select e.emp_name,d.Department_name From employee e inner join department d on e.department_id = d.department_id;
select * from EMP_DEPARTMENT_VIEW;

