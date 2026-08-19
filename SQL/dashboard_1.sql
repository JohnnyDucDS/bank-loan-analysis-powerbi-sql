-- DASHBOARD 1
-- Good Bad Loan

-- Q1
-- total loan - 38576
SELECT COUNT(ID) AS Loan_Application From financial_loan;
-- good loan - 33243
SELECT COUNT(ID) AS Good_Loan FROM financial_loan
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';
-- bad loan - 5333
SELECT COUNT(ID) AS Bad_Loan FROM financial_loan
WHERE loan_status = 'Charged Off';

-- 1
SELECT
	COUNT(CASE WHEN loan_status = 'Fully Paid' OR loan_status = 'Current' THEN id END) -- no need ELSE cause it = NULL
    / COUNT(id) * 100 AS Good_Loan_perct
FROM financial_loan;
 -- 3 Good Loan Funded amount
 SELECT SUM(loan_amount) FROM financial_loan
 WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';
 
  -- 4 Good Loan Received amount
 SELECT SUM(total_payment) FROM financial_loan
 WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';
 
 
-- BAD LOAN
-- 1 
SELECT
	COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) -- no need ELSE cause it = NULL
    / COUNT(id) * 100 AS Bad_Loan_perct
FROM financial_loan;

-- 2  bad loan - 5333
SELECT COUNT(ID) AS Bad_Loan FROM financial_loan
WHERE loan_status = 'Charged Off';

-- 3 
 SELECT SUM(loan_amount) FROM financial_loan
 WHERE loan_status = 'Charged Off';
 
-- 4 Bad Loan Received amount
 SELECT SUM(total_payment) AS Bad_Loan_Funded_amount FROM financial_loan
 WHERE loan_status = 'Charged Off';
 
 -- LOAN STATUS GRID 
 SELECT loan_status, 
	COUNT(id) AS Loan_Application,
    SUM(loan_amount) AS Total_Funded,
    SUM(total_payment) AS Total_Received,
	AVG(int_rate*100) AS Interest_Rate,
    AVG(dti*100) AS DTI
FROM financial_loan GROUP BY loan_status;

-- MTD
SELECT loan_status, 
	SUM(loan_amount) AS MTD12_Total_Funded,
    SUM(total_payment) AS MTD12_Total_Received
FROM financial_loan WHERE MONTH(issue_date)=12
GROUP BY loan_status;
