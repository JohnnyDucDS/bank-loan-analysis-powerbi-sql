SHOW GLOBAL VARIABLES LIKE 'local_infile';

SET GLOBAL local_infile = ON;

SHOW GLOBAL VARIABLES LIKE 'local_infile';

SET GLOBAL local_infile = OFF;

LOAD DATA LOCAL INFILE "D:/data/bank_loan project/financial_loan.csv"
INTO TABLE financial_loan
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SET SQL_SAFE_UPDATES = 1;

