# Database-Management-Systems_Using-MYSQL 🗄️💾
Lab exercises and SQL scripts from Semester 3: Database Management Systems course at CHRIST (Deemed to be University).

## Project Description

This repository contains the complete **SQL lab exercises** completed for the  
**Database Management Systems (DBMS)** course during **Semester III** at  
**CHRIST (Deemed to be University)**.

The labs cover essential concepts of database creation, relational modeling, SQL querying, constraints, joins, views, functions, and nested queries.  
All files are written in **MySQL** (`.sql` format).

-----

## Lab Index

| File | Lab Topic | Key Concepts Practiced |
| :--- | :--- | :--- |
| **`LAB 1.sql`** | DDL Commands | Creating databases, tables, altering structure, renaming columns, dropping tables/databases. |
| **`LAB 2.sql`** | DML Commands | Inserting records, updating rows, deleting rows, simple select queries. |
| **`LAB 3.sql`** | Constraints | NOT NULL, PRIMARY KEY, FOREIGN KEY, UNIQUE, CHECK, DEFAULT, AUTO_INCREMENT; composite keys. |
| **`LAB 4.sql`** | DML + Filtering | WHERE, BETWEEN, IN, NOT IN, LIKE, IS NULL; updating and deleting with conditions. |
| **`LAB 5.sql`** | Aggregation & Grouping | GROUP BY, HAVING, ORDER BY, DISTINCT, LIMIT, real-time aggregation examples. |
| **`LAB 6.sql`** | Joins (Part 1) | INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN emulated using UNION. |
| **`LAB 7.sql`** | University Schema + Transactions | Multi-table creation, referential integrity, transactions (COMMIT/ROLLBACK), views, grouped analytics. |
| **`LAB 8.sql`** | Multi-domain Case Studies | Bookstore schema + Fitness App schema; LIKE queries, ordering, grouping, analytical reporting. |
| **`LAB 9 and 10.sql`** | Views + Functions + Nested Queries | Creating views, string/number/date functions on views, subqueries, multi-level filtering. |

-----

## How to Use This Repository

You can run any SQL file inside your MySQL environment.

### Prerequisites

- **MySQL Server** (8.x recommended)
- **MySQL Workbench** or any SQL client (DBeaver, VS Code extension, etc.)

### Steps to Run

1. **Clone the Repository**
    ```bash
    git clone https://github.com/Neekitasingh-Rajput/Database-Management-Systems_Using-MYSQL.git
    cd Database-Management-Systems_Using-MYSQL

    ```

2. Open any `.sql` file in MySQL Workbench.

3. Click **Run** to execute the script.

4. Many labs create and drop databases.  
   If needed, comment out the final `DROP DATABASE` lines.

-----

## Topics Covered (Summary)

- Database creation & schema design  
- Table creation and modification  
- Integrity constraints  
- Insertion, updates, and deletion  
- Selecting and filtering data  
- Aggregate functions (`SUM`, `AVG`, `MIN`, `MAX`, `COUNT`)  
- GROUP BY, HAVING, ORDER BY  
- Joins (Inner, Left, Right, Full)  
- Views (Virtual Tables)  
- String, numeric, and date functions  
- Nested & correlated subqueries  
- Transactions (COMMIT & ROLLBACK)  
- Real-world schema modeling (Healthcare, University, Library, Bookstore, Fitness)

-----

## Technologies Used

- **MySQL 8.x**
- **MySQL Workbench**
- **Relational Database Concepts**
- **DDL, DML, DCL, TCL Operations**

-----

## Author

**Neekitasingh Rajput**  
B.Sc. Data Science and Mathematics  
CHRIST (Deemed to be University), Bengaluru
