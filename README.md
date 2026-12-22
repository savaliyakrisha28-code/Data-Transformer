 <div align="center">

# 🗄️ DataTransformer

### Transform Raw Data into Meaningful Insights with SQL

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-F29111?style=for-the-badge)
![Queries](https://img.shields.io/badge/Queries-17-success?style=for-the-badge)
![Tables](https://img.shields.io/badge/Tables-3-blueviolet?style=for-the-badge)
![Records](https://img.shields.io/badge/Records-24-orange?style=for-the-badge)

*A hands-on MySQL project exploring joins, subqueries, date functions, string functions, window functions, and conditional logic.*

</div>

---

## 📑 Table of Contents

- Overview
- Tech Stack
- Project Structure
- Database Design
- Sample Data
- SQL Queries Covered
- Sample Output
- Getting Started
- Key Learnings
- Author

---

## ✨ Overview

**DataTransformer** is a beginner-friendly SQL project built using MySQL 8.0. It demonstrates how relational data can be organized, queried, transformed, and analyzed using SQL.

The project includes:

1. Creating the `DataTransformer` database.
2. Creating three tables: `Customers`, `Orders`, and `Employees`.
3. Inserting 8 sample records into each table.
4. Executing 17 SQL queries to practice different SQL concepts.
5. Analyzing customer orders and employee salaries.

---

## 🧰 Tech Stack

| Technology | Purpose |
|---|---|
| MySQL 8.0 | Database management |
| SQL | Data querying and transformation |
| MySQL Command Line | Executing SQL scripts |
| GitHub | Project documentation and portfolio |

---

## 📁 Project Structure

```text
DataTransformer/
│
├── main.sql       # Database, tables, sample data and queries
├── Output.txt     # SQL execution output
└── README.md      # Project documentation
```

### 🧱 Inside the SQL Script

```text
DataTransformer
│
├── Database Setup
│   ├── DROP DATABASE
│   ├── CREATE DATABASE
│   └── USE DATABASE
│
├── Tables and Sample Data
│   ├── Customers  (8 records)
│   ├── Orders     (8 records)
│   └── Employees  (8 records)
│
└── 17 SQL Queries
    ├── Queries 1–4    Joins
    ├── Queries 5–6    Subqueries
    ├── Queries 7–9    Date Functions
    ├── Queries 10–13  String Functions
    ├── Queries 14–15  Window Functions
    └── Queries 16–17  CASE Statements
```

---

## 🗺️ Database Design

The project contains three tables.

### 👥 Customers

| Column | Data Type | Key |
|---|---|---|
| CustomerID | INT | Primary Key |
| FirstName | VARCHAR(50) | |
| LastName | VARCHAR(50) | |
| Email | VARCHAR(100) | |
| RegistrationDate | DATE | |

### 🛒 Orders

| Column | Data Type | Key |
|---|---|---|
| OrderID | INT | Primary Key |
| CustomerID | INT | Foreign Key |
| OrderDate | DATE | |
| TotalAmount | DECIMAL(10,2) | |

### 💼 Employees

| Column | Data Type | Key |
|---|---|---|
| EmployeeID | INT | Primary Key |
| FirstName | VARCHAR(50) | |
| LastName | VARCHAR(50) | |
| Department | VARCHAR(50) | |
| HireDate | DATE | |
| Salary | DECIMAL(10,2) | |

**Table relationship:** One customer can have multiple orders through `CustomerID`. The `Employees` table is independent.

---

## 📊 Sample Data

| Table | Records |
|---|---:|
| Customers | 8 |
| Orders | 8 |
| Employees | 8 |
| **Total** | **24** |

### Sample Customers

- John Doe
- Jane Smith
- Aarav Patel
- Priya Shah
- Rahul Mehta
- Neha Joshi
- Karan Desai
- Mira Trivedi

### Sample Employees

- Mark Johnson
- Susan Lee
- Rohan Sharma
- Meera Patel
- Arjun Desai
- Kavya Shah
- Nirav Joshi
- Isha Mehta

---

## 🔍 SQL Queries Covered

| Query | Topic | Concept |
|---:|---|---|
| 1 | INNER JOIN | Matching customers and orders |
| 2 | LEFT JOIN | All customers, including those without orders |
| 3 | RIGHT JOIN | All orders and matching customers |
| 4 | FULL OUTER JOIN | Combining LEFT JOIN and RIGHT JOIN results |
| 5 | Subquery | Customers associated with above-average orders |
| 6 | Subquery | Employees earning above-average salary |
| 7 | Date Functions | Extracting year and month |
| 8 | DATEDIFF() | Calculating date differences |
| 9 | DATE_FORMAT() | Formatting dates |
| 10 | CONCAT() | Combining first and last names |
| 11 | REPLACE() | Replacing text in strings |
| 12 | UPPER() / LOWER() | Changing text case |
| 13 | TRIM() | Removing leading and trailing spaces |
| 14 | Window Function | Calculating a running total |
| 15 | RANK() | Ranking orders by amount |
| 16 | CASE | Categorizing order discounts |
| 17 | CASE | Categorizing employee salaries |

---

## 📤 Sample Output

### 🧮 Query 14: Running Total

The running total calculates cumulative order amounts.

| OrderID | TotalAmount | RunningTotal |
|---:|---:|---:|
| 101 | 150.50 | 150.50 |
| 102 | 200.75 | 351.25 |
| 103 | 1200.00 | 1551.25 |
| 104 | 450.75 | 2002.00 |
| 105 | 1750.00 | 3752.00 |
| 106 | 650.00 | 4402.00 |
| 107 | 2200.00 | 6602.00 |
| 108 | 950.00 | 7552.00 |

**Final running total: 7,552.00**

### 🏆 Query 15: Ranking Orders

Orders are ranked from highest to lowest amount.

| OrderID | TotalAmount | OrderRank |
|---:|---:|---:|
| 107 | 2200.00 | 1 |
| 105 | 1750.00 | 2 |
| 103 | 1200.00 | 3 |
| 108 | 950.00 | 4 |
| 106 | 650.00 | 5 |
| 104 | 450.75 | 6 |
| 102 | 200.75 | 7 |
| 101 | 150.50 | 8 |

*Note: These examples reflect the current 8-order dataset and order sequence used in this README.*

---

## 🚀 Getting Started

### 1. Install MySQL

Install MySQL 8.0 or later.

### 2. Download or Clone the Project

```bash
git clone <your-repository-url>
cd DataTransformer
```

### 3. Run the SQL Script

Open MySQL Command Line Client and execute:

```sql
source E:/Data_Transformer/main.sql;
```

Alternatively, open `main.sql` in MySQL Workbench and execute the script.

### 4. Review the Output

 Explore the result grids for each query, or check Output.txt for the saved output 🎉

> ⚠️ **Important:** The script starts by dropping the existing `DataTransformer` database if it exists. Back up any important data before running it.

---

## 🎯 Key Learnings

- Creating databases and relational tables.
- Understanding primary keys and foreign keys.
- Using INNER, LEFT, RIGHT, and simulated FULL OUTER JOINs.
- Writing nested subqueries.
- Working with SQL date and string functions.
- Cleaning and transforming text data.
- Calculating running totals with window functions.
- Ranking records using `RANK()`.
- Applying conditional logic using `CASE`.
- Analyzing orders and employee salary data.

---

## 👩‍💻 Author

<div align="center">

### **Krisha Savaliya**

*SQL Learner | Aspiring Data Analyst*

Built with MySQL to practice database querying and data analysis.

⭐ Thanks for checking out my project!

**Happy Querying! 🚀**

</div>
