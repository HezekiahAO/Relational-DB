-- NOTE: The source CSV is a single flat file of 2,512 transaction rows.
-- Each row already carries AccountID, CustomerAge, CustomerOccupation,
-- and AccountBalance, but has NO separate customer table and no
-- name/email fields. To build a proper relational schema:
--   1. Each unique AccountID was treated as one customer/account pair
--      (this dataset has no shared-ownership info between accounts).
--   2. Customer name/email were synthesized (the source has none) --
--      age and occupation are the REAL values from the CSV.
--   3. All amounts, types, channels, locations, and timestamps below
--      are copied directly from real rows in the CSV (16 accounts,
--      34 transactions -- a subset chosen to include several accounts
--      with multiple transactions, to clearly show the one-to-many
--      relationship).


-- Customers (16 records) -- age & occupation are real CSV values;
-- name/email are synthesized since the source data has none.

INSERT INTO customers (full_name, email, age, occupation) VALUES
('Alice Turner',     'alice.turner0@email.com',     70, 'Doctor'),
('John Mensah',      'john.mensah1@email.com',      68, 'Doctor'),
('Grace Owusu',      'grace.owusu2@email.com',      19, 'Student'),
('Kwame Asante',     'kwame.asante3@email.com',     26, 'Student'),
('Linda Boateng',    'linda.boateng4@email.com',    26, 'Student'),
('Michael Addo',     'michael.addo5@email.com',     18, 'Student'),
('Sarah Danso',      'sarah.danso6@email.com',      37, 'Doctor'),
('Daniel Ofori',     'daniel.ofori7@email.com',     67, 'Retired'),
('Patricia Nkrumah', 'patricia.nkrumah8@email.com', 51, 'Engineer'),
('Emmanuel Yeboah',  'emmanuel.yeboah9@email.com',  55, 'Doctor'),
('Nana Agyeman',     'nana.agyeman10@email.com',    64, 'Doctor'),
('Efua Sarpong',     'efua.sarpong11@email.com',    30, 'Engineer'),
('Alice Turner',     'alice.turner12@email.com',    23, 'Student'),
('John Mensah',      'john.mensah13@email.com',     29, 'Doctor'),
('Grace Owusu',      'grace.owusu14@email.com',     71, 'Retired'),
('Kwame Asante',     'kwame.asante15@email.com',    39, 'Engineer');


-- Accounts (16 records) -- balance is the real AccountBalance value
-- from that account's transaction row in the CSV (source AC00xxx id
-- noted in comments); account_type set to Checking since the CSV
-- doesn't distinguish account types (Channel is preserved instead,
-- on the transactions table).

INSERT INTO accounts (customer_id, account_type, balance, date_opened) VALUES
(1,  'Checking', 5112.21,  '2023-04-11'),  -- AC00128
(2,  'Checking', 13758.91, '2023-06-27'),  -- AC00455
(3,  'Checking', 1122.35,  '2023-07-10'),  -- AC00019
(4,  'Checking', 8569.06,  '2023-05-05'),  -- AC00070
(5,  'Checking', 7429.40,  '2023-10-16'),  -- AC00411
(6,  'Checking', 781.68,   '2023-04-03'),  -- AC00393
(7,  'Checking', 13316.71, '2023-02-15'),  -- AC00199
(8,  'Checking', 2796.24,  '2023-05-08'),  -- AC00069
(9,  'Checking', 9095.14,  '2023-03-21'),  -- AC00135
(10, 'Checking', 1021.88,  '2023-03-31'),  -- AC00385
(11, 'Checking', 1035.86,  '2023-05-03'),  -- AC00014 (4 transactions below)
(12, 'Checking', 8901.93,  '2023-01-24'),  -- AC00265 (4 transactions below)
(13, 'Checking', 991.69,   '2023-03-20'),  -- AC00363 (4 transactions below)
(14, 'Checking', 9823.64,  '2023-02-06'),  -- AC00291 (3 transactions below)
(15, 'Checking', 5750.89,  '2023-02-28'),  -- AC00002 (4 transactions below)
(16, 'Checking', 8974.93,  '2023-06-06');  -- AC00095 (4 transactions below)

-- Transactions (34 records) -- copied directly from real CSV rows.
-- account_id 4, 11, 12, 13, 14, 15, 16 each have multiple transactions,
-- demonstrating the one-to-many relationship with accounts.

INSERT INTO transactions (account_id, transaction_amount, transaction_type, channel, location, transaction_date) VALUES
(1,  14.09,   'Debit',  'ATM',    'San Diego',       '2023-04-11 16:29:14'),
(2,  376.24,  'Debit',  'ATM',    'Houston',         '2023-06-27 16:44:19'),
(3,  126.29,  'Debit',  'Online', 'Mesa',            '2023-07-10 18:16:08'),
(4,  184.50,  'Debit',  'Online', 'Raleigh',         '2023-05-05 16:32:11'),
(5,  13.45,   'Credit', 'Online', 'Atlanta',         '2023-10-16 17:51:24'),
(6,  92.15,   'Debit',  'ATM',    'Oklahoma City',   '2023-04-03 17:15:01'),
(7,  7.08,    'Credit', 'ATM',    'Seattle',         '2023-02-15 16:36:48'),
(8,  171.42,  'Credit', 'Branch', 'Indianapolis',    '2023-05-08 17:47:59'),
(9,  106.23,  'Credit', 'Branch', 'Detroit',         '2023-03-21 16:59:46'),
(10, 815.96,  'Debit',  'ATM',    'Nashville',       '2023-03-31 16:06:57'),
(11, 643.22,  'Debit',  'ATM',    'Atlanta',         '2023-05-03 17:04:32'),
(11, 121.91,  'Debit',  'Branch', 'Chicago',         '2023-06-26 18:39:52'),
(11, 427.00,  'Credit', 'Branch', 'Oklahoma City',   '2023-07-31 17:04:29'),
(11, 346.65,  'Debit',  'Online', 'Washington',      '2024-01-01 16:17:13'),
(4,  156.58,  'Debit',  'Branch', 'Portland',        '2023-09-18 16:03:10'),
(12, 383.37,  'Debit',  'Branch', 'Fort Worth',      '2023-01-24 17:23:56'),
(12, 444.89,  'Credit', 'Branch', 'Las Vegas',       '2023-09-11 16:27:39'),
(12, 215.94,  'Credit', 'Online', 'Virginia Beach',  '2023-06-05 16:06:43'),
(12, 1063.25, 'Credit', 'Online', 'Omaha',           '2023-01-17 16:48:10'),
(13, 214.83,  'Credit', 'ATM',    'Tucson',          '2023-03-20 18:12:30'),
(13, 3.30,    'Credit', 'Branch', 'Los Angeles',     '2023-03-27 16:42:16'),
(13, 434.58,  'Debit',  'ATM',    'Memphis',         '2023-09-06 16:28:38'),
(13, 643.38,  'Credit', 'Online', 'Detroit',         '2023-11-06 17:19:21'),
(14, 59.12,   'Debit',  'ATM',    'Baltimore',       '2023-02-06 16:24:24'),
(14, 36.57,   'Debit',  'ATM',    'Omaha',           '2023-08-07 16:49:34'),
(14, 146.51,  'Debit',  'ATM',    'Albuquerque',     '2023-01-25 17:12:17'),
(15, 59.32,   'Debit',  'Branch', 'Los Angeles',     '2023-02-28 16:36:58'),
(15, 516.47,  'Credit', 'ATM',    'Charlotte',       '2023-12-21 17:00:50'),
(15, 12.62,   'Debit',  'Branch', 'El Paso',         '2023-05-05 16:35:44'),
(15, 395.16,  'Debit',  'Online', 'Milwaukee',       '2023-07-24 16:14:05'),
(16, 52.20,   'Debit',  'Online', 'Atlanta',         '2023-06-06 18:54:15'),
(16, 68.19,   'Credit', 'Online', 'Fresno',          '2023-03-14 16:07:32'),
(16, 830.01,  'Credit', 'Online', 'Chicago',         '2023-07-21 16:43:59'),
(16, 28.63,   'Debit',  'Branch', 'San Diego',       '2023-08-21 17:08:50');