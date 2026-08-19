ALTER TABLE financial_loan
MODIFY issue_date VARCHAR(20),
MODIFY last_credit_pull_date VARCHAR(20),
MODIFY last_payment_date VARCHAR(20),
MODIFY next_payment_date VARCHAR(20);

-- delete data when doing the cancelation of importing data
TRUNCATE TABLE financial_loan;

SELECT COUNT(*)
FROM financial_loan;


ALTER TABLE financial_loan
MODIFY id INT PRIMARY KEY,
MODIFY annual_income DECIMAL(15,2),
MODIFY dti DECIMAL(5,4),
MODIFY installment DECIMAL(10,2),
MODIFY int_rate DECIMAL(5,4),
MODIFY loan_amount DECIMAL(15,2),
MODIFY total_payment DECIMAL(15,2);


	-- modify date type
-- 1. clean '' first in case
UPDATE financial_loan
SET issue_date = NULL
WHERE TRIM(issue_date) = ' '; 

-- 2. creating new column to pass data 
ALTER TABLE financial_loan
ADD COLUMN issue_date_new DATE;

UPDATE financial_loan
SET issue_date_new = STR_TO_DATE(REPLACE(issue_date, '-', '/'), '%d/%m/%Y');

-- 3. checking before deleting old column
SELECT issue_date, issue_date_new 
FROM financial_loan
LIMIT 20;

-- 4. Deleting old column and rename the new one
ALTER TABLE financial_loan
DROP COLUMN issue_date;

ALTER TABLE financial_loan
CHANGE issue_date_new issue_date DATE;


-- the rest
-- 1
UPDATE financial_loan
SET last_credit_pull_date = NULL
WHERE TRIM(last_credit_pull_date) = '';

UPDATE financial_loan
SET last_payment_date = NULL
WHERE TRIM(last_payment_date) = '';

UPDATE financial_loan
SET next_payment_date = NULL
WHERE TRIM(next_payment_date) = '';

-- 2.
ALTER TABLE financial_loan
ADD COLUMN last_credit_pull_date_new DATE,
ADD COLUMN last_payment_date_new DATE,
ADD COLUMN next_payment_date_new DATE;

UPDATE financial_loan
SET
    last_credit_pull_date_new =
        STR_TO_DATE(TRIM(last_credit_pull_date), '%d-%m-%Y'),
    last_payment_date_new =
        STR_TO_DATE(TRIM(last_payment_date), '%d-%m-%Y'),
    next_payment_date_new =
        STR_TO_DATE(TRIM(next_payment_date), '%d-%m-%Y')
;

-- 3. checking
SELECT
    last_credit_pull_date,
    last_credit_pull_date_new,
    last_payment_date,
    last_payment_date_new,
    next_payment_date,
    next_payment_date_new
FROM financial_loan
LIMIT 20;

-- 4. 
ALTER TABLE financial_loan
DROP COLUMN last_credit_pull_date,
DROP COLUMN last_payment_date,
DROP COLUMN next_payment_date;

ALTER TABLE financial_loan
CHANGE last_credit_pull_date_new last_credit_pull_date DATE,
CHANGE last_payment_date_new last_payment_date DATE,
CHANGE next_payment_date_new next_payment_date DATE;

SELECT * FROM financial_loan
LIMIT 20;










