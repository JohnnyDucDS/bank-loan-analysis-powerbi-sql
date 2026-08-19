-- DASHBOARD 2
-- OVERVEW

SELECT * FROM financial_loan;

-- monthly trends by Issue date (line chart)
SELECT MONTH(issue_date) AS Month,
	monthname(issue_date) AS Month_Name,
	COUNT(id) AS Total_Loan_Application,
    SUM(loan_amount) AS Total_Funded,
    SUM(total_payment) AS Total_Received
FROM financial_loan
GROUP BY MONTH(issue_date), monthname(issue_date) ORDER BY MONTH(issue_date);

-- Regional Analysis by State (filled map)
SELECT
	address_state AS State,
	COUNT(id) AS Total_Loan_Application,
    SUM(loan_amount) AS Total_Funded,
    SUM(total_payment) AS Total_Received
FROM financial_loan
GROUP BY address_state ORDER BY Total_Funded DESC;

-- Loan Term Analysis (Donut Chart)
SELECT
	term,
	COUNT(id) AS Total_Loan_Application,
    SUM(loan_amount) AS Total_Funded,
    SUM(total_payment) AS Total_Received
FROM financial_loan
GROUP BY term;

-- Employee Length Analysis (Bar chart)
SELECT
	emp_length,
	COUNT(id) AS Total_Loan_Application,
    SUM(loan_amount) AS Total_Funded,
    SUM(total_payment) AS Total_Received
FROM financial_loan
GROUP BY emp_length
ORDER BY Total_Loan_Application DESC;

-- Loan Purpose (Bar chart)
SELECT
	purpose,
	COUNT(id) AS Total_Loan_Application,
    SUM(loan_amount) AS Total_Funded,
    SUM(total_payment) AS Total_Received
FROM financial_loan
GROUP BY purpose
ORDER BY Total_Loan_Application DESC;

-- Home ownership (Tree Map)
SELECT
	home_ownership,
	COUNT(id) AS Total_Loan_Application,
    SUM(loan_amount) AS Total_Funded,
    SUM(total_payment) AS Total_Received
FROM financial_loan
GROUP BY home_ownership
ORDER BY Total_Loan_Application DESC;