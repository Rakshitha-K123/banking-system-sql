CREATE DATABASE banking_db;
USE banking_db;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(20),
    balance DECIMAL(12,2) DEFAULT 0,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    type VARCHAR(20), -- deposit / withdraw / transfer
    amount DECIMAL(10,2),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);


CREATE TABLE transfers (
    transfer_id INT AUTO_INCREMENT PRIMARY KEY,
    from_account INT,
    to_account INT,
    amount DECIMAL(10,2),
    transfer_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO customers (name, email, phone, city)
VALUES 
('Rahul', 'rahul@gmail.com', '9876543210', 'Delhi'),
('Anjali', 'anjali@gmail.com', '9123456780', 'Mumbai');

INSERT INTO accounts (customer_id, account_type, balance)
VALUES 
(1, 'Savings', 50000),
(2, 'Savings', 30000);


SELECT * FROM customers;
SELECT * FROM accounts;


-- Combine two tables
SELECT c.name, a.account_id, a.balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id;

-- A function you create in database

-- Instead of writing many queries again and again.



  -- depositing money
DELIMITER $$

CREATE PROCEDURE deposit_money(
    IN acc_id INT,
    IN amt DECIMAL(10,2)
)
BEGIN
    UPDATE accounts
    SET balance = balance + amt
    WHERE account_id = acc_id;

    INSERT INTO transactions(account_id, type, amount)
    VALUES (acc_id, 'deposit', amt);
END $$

DELIMITER ;

-- Adds ₹5000 to account 1
CALL deposit_money(1, 5000);


-- Withdraw Money
DELIMITER $$

CREATE PROCEDURE withdraw_money(
    IN acc_id INT,
    IN amt DECIMAL(10,2)
)
BEGIN
    DECLARE current_balance DECIMAL(10,2);

    SELECT balance INTO current_balance 
    FROM accounts 
    WHERE account_id = acc_id;

    IF current_balance >= amt THEN
        UPDATE accounts
        SET balance = balance - amt
        WHERE account_id = acc_id;

        INSERT INTO transactions(account_id, type, amount)
        VALUES (acc_id, 'withdraw', amt);
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient Balance';
    END IF;
END $$

DELIMITER ;

-- Simple Logic:
-- Get balance
-- Check if enough money
-- If yes → subtract
-- If no → show error


CALL withdraw_money(1, 5000);



-- Transaction

START TRANSACTION;

UPDATE accounts SET balance = balance - 5000 WHERE account_id = 1;
UPDATE accounts SET balance = balance + 5000 WHERE account_id = 2;

COMMIT;





-- Automatic action

-- 👉 Example:
-- “When transfer happens → record transaction automatically”

DELIMITER $$

CREATE TRIGGER after_transfer
AFTER INSERT ON transfers
FOR EACH ROW
BEGIN
    INSERT INTO transactions(account_id, type, amount)
    VALUES (NEW.from_account, 'transfer_debit', NEW.amount);
END $$

DELIMITER ;

SHOW TRIGGERS FROM banking_db;
SHOW CREATE TRIGGER after_transfer;
INSERT INTO transfers(from_account, to_account, amount)
VALUES (1, 2, 1000);
SELECT * FROM transactions;
SELECT COUNT(*) FROM transactions;

INSERT INTO transfers(from_account, to_account, amount)
VALUES (1, 2, 2000);
SELECT COUNT(*) FROM transactions;


-- Virtual table
-- Saves complex query

CREATE VIEW account_summary AS
SELECT a.account_id, c.name, a.balance
FROM accounts a
JOIN customers c ON a.customer_id = c.customer_id;
-- use views
SELECT * FROM account_summary;

-- Makes searching faster
CREATE INDEX idx_customer_name ON customers(name);
SHOW INDEX FROM customers;
SHOW INDEX FROM accounts;
SHOW INDEX FROM transactions;
