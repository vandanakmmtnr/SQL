create database T;
USE T;
create table students ( ID int, Name varchar(30), Address varchar (30), Marks int);
insert into students values (1, 'Amal','Kozhikode', 200),(2,'Bhavna','Kottayam',220),
							(3,'Chandana','Kollam',180);
		-- 	Create a trigger that will add 100 marks to each new row of the marks column whenever a new student is inserted into the table --
create trigger add_marks
before
insert
on students 
for each row
set new.Marks = new.Marks + 100;
insert into students values (4,'Archana','Maldives',110);
select * from students;


create database firstdb;
use firstdb;
Drop table Employee;
CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Salary DECIMAL(10,2)
);

INSERT INTO Employee VALUES
(101, 'Arun', 25000),
(102, 'Anu', 30000),
(103, 'Rahul', 28000);

CREATE TABLE Delete_Log (
    Message VARCHAR(255)
);

DELIMITER //

CREATE TRIGGER after_employee_delete
AFTER DELETE ON Employee
FOR EACH ROW
BEGIN
    INSERT INTO Delete_Log(Message)
    VALUES (
        CONCAT('Employee ', OLD.Name, ' with ID ', OLD.EmpID, ' was deleted.')
    );
END //

DELIMITER ;

DELETE FROM Employee
WHERE EmpID = 101;

SELECT * FROM Delete_Log;


