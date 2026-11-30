SHOW DATABASES;
CREATE DATABASE data_transformer; 
USE data_transformer;

CREATE TABLE customers (
CustomerID INT PRIMARY KEY AUTO_INCREMENT,
FirstName varchar(50) NOT NULL,
LastName varchar(50) NOT NULL,
Email varchar(100) NOT NULL,
RegistrationDate DATE 
);

INSERT INTO customers (FirstName, LastName, Email, RegistrationDate)
VALUES
('John', 'Doe', 'john.doe@gmail.com', '2022-03-15'),
('Jane', 'Smith', 'jane.smith@gmail.com', '2021-11-02');

CREATE TABLE orders (
OrderID INT PRIMARY KEY,
CustomerID INT,
Orderdate DATE,
Totalamount DECIMAL(10,2)
);

INSERT INTO orders (OrderID, CustomerID, Orderdate, Totalamount)
VALUES 
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);

CREATE TABLE employees (
EmployeeID INT PRIMARY KEY,
FirstName varchar(50) NOT NULL,
LastName varchar(50) NOT NULL,
Department varchar(50) NOT NULL,
Hiredate DATE,
Salary DECIMAL(10,2)
);

INSERT INTO employees (EmployeeID, FirstName, LastName, Department, Hiredate, Salary)
VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000);

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM employees;

SELECT c.CustomerID, c.FirstName, c.LastName, c.Email, o.OrderID, o.Orderdate 
FROM customers c
INNER JOIN orders o ON c.CustomerID = o.CustomerID;

SELECT c.CustomerID, o.OrderID, c.FirstName, o.OrderDate, o.Totalamount
FROM customers c 
LEFT JOIN orders o ON c.CustomerID = o.CustomerID;

SELECT c.CustomerID, o.OrderID, c.FirstName, o.OrderDate, o.Totalamount
FROM customers c 
RIGHT JOIN orders o ON c.CustomerID = o.CustomerID;

SELECT * FROM customers c 
LEFT JOIN orders o ON c.CustomerID = o.CustomerID
UNION
SELECT * FROM customers c 
RIGHT JOIN orders o ON c.CustomerID = o.CustomerID;

SELECT * FROM Customers WHERE CustomerID IN (
 SELECT CustomerID FROM orders WHERE Totalamount > (
	SELECT AVG(Totalamount) FROM orders
    )
);
    
SELECT * FROM employees WHERE Salary > (
 SELECT AVG(Salary) FROM employees
 );

SELECT 
YEAR(Orderdate) AS Year, 
MONTH(Orderdate) AS Month
FROM orders;

SELECT DATEDIFF(CURDATE(), OrderDate) AS Days FROM Orders;

SELECT DATE_FORMAT(Orderdate, '%d-%m-%Y') AS formattedDate FROM orders;

SELECT CONCAT(FirstName, ' ', LastName, ' ') AS FullName
FROM employees;

SELECT REPLACE (FirstName, 'John', 'Jonathan') AS NewName
FROM customers;

SELECT UPPER(FirstName) AS FirstName, 
LOWER(LastName) AS LastName 
FROM customers;

SELECT TRIM(Email) AS CleanEmail 
FROM customers;

SELECT OrderID, Totalamount,
SUM(Totalamount) OVER (
	ORDER BY Orderdate, OrderID) 
    AS Runningtotal 
    FROM orders;

SELECT OrderID, Totalamount,
RANK() OVER (
	ORDER BY Totalamount DESC ) 
    AS OrderRank
    FROM orders;

SELECT OrderID, Totalamount,
CASE 
	WHEN Totalamount > 200 THEN '10% Discount'
    WHEN Totalamount > 150 THEN '5% Discount'
    ELSE 'No Discount'
    END AS Discount 
    FROM orders;

SELECT EmployeeID, FirstName, Salary,
CASE 
	WHEN Salary > 50000 THEN 'High'
    WHEN Salary > 40000 THEN 'Medium'
    ELSE 'Low'
    END AS Salary
    FROM employees;