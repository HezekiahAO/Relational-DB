-- Week 1 Assignment: Relational Database Design
-- Domain: Financial Services (Customers, Accounts, Transactions)
-- Database: PostgreSQL


-- Drop tables if they already exist (useful for re-running script during testing)
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS customers;


-- Table: customers
-- One customer can own many accounts (1:N relationship with accounts)

CREATE TABLE customers (   -- defines the customers table structure with columns for customer_id, full_name, email, age, occupation, and created_at
    customer_id     SERIAL PRIMARY KEY,
    full_name       VARCHAR(100) NOT NULL,
    email           VARCHAR(150) UNIQUE NOT NULL,
    age             INT CHECK (age >= 18),
    occupation      VARCHAR(100),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- Table: accounts
-- Each account belongs to exactly one customer (FK -> customers)
-- One account can have many transactions (1:N relationship with transactions)

CREATE TABLE accounts (
    account_id      SERIAL PRIMARY KEY,
    customer_id     INT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,  -- Foreign Key to customers
    account_type    VARCHAR(50) NOT NULL CHECK (account_type IN ('Checking', 'Savings', 'Credit')),
    balance         NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (balance >= 0),
    date_opened     DATE NOT NULL DEFAULT CURRENT_DATE
);


-- Table: transactions
-- Each transaction belongs to exactly one account (FK -> accounts)

CREATE TABLE transactions (
    transaction_id      SERIAL PRIMARY KEY,
    account_id          INT NOT NULL REFERENCES accounts(account_id) ON DELETE CASCADE,
    transaction_amount  NUMERIC(12,2) NOT NULL CHECK (transaction_amount > 0),
    transaction_type    VARCHAR(20) NOT NULL CHECK (transaction_type IN ('Credit', 'Debit')),
    channel             VARCHAR(20) CHECK (channel IN ('Online', 'ATM', 'Branch')),
    location            VARCHAR(100),
    transaction_date    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes to speed up common lookups (join columns)

CREATE INDEX idx_accounts_customer_id ON accounts(customer_id);
CREATE INDEX idx_transactions_account_id ON transactions(account_id);