# Bank Loan Analysis – MySQL & Power BI

## Project Overview

This is a data analysis project where I used **MySQL and Power BI** to analyse a bank loan dataset.

The main goal was to understand the bank's lending performance, including loan applications, funded amounts, repayments, interest rates, borrower debt levels, and the difference between Good and Bad Loans.

I completed this project as part of my learning in data analytics. Besides building the dashboard, I also wanted to practise the full process from understanding the data and domain knowledge to preparing the data in SQL, checking calculations, and finally building an interactive Power BI report.

---

## Project Workflow

I followed this general process:

1. Understand the banking terminology and domain knowledge.
2. Review the dataset and identify the questions that need to be answered.
3. Import and prepare the data in MySQL.
4. Clean and convert data types where required.
5. Calculate the main KPIs using SQL.
6. Save the SQL results so I could use them to check my Power BI calculations.
7. Import the dataset into Power BI.
8. Create DAX measures and a Date table.
9. Build the dashboard based on the project requirements.
10. Add additional drill-through analysis for Good and Bad Loans.

---

## Tools Used

* **MySQL**
* **MySQL Workbench**
* **Power BI Desktop**
* **DAX**
* **Power Query**
* **Git & GitHub**
* **CSV**

---

## Data Preparation with MySQL

The original CSV required some preparation before analysis.

Some of the work I performed included:

* Checking column data types.
* Using `DECIMAL` for values where exact decimal storage was appropriate.
* Cleaning blank values.
* Converting date columns that were originally stored as text.
* Using `STR_TO_DATE()` to convert the original date format into MySQL `DATE` values.
* Creating temporary columns during date conversion.
* Comparing the converted values with the original data before replacing the old columns.

I also experienced a problem when using the MySQL Workbench Import Wizard because importing the dataset was extremely slow.

I later used:

```sql
LOAD DATA LOCAL INFILE
```

and connected to MySQL through the Windows command line with local file loading enabled.

This was one of the useful troubleshooting experiences I gained from the project.

---

## SQL Analysis

Before building the Power BI report, I calculated the main values in MySQL.

Some of the KPIs included:

* Total Loan Applications
* Total Funded Amount
* Total Amount Received
* Average Interest Rate
* Average DTI
* Month-to-Date (MTD) values
* Month-over-Month (MoM) changes
* Good Loan Applications
* Bad Loan Applications
* Good Loan Funded Amount
* Bad Loan Funded Amount

I used these SQL results as reference values when building the Power BI dashboard.

This helped me check that my DAX calculations and visuals were giving the expected results.

---

# Power BI Dashboard

The Power BI report contains four main areas of analysis.

## 1. Summary Dashboard

<img width="1527" height="895" alt="Summary" src="https://github.com/user-attachments/assets/d5e9e360-bde3-4ab5-9860-c3b2587e7fdb" />


The Summary page provides the main portfolio KPIs, including:

* Total Loan Applications
* Total Funded Amount
* Total Amount Received
* Average Interest Rate
* Average DTI
* MTD performance
* MoM changes
* Good Loan vs Bad Loan performance
* Loan Status summary

The dataset contains approximately **38.6K loan applications**, with around **86.2% classified as Good Loans** and **13.8% classified as Bad Loans** under the project definitions.

---

## 2. Overview Dashboard

<img width="1527" height="893" alt="Overview" src="https://github.com/user-attachments/assets/46634bcb-ba59-4507-a8b9-ea78b89b5de1" />


The Overview page allows lending activity to be explored from several different perspectives.

It includes analysis by:

* Month
* State
* Loan Term
* Employment Length
* Loan Purpose
* Home Ownership

I also used a measure selector so the user can switch between different metrics such as funded amount, applications, and amount received.

---

## 3. Details Dashboard

<img width="1530" height="894" alt="Details" src="https://github.com/user-attachments/assets/f0d60fae-a957-4c98-a30b-332604854ce6" />


The Details page provides a more detailed view of individual loan records.

This allows users to move from high-level KPIs and charts to the underlying loan information.

---

## 4. Good vs Bad Loan Drill-Through

### Bad Loan View

<img width="1527" height="893" alt="Bad loan - Drill through" src="https://github.com/user-attachments/assets/29b1eda7-c518-4fc6-a09e-a898d058471d" />


### Good Loan View

<img width="1528" height="898" alt="Good loan - Drill through" src="https://github.com/user-attachments/assets/56f89ce3-34c2-4234-93c9-5fceb6f0b32f" />


After learning about drill-through in Power BI, I added this page as an additional part of the project.

It allows users to investigate Good and Bad Loans separately and view:

* Individual loan records
* Loan applications by State
* Loan applications by Home Ownership
* Total Funded Amount
* Total Amount Received
* Average Interest Rate
* Average DTI

The page also responds to filters such as:

* State
* Grade
* Purpose

---

# Key Findings

The overall loan portfolio appears relatively healthy, with approximately **86.2% of loan applications classified as Good Loans**, compared with around **13.8% Bad Loans**.

Bad Loans still represent an important area to monitor. They account for around **5.3K applications** and approximately **$65.5M in funded amount**.

Bad Loans also show a higher average interest rate and slightly higher average DTI than Good Loans:

| Metric                | Good Loans | Bad Loans |
| --------------------- | ---------: | --------: |
| Average Interest Rate |      11.8% |     13.9% |
| Average DTI           |      13.2% |     14.0% |

Another point I noticed was the Month-over-Month change in loan applications. Bad Loan applications increased faster than Good Loan applications in the period displayed in the dashboard.

Although Bad Loans currently represent a smaller part of the overall portfolio, this suggests that their trend should continue to be monitored as lending activity grows.

---

# What I Learned

This project helped me understand that data analysis involves more than creating visualisations.

Some of the main things I practised were:

* Understanding new domain terminology before analysing data.
* Preparing and cleaning data in MySQL.
* Choosing appropriate SQL data types.
* Converting text values into date data types.
* Troubleshooting data-import problems.
* Writing SQL queries to calculate KPIs.
* Validating Power BI results against SQL results.
* Creating DAX measures.
* Using a Date table for time-based analysis.
* Calculating MTD and MoM values.
* Creating interactive Power BI visuals.
* Using slicers and dynamic measures.
* Creating a Power BI drill-through page.
* Using Git and GitHub to document and share a data project.

---

# Repository Structure

```text
bank-loan-analysis-powerbi-sql/
│
├── data/
│   └── financial_loan.csv
│   └── financial_loan.excel
├── docs/
│   ├── Bank_Loan_Domain_Knowledge.docx
│   ├── Bank_Loan_Terminologies.docx
│   ├── Bank_Loan_Problem_Statement.docx
│   └── SQL_DASHBOARD.docx
│
├── sql/
│   ├── dasboard_1.sql
│   ├── dashboard2.sql
│   ├── mysql_import_settings.sql
|    ├── mysql_modifying_datatype.sql
│   └── total.sql
│
├── powerbi/
│   └── bank_loan_report_usa.pbix
│
├── images/
│   ├── summary_dashboard.png
│   ├── overview_dashboard.png
│   ├── details_dashboard.png
│   ├── good_loan_drillthrough.png
│   └── bad_loan_drillthrough.png
│
└── README.md
```

---

# Project Source and Acknowledgement

This project was completed while following the **Bank Loan Report project from Data Tutorials**.

The original dataset, banking terminology, problem statement, KPI requirements, and main dashboard structure were provided through the tutorial.

Data Tutorials YouTube channel:

https://www.youtube.com/@datatutorials

For my portfolio, I rewrote the supporting documentation in my own words and used the project to practise MySQL, SQL analysis, DAX, Power BI, troubleshooting, data validation, and Git/GitHub.

I also added my own Good vs Bad Loan drill-through analysis page after learning how drill-through works in Power BI.
