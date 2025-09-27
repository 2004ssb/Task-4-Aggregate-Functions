# CompanyDB – SQL Practice (Tasks 1–4)

Objective
Build and work with a sample **Company Employee Management** database to learn:
* **Database creation & schema design** (DDL)
* **Data manipulation** – insert, update, delete, handle NULLs (DML)
* **Data retrieval** – filtering, sorting, limiting output
* **Data summarisation** – aggregate functions and grouping

---

Tools
MySQL Workbench / DB Browser for SQLite / DB Fiddle  
*(any standard SQL environment works)*

---

## 📜 SQL Script Overview

### 1️⃣ Database Creation and Schema Design
```sql
CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE Employee(
  ID INT PRIMARY KEY,
  Name VARCHAR(100),
  Address VARCHAR(300),
  Age INT,
  Salary DECIMAL(10,2),
  Designation VARCHAR(100)
);

Key Concepts Practised

DDL – CREATE DATABASE, CREATE TABLE
DML – INSERT, UPDATE, DELETE, handling NULL and DEFAULT
Filtering & Projection – SELECT *, specific columns, WHERE, AND, OR, LIKE, BETWEEN
Sorting & Limiting – ORDER BY, LIMIT
Aggregate Functions – COUNT, SUM, AVG, MIN, MAX
Grouping – GROUP BY with aggregates
Aliasing – renaming columns for readable output


Outcome

This end-to-end exercise shows how to:
Design and create a relational database,
Insert, update and delete records while handling NULLs,
Retrieve and filter data,
Summarise information using aggregate functions and grouping.
It provides a complete learning example of core SQL operations from schema design to data analysis.