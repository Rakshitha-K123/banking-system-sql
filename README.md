# 🏦 Banking Management System (SQL Project)

## 📌 Project Overview

This project is a **Banking Management System** built using **MySQL Workbench**.
It simulates basic banking operations like managing customers, accounts, transactions, and money transfers.

---

## 🚀 Features

* 👤 Customer Management
* 🏦 Account Creation & Balance Tracking
* 💸 Deposit & Withdrawal Operations
* 🔁 Money Transfer Between Accounts
* ⚡ Automatic Transaction Logging using Triggers
* ⚙️ Stored Procedures for Business Logic
* 🔍 Fast Data Retrieval using Indexes

---

## 🛠️ Technologies Used

* MySQL
* SQL (DDL, DML, Joins, Triggers, Procedures, Transactions)
* MySQL Workbench

---

## 🗂️ Database Structure

### Tables:

* `customers` → Stores customer details
* `accounts` → Stores account information
* `transactions` → Stores transaction history
* `transfers` → Stores transfer records

---

## ⚙️ SQL Concepts Used

* ✅ CREATE, INSERT, SELECT, UPDATE
* ✅ Primary Key & Foreign Key
* ✅ JOIN Operations
* ✅ Stored Procedures
* ✅ Triggers
* ✅ Transactions (COMMIT / ROLLBACK)
* ✅ Views
* ✅ Indexing

---

## 🔥 Key Functionalities

### 💰 Deposit Money

* Implemented using stored procedure
* Automatically updates balance
* Records transaction

### 💵 Withdraw Money

* Checks sufficient balance
* Prevents overdrawing
* Logs transaction

### 🔁 Transfer Money

* Uses SQL Transactions
* Ensures safe money transfer
* Trigger automatically logs debit & credit

---

## ▶️ How to Run the Project

1. Open MySQL Workbench
2. Open the file:

   ```
   banking_system.sql
   ```
3. Run queries step-by-step
4. Use:

   ```
   CALL deposit_money(1, 5000);
   ```

   to test functionality

---

## 📊 Sample Queries

```sql
-- View all customers
SELECT * FROM customers;

-- View account details
SELECT * FROM accounts;

-- Join query
SELECT c.name, a.balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id;
```

---

## 🎯 Learning Outcomes

* Understanding relational database design
* Writing efficient SQL queries
* Using triggers for automation
* Implementing real-world banking logic
* Working with transactions and data integrity

---

## 📌 Future Improvements

* Add ATM simulation
* Integrate with Python (backend)
* Build frontend using React
* Add authentication system

---

## 👩‍💻 Author

Rakshitha K

---

## ⭐ If you like this project

Give it a ⭐ on GitHub!
