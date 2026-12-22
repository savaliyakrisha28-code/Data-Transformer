
-- =========================================
-- DATA TRANSFORMER 
-- =========================================

DROP DATABASE IF EXISTS DataTransformer;

CREATE DATABASE DataTransformer;

USE DataTransformer;


-- =========================================
-- TABLE 1: CUSTOMERS
-- =========================================

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

INSERT INTO Customers VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
(3, 'Aarav', 'Patel', 'aarav.patel@email.com', '2022-05-18'),
(4, 'Priya', 'Shah', 'priya.shah@email.com', '2022-08-09'),
(5, 'Rahul', 'Mehta', 'rahul.mehta@email.com', '2023-01-12'),
(6, 'Neha', 'Joshi', 'neha.joshi@email.com', '2023-04-25'),
(7, 'Karan', 'Desai', 'karan.desai@email.com', '2023-06-30'),
(8, 'Mira', 'Trivedi', 'mira.trivedi@email.com', '2023-09-14');

SELECT * FROM Customers;


-- =========================================
-- TABLE 2: ORDERS
-- =========================================

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);

INSERT INTO Orders VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 3, '2023-07-10', 1200.00),
(104, 4, '2023-07-15', 450.75),
(105, 5, '2023-08-12', 1750.00),
(106, 6, '2023-08-20', 650.00),
(107, 7, '2023-09-17', 2200.00),
(108, 8, '2023-09-25', 950.00);

SELECT * FROM Orders;


-- =========================================
-- TABLE 3: EMPLOYEES
-- =========================================

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

INSERT INTO Employees VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
(3, 'Rohan', 'Sharma', 'IT', '2019-03-15', 42000.00),
(4, 'Meera', 'Patel', 'HR', '2020-07-20', 58000.00),
(5, 'Arjun', 'Desai', 'IT', '2018-11-10', 82000.00),
(6, 'Kavya', 'Shah', 'Finance', '2021-05-25', 47000.00),
(7, 'Nirav', 'Joshi', 'Marketing', '2022-09-12', 65000.00),
(8, 'Isha', 'Mehta', 'HR', '2024-02-05', 35000.00);

SELECT * FROM Employees;


-- =========================================
-- QUERY 1: INNER JOIN
-- Display customers who have placed orders
-- =========================================

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID;


-- =========================================
-- QUERY 2: LEFT JOIN
-- Display all customers and their orders
-- =========================================

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID;


-- =========================================
-- QUERY 3: RIGHT JOIN
-- Display all orders and matching customers
-- =========================================

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o
    ON c.CustomerID = o.CustomerID;


-- =========================================
-- QUERY 4: FULL OUTER JOIN
-- MySQL does not directly support FULL OUTER JOIN
-- =========================================

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID

UNION ALL

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE c.CustomerID IS NULL;


-- =========================================
-- QUERY 5: SUBQUERY
-- Customers whose orders exceed average order amount
-- =========================================

SELECT *
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (
        SELECT AVG(TotalAmount)
        FROM Orders
    )
);


-- =========================================
-- QUERY 6: AVERAGE SALARY
-- Employees earning more than average salary
-- =========================================

SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);


-- =========================================
-- QUERY 7: YEAR AND MONTH FROM DATE
-- =========================================

SELECT
    OrderID,
    OrderDate,
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth
FROM Orders;


-- =========================================
-- QUERY 8: DATE DIFFERENCE
-- Calculate days between order date and today
-- =========================================

SELECT
    OrderID,
    OrderDate,
    CURDATE() AS CurrentDate,
    DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;


-- =========================================
-- QUERY 9: DATE FORMAT
-- Format date as day-month-year
-- =========================================

SELECT
    OrderID,
    OrderDate,
    DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormatDate
FROM Orders;


-- =========================================
-- QUERY 10: CONCAT FIRST NAME AND LAST NAME
-- =========================================

SELECT
    EmployeeID,
    FirstName,
    LastName,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Employees;

SELECT
    CustomerID,
    FirstName,
    LastName,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;


-- =========================================
-- QUERY 11: REPLACE STRING
-- Replace John with Jonathan in query output
-- This does not update the original table
-- =========================================

SELECT
    CustomerID,
    FirstName,
    REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedName
FROM Customers;


-- =========================================
-- QUERY 12: UPPERCASE AND LOWERCASE
-- =========================================

SELECT
    EmployeeID,
    FirstName,
    LastName,
    UPPER(FirstName) AS UpperName,
    LOWER(LastName) AS LowerName
FROM Employees;

SELECT
    CustomerID,
    FirstName,
    LastName,
    UPPER(FirstName) AS UpperName,
    LOWER(LastName) AS LowerName
FROM Customers;


-- =========================================
-- QUERY 13: REMOVE EXTRA SPACES
-- =========================================

SELECT
    CustomerID,
    Email,
    TRIM(Email) AS CleanEmail
FROM Customers;


-- =========================================
-- QUERY 14: RUNNING TOTAL OF ORDERS
-- =========================================

SELECT
    OrderID,
    OrderDate,
    TotalAmount,
    SUM(TotalAmount) OVER (
        ORDER BY OrderDate, OrderID
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS RunningTotal
FROM Orders;


-- =========================================
-- QUERY 15: RANK FUNCTION
-- Rank orders by amount from highest to lowest
-- =========================================

SELECT
    OrderID,
    TotalAmount,
    RANK() OVER (
        ORDER BY TotalAmount DESC
    ) AS OrderRank
FROM Orders;


-- =========================================
-- QUERY 16: DISCOUNT ON TOTAL AMOUNT
-- =========================================

SELECT
    OrderID,
    TotalAmount,
    CASE
        WHEN TotalAmount > 1000 THEN '10% Discount'
        WHEN TotalAmount > 500 THEN '5% Discount'
        ELSE 'No Discount'
    END AS Discount
FROM Orders;


-- =========================================
-- QUERY 17: EMPLOYEE SALARY CATEGORY
-- Assumed thresholds:
-- High: above 55000
-- Medium: 45000 to 55000
-- Low: below 45000
-- =========================================

SELECT
    EmployeeID,
    FirstName,
    Salary,
    CASE
        WHEN Salary > 55000 THEN 'High'
        WHEN Salary >= 45000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;
