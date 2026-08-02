# Financial Services Relational Database — Week 1

## Dataset Used
**Source:** [Bank Transaction Dataset for Fraud Detection](https://www.kaggle.com/datasets/valakhorasani/bank-transaction-dataset-for-fraud-detection) by Vala Khorasani (Kaggle, Apache 2.0 license).

The original dataset is a single flat CSV of 2,512 transaction records (fields include `TransactionID`, `AccountID`, `TransactionAmount`, `TransactionDate`, `TransactionType`, `Channel`, `Location`, `CustomerAge`, `CustomerOccupation`, and others).

## PostgreSQL Version
PostgreSQL 15 (any version 13+ should work without modification). I used 18

## Database Design
Because the source data is flat (one row per transaction, with customer info repeated across rows), it was normalized into three related tables to eliminate data duplication and properly model the relationships:

- **customers** — one row per unique customer
- **accounts** — one row per bank account, linked to a customer (FK)
- **transactions** — one row per transaction, linked to an account (FK)

**Relationships:**
- One customer → many accounts (`customers.customer_id` → `accounts.customer_id`)
- One account → many transactions (`accounts.account_id` → `transactions.account_id`)

Both are one-to-many relationships, enforced with foreign keys and `ON DELETE CASCADE`. (Referential Integrity)

## Steps to Create the Database on local, i am using db-fiddle at the moment.

1. Create a new PostgreSQL database:
   ```sql
   CREATE DATABASE financial_services_db;
   ```
2. Connect to it:
   ```bash
   psql -d financial_services_db
   ```
3. Run the schema script to create the tables:
   ```bash
   psql -d financial_services_db -f sql/01_schema.sql
   ```
4. Run the seed script to populate sample data:
   ```bash
   psql -d financial_services_db -f sql/02_seed_data.sql
   ```
5. Verify the data loaded correctly:
   ```sql
   SELECT * FROM customers;
   SELECT * FROM accounts;
   SELECT * FROM transactions;
   ```

## Assumptions & Design Decisions
- The source CSV is a single flat file (2,512 transaction rows) with no separate customer or account table, and no customer name/email fields. To normalize it into a relational schema, each unique `AccountID` in the CSV was treated as one customer + one account.
- `CustomerAge` and `CustomerOccupation` in the seed data are the **real values** taken directly from the CSV rows. Customer name and email were synthesized, since the source data has no identity fields.
- `AccountType` (Checking/Savings/Credit) is not present in the source dataset; all seeded accounts use `Checking` as a placeholder. The dataset's real `Channel` field (Online/ATM/Branch) was preserved instead, on `transactions.channel`.
- All transaction amounts, types, channels, locations, and timestamps in `02_seed_data.sql` are copied directly from real rows in the downloaded CSV — not invented. A 16-account, 34-transaction subset was selected (rather than all 2,512 rows) to keep the seed script readable while still including several accounts with multiple transactions, to clearly demonstrate the one-to-many relationship.
- A `CHECK` constraint keeps `balance` non-negative and `transaction_amount` strictly positive, reflecting realistic banking rules.
- `ON DELETE CASCADE` was used on foreign keys so deleting a customer or account also removes their dependent accounts/transactions.

## Files in This Repository
```
sql/01_schema.sql      -- CREATE TABLE statements with PK/FK/constraints
sql/02_seed_data.sql   -- Sample INSERT statements
erd/erd.dbml           -- Entity relational Diagram
data/                  -- The raw Kaggle CSV
```


![Customer row](image.png)
![Account row](image-1.png)
![Transaction row](image-2.png)