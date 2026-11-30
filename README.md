# 🚀 SQL Data Transformer

## 📌 Project Overview

**SQL Data Transformer** is a MySQL-based project designed to demonstrate essential and advanced SQL concepts, including database creation, table management, data manipulation, joins, subqueries, date functions, string functions, window functions, and conditional statements.

This project uses three sample tables — `customers`, `orders`, and `employees` — to perform various database operations and transform raw data into meaningful information.

## 🎯 Project Objectives

- Understand database creation and management.
- Create tables with appropriate data types and constraints.
- Insert and retrieve records from database tables.
- Perform different types of SQL JOIN operations.
- Execute nested queries and subqueries.
- Work with SQL date and string functions.
- Apply window functions for analytical calculations.
- Use CASE statements for conditional data transformation.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database Management System |
| SQL | Query Language |
| MySQL Workbench | Query Execution & Database Management |

---

## 📂 Database Structure

**Database Name:** `data_transformer`

This project contains three main tables:

### 1. 👥 Customers Table

Stores customer information.

| Column | Data Type | Description |
|---|---|---|
| CustomerID | INT | Primary Key, Auto Increment |
| FirstName | VARCHAR(50) | Customer First Name |
| LastName | VARCHAR(50) | Customer Last Name |
| Email | VARCHAR(100) | Customer Email |
| RegistrationDate | DATE | Registration Date |

### 2. 🛒 Orders Table

Stores customer order information.

| Column | Data Type | Description |
|---|---|---|
| OrderID | INT | Primary Key |
| CustomerID | INT | Customer Reference |
| Orderdate | DATE | Order Date |
| Totalamount | DECIMAL(10,2) | Total Order Amount |

### 3. 👨‍💼 Employees Table

Stores employee information.

| Column | Data Type | Description |
|---|---|---|
| EmployeeID | INT | Primary Key |
| FirstName | VARCHAR(50) | Employee First Name |
| LastName | VARCHAR(50) | Employee Last Name |
| Department | VARCHAR(50) | Employee Department |
| Hiredate | DATE | Hiring Date |
| Salary | DECIMAL(10,2) | Employee Salary |

---

## 📚 SQL Concepts Covered

### 1. Database Management
- `SHOW DATABASES`
- `CREATE DATABASE`
- `USE`

### 2. Table Creation & Data Insertion
- `CREATE TABLE`
- `INSERT INTO`
- Primary Key
- Auto Increment
- NOT NULL Constraints

### 3. Data Retrieval
- `SELECT *`
- Selecting specific columns
- Retrieving records from multiple tables

### 4. SQL JOIN Operations

- **INNER JOIN:** Retrieves matching records from both tables.
- **LEFT JOIN:** Retrieves all records from the left table and matching records from the right table.
- **RIGHT JOIN:** Retrieves all records from the right table and matching records from the left table.
- **FULL OUTER JOIN (UNION):** Combines matching and non-matching records from both tables.

### 5. Subqueries
- Finding customers whose order amount is greater than the average order amount.
- Finding employees earning more than the average salary.

### 6. Date Functions
- `YEAR()`
- `MONTH()`
- `DATEDIFF()`
- `DATE_FORMAT()`
- `CURDATE()`

### 7. String Functions
- `CONCAT()`
- `REPLACE()`
- `UPPER()`
- `LOWER()`
- `TRIM()`

### 8. Window Functions
- `SUM() OVER()`
- `RANK() OVER()`
- Running Total Calculation
- Order Ranking

### 9. Conditional Statements
- `CASE WHEN`
- Discount Classification
- Employee Salary Classification

---

## 💡 Key Features

| Feature | Description |
|---|---|
| Database Creation | Creates a dedicated MySQL database |
| Data Management | Creates and populates three tables |
| Data Analysis | Analyzes customers, orders, and employees |
| Joins | Combines information from multiple tables |
| Subqueries | Performs advanced filtering |
| Date Transformation | Extracts and formats date values |
| String Transformation | Modifies and cleans text values |
| Running Total | Calculates cumulative order amounts |
| Ranking | Ranks orders based on total amount |
| Conditional Logic | Assigns discounts and salary categories |

---

## 📊 Sample Data

**Customers**

| CustomerID | FirstName | LastName |
|---|---|---|
| 1 | John | Doe |
| 2 | Jane | Smith |

**Orders**

| OrderID | CustomerID | Totalamount |
|---|---|---|
| 101 | 1 | 150.50 |
| 102 | 2 | 200.75 |

**Employees**

| EmployeeID | FirstName | Department | Salary |
|---|---|---|---|
| 1 | Mark | Sales | 50000 |
| 2 | Susan | HR | 55000 |

---

## ⚙️ How to Run This Project

**Step 1:** Install MySQL Server or MySQL Workbench.

**Step 2:** Open MySQL Workbench.

**Step 3:** Create a new SQL query tab.

**Step 4:** Copy the SQL commands from this repository.

**Step 5:** Execute the SQL script.

**Step 6:** Explore the database tables and execute individual queries.

---

## 📈 Learning Outcomes

After completing this project, you will understand:

- How relational databases work.
- How to create and manage MySQL databases.
- How to retrieve and manipulate data.
- How to combine data using different JOIN operations.
- How to use subqueries for advanced filtering.
- How to transform dates and strings.
- How to perform analytical calculations using window functions.
- How to apply conditional logic using CASE statements.

---

## 👨‍💻 Author

**Vishmit Mak
