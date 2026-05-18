CREATE DATABASE banking_fraud_detection;
USE banking_fraud_detection;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    account_type VARCHAR(30)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    customer_id INT,
    transaction_date DATETIME,
    amount DECIMAL(10,2),
    transaction_type VARCHAR(30),
    location VARCHAR(50),
    status VARCHAR(20),
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

CREATE TABLE login_activity (
    login_id INT PRIMARY KEY,
    customer_id INT,
    login_time DATETIME,
    ip_address VARCHAR(50),
    login_status VARCHAR(20),
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);
INSERT INTO customers VALUES
(1,'Rahul Sharma','Mumbai','Savings'),
(2,'Priya Verma','Delhi','Current'),
(3,'Arjun Rao','Hyderabad','Savings');

INSERT INTO transactions VALUES
(101,1,'2026-05-01 10:30:00',5000,'Online','Mumbai','Success'),
(102,1,'2026-05-01 10:35:00',90000,'Online','Russia','Success'),
(103,2,'2026-05-01 11:00:00',2000,'ATM','Delhi','Success'),
(104,3,'2026-05-01 12:00:00',150000,'Online','Unknown','Failed');

INSERT INTO login_activity VALUES
(1,1,'2026-05-01 09:00:00','192.168.1.1','Success'),
(2,1,'2026-05-01 09:10:00','185.23.11.4','Failed'),
(3,1,'2026-05-01 09:12:00','185.23.11.4','Failed'),
(4,1,'2026-05-01 09:15:00','185.23.11.4','Failed');
SELECT *FROM transactions WHERE amount > 50000;
SELECT *FROM transactions WHERE location IN ('Russia','Unknown');
SELECT customer_id, COUNT(*) AS failed_attempts FROM login_activity WHERE login_status='Failed' GROUP BY customer_id HAVING COUNT(*) >= 3;
SELECT c.customer_name,t.amount,t.location FROM customers c JOIN transactions t ON c.customer_id = t.customer_id WHERE t.amount > 50000 OR t.location='Russia';
CREATE VIEW suspicious_transactions AS SELECT *FROM transactions WHERE amount > 50000;
SELECT transaction_date,COUNT(*) AS suspicious_transactions FROM transactions WHERE amount > 50000 GROUP BY transaction_date;
SELECT c.customer_name,SUM(t.amount) AS total_amount FROM customers c JOIN transactions t ON c.customer_id = t.customer_id GROUP BY c.customer_name ORDER BY total_amount DESC;