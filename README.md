# Banking Fraud Detection System using SQL

## Project Overview
The Banking Fraud Detection System is a SQL-based database project designed to identify suspicious banking activities and fraudulent transactions. The system analyzes transaction records, login activities, and customer behavior patterns to detect unusual financial activities such as high-value transactions, multiple failed login attempts, and transactions from suspicious locations.

This project demonstrates the practical use of SQL in real-world banking and cybersecurity applications. It focuses on database design, fraud analytics, query optimization, and data analysis using relational database concepts.

---

## Objectives
- Detect suspicious banking transactions
- Identify unusual customer activities
- Monitor failed login attempts
- Generate fraud analysis reports
- Improve banking transaction security through SQL analytics

---

## Technologies Used
- MySQL
- MySQL Workbench
- SQL
- GitHub

---

## Database Schema

### 1. Customers Table
Stores customer details.

| Column Name | Data Type |
|---|---|
| customer_id | INT |
| customer_name | VARCHAR |
| city | VARCHAR |
| account_type | VARCHAR |

---

### 2. Transactions Table
Stores transaction information.

| Column Name | Data Type |
|---|---|
| transaction_id | INT |
| customer_id | INT |
| transaction_date | DATETIME |
| amount | DECIMAL |
| transaction_type | VARCHAR |
| location | VARCHAR |
| status | VARCHAR |

---

### 3. Login Activity Table
Stores login attempt details.

| Column Name | Data Type |
|---|---|
| login_id | INT |
| customer_id | INT |
| login_time | DATETIME |
| ip_address | VARCHAR |
| login_status | VARCHAR |

---

# Features

## Fraud Detection Features
- High-value transaction detection
- Suspicious location tracking
- Multiple failed login detection
- Unusual customer activity analysis
- Fraud alert generation using triggers

---

# SQL Concepts Used
- Joins
- Aggregate Functions
- GROUP BY
- HAVING Clause
- Subqueries
- Views
- Triggers
- Foreign Keys
- Constraints

---

# SQL Queries

## Detect High-Value Transactions

```sql
SELECT *
FROM transactions
WHERE amount > 50000;
