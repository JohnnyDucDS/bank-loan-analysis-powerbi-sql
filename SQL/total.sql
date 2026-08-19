-- Q1 
SELECT COUNT(ID) AS Good_Loan FROM financial_loan
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';

-- Q2
-- C1 
SELECT ROUND((dec_count - nov_count) / nov_count*100, 2) AS percentage
FROM
( SELECT
	SUM(CASE WHEN MONTH(issue_date) = 12 THEN loan_amount ELSE 0 END) AS dec_count,
    SUM(CASE WHEN MONTH(issue_date) = 11 THEN loan_amount ELSE 0 END) AS nov_count
    FROM financial_loan
) AS MoM; 

-- C2
SELECT ROUND(
    (
        SUM(CASE WHEN MONTH(issue_date) = 12 THEN loan_amount ELSE 0 END)
        -
        SUM(CASE WHEN MONTH(issue_date) = 11 THEN loan_amount ELSE 0 END)
    )
    / SUM(CASE WHEN MONTH(issue_date) = 11 THEN loan_amount ELSE 0 END)
    * 100,
2
) AS percentage_change
FROM financial_loan;


-- Q3
SELECT SUM(total_payment) AS Total_Amount_received FROM financial_loan
WHERE MONTH(issue_date) = 12;

-- MoM
SELECT ROUND(
	(
    SUM(CASE WHEN MONTH(issue_date)=12 THEN total_payment ELSE 0 END) -
    SUM(CASE WHEN MONTH(issue_date)=11 THEN total_payment ELSE 0 END)
    ) / SUM(CASE WHEN MONTH(issue_date)=11 THEN total_payment ELSE 0 END) *100
    ) AS percentage
FROM financial_loan;

-- Q4
SELECT ROUND(AVG(int_rate),4)*100 AS Avg_Int_Rate_12 FROM financial_loan
WHERE MONTH(issue_date) = 12;
SELECT ROUND(AVG(int_rate),4)*100 AS Avg_Int_Rate_11 FROM financial_loan
WHERE MONTH(issue_date) = 11;

-- Q5 
SELECT ROUND(AVG(dti)*100, 2) AS MTD_Avg_DTI_12 FROM financial_loan
WHERE MONTH(issue_date) = 12;
SELECT ROUND(AVG(dti)*100, 2) AS MTD_Avg_DTI_11 FROM financial_loan
WHERE MONTH(issue_date) = 11;


    