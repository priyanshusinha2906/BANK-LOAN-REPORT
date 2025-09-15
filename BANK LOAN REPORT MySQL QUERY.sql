CREATE DATABASE BANK_LOAN_DB;
USE BANK_LOAN_DB;
CREATE TABLE BANK_LOAN
( id INT PRIMARY KEY ,
	address_state VARCHAR(200),
	application_type VARCHAR(50),
	emp_length VARCHAR(200),
	emp_title VARCHAR(200) ,
	grade VARCHAR(10),
	home_ownership VARCHAR(50),
	issue_date DATE ,
	last_credit_pull_date DATE,
	last_payment_date DATE,
	loan_status VARCHAR(50),
	next_payment_date DATE ,
	member_id INT ,
	purpose VARCHAR(50),
	sub_grade VARCHAR(50),
	term VARCHAR(50),
	verification_status VARCHAR(100),
	annual_income INT ,
	dti FLOAT,
	installment FLOAT,
	int_rate FLOAT,
	loan_amount INT,
	total_acc INT,
	total_payment int
    );


-- LOAD DATA FROM CSV FILE BANK LOAN REPORT


SELECT * FROM BANK_LOAN;


-- Total Loan Applications

SELECT COUNT(ID) AS Total_Loan_Applications FROM BANK_LOAN;

-- Month-to-Date (MTD) Loan Applications

SELECT COUNT(ID) AS Total_Loan_Applications FROM BANK_LOAN
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2024;

-- changes Month-over-Month (MoM).

SELECT COUNT(ID) AS Total_Loan_Applications FROM BANK_LOAN
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2024;

-- Total Funded Amount

SELECT * FROM BANK_LOAN;

SELECT SUM(LOAN_AMOUNT) AS Total_Funded_Amount FROM BANK_LOAN;

-- MTD Total Funded Amount 

SELECT SUM(LOAN_AMOUNT) AS MTD_Total_Funded_Amount FROM BANK_LOAN
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2024;

-- PMTD TOTAL FUNDED AMOUNT

SELECT SUM(LOAN_AMOUNT) AS MTD_Total_Funded_Amount FROM BANK_LOAN
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2024;

-- Total Amount Received

SELECT SUM(total_payment) AS Total_Amount_Received FROM BANK_LOAN;

-- Month-to-Date (MTD) Total Amount Received 

SELECT SUM(total_payment) AS MTD_Total_Amount_Received FROM BANK_LOAN
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2024;

-- PRIVIOUS MONTH TO DATE

SELECT SUM(total_payment) AS PMTD_Total_Amount_Received FROM BANK_LOAN 
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2024;

-- Average Interest Rate

SELECT * FROM BANK_LOAN;

SELECT AVG(int_rate) AS Average_Interest_Rate FROM BANK_LOAN;

 -- Average Interest Rate IN PERCENTAGE
 
 SELECT AVG(int_rate) * 100 AS Average_Interest_Rate FROM BANK_LOAN;
 
  -- Average Interest Rate IN PERCENTAGE in ROUND
  
  SELECT ROUND(AVG(int_rate) , 5) * 100 AS Average_Interest_Rate FROM BANK_LOAN;
  
  -- MTD Average Interest Rate
  
  SELECT ROUND(AVG(int_rate) , 5) * 100 AS Average_Interest_Rate FROM BANK_LOAN
  WHERE MONTH(issue_date) = 12 AND YEAR(issue_Date) = 2024;
  
  -- PMTD Average Interest Rate
  
  SELECT ROUND(AVG(int_rate) , 5) * 100 AS Average_Interest_Rate FROM BANK_LOAN
  WHERE MONTH(issue_date) = 11 AND YEAR(issue_Date) = 2024;
  
  
 -- Average Debt-to-Income Ratio (DTI)

SELECT AVG(dti) AS Average_Debt_to_Income_Ratio FROM BANK_LOAN;

-- Average Debt-to-Income Ratio (DTI) IN PERCENTAGE ROUND FIG.

SELECT ROUND(AVG(dti) , 5) * 100 AS Average_Debt_to_Income_Ratio FROM BANK_LOAN;

-- MTD Average Debt-to-Income Ratio (DTI)

SELECT ROUND(AVG(dti) , 5) * 100 AS MTD_Average_Debt_to_Income_Ratio FROM BANK_LOAN
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2024;

-- PMTD Average Debt-to-Income Ratio (DTI)

SELECT ROUND(AVG(dti) , 5) * 100 AS PMTD_Average_Debt_to_Income_Ratio FROM BANK_LOAN
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2024;


-- Good Loan vs Bad Loan KPI’s

SELECT DISTINCT loan_status FROM BANK_LOAN;

-- Good Loan Application Percentage

SELECT 
(COUNT(CASE WHEN loan_status = 'Fully Paid' OR loan_status = 'current' THEN id END ) * 100) / COUNT(id) AS Good_Loan_Application_Percentage 
FROM BANK_LOAN;

-- FULLY PAID 

SELECT 
(COUNT(CASE WHEN loan_status = 'Fully Paid' THEN id END ) * 100) / COUNT(id) AS Good_Loan_Application_Percentage 
FROM BANK_LOAN;

-- CURRENT LOAN

SELECT 
(COUNT(CASE WHEN  loan_status = 'current' THEN id END ) * 100) / COUNT(id) AS Good_Loan_Application_Percentage 
FROM BANK_LOAN;

-- Bad Loan Application Percentage

SELECT 
(COUNT(CASE WHEN loan_status = 'Charged Off'  THEN id END ) * 100) / COUNT(id) AS Bad_Loan_Application_Percentage 
FROM BANK_LOAN;

-- Good Loan Applications

SELECT COUNT(id) AS Good_Loan_Applications FROM BANK_LOAN 
WHERE loan_status = 'Fully Paid' OR loan_status = 'current' ;

-- Good Loan Applications (FULLY PAID) 

SELECT COUNT(id) AS Good_Loan_Applications_Fully_Paid FROM BANK_LOAN 
WHERE loan_status = 'Fully Paid' ;

-- Good Loan Applications (CURRENT)

SELECT COUNT(id) AS Good_Loan_Applications_Current FROM BANK_LOAN 
WHERE loan_status = 'current' ;

-- Bad Loan Applications

SELECT COUNT(id) AS Bad_Loan_Applications FROM BANK_LOAN 
WHERE loan_status = 'Charged Off' ;


-- Good Loan Funded Amount

SELECT SUM(loan_amount) AS Good_Loan_Funded_Amount FROM BANK_LOAN 
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';

-- Good Loan Funded Amount FULLY PAID

SELECT SUM(loan_amount) AS Good_Loan_Funded_Amount_fully_paid FROM BANK_LOAN 
WHERE loan_status = 'Fully Paid';

-- Good Loan Funded Amount CURRENT 

SELECT SUM(loan_amount) AS Good_Loan_Funded_Amount_Current FROM BANK_LOAN 
WHERE loan_status = 'Current';

-- Bad Loan Funded Amount

SELECT SUM(loan_amount) AS Bad_Loan_Funded_Amount FROM BANK_LOAN 
WHERE loan_status = 'Charged Off';



-- Good Loan Total Received Amount

SELECT SUM(total_payment) AS Good_Loan_Total_Received_Amount FROM BANK_LOAN 
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';

-- Good Loan Total Received Amount FULLY PAID

SELECT SUM(total_payment) AS Good_Loan_Total_Received_Amount_fully_paid FROM BANK_LOAN 
WHERE loan_status = 'Fully Paid' ;

-- Good Loan Total Received Amount current

SELECT SUM(total_payment) AS Good_Loan_Total_Received_Amount_Current FROM BANK_LOAN 
WHERE  loan_status = 'Current';


-- Bad Loan Total Received Amount

SELECT SUM(total_payment) AS Bad_Loan_Total_Received_Amount FROM BANK_LOAN 
WHERE  loan_status = 'Charged Off';

-- GRID VIEW

SELECT 
    loan_status,
    COUNT(id) AS Loan_Count,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received,
    AVG(int_rate * 100) AS Interest_Rate,
    AVG(dti * 100) AS Average_DTI
FROM BANK_LOAN
GROUP BY loan_status ;




SELECT 
	loan_status, 
    SUM(loan_amount) AS MTD_Total_Funded_Amount,
	SUM(total_payment) AS MTD_Total_Amount_Received 
FROM bank_loan
WHERE MONTH(issue_date) = 12 
GROUP BY loan_status;



SELECT 
	loan_status, 
    SUM(loan_amount) AS MTD_Total_Funded_Amount,
	SUM(total_payment) AS MTD_Total_Amount_Received ,
    SUM(total_payment) - SUM(loan_amount) AS Profit_or_Loss
FROM bank_loan
GROUP BY loan_status;


SELECT
    loan_status,
    SUM(loan_amount)                       AS Total_Funded_Amount,
    SUM(total_payment)                     AS Total_Amount_Received,
    SUM(total_payment) - SUM(loan_amount)  AS Profit_or_Loss,
     (  (SUM(total_payment) - SUM(loan_amount)) / NULLIF(SUM(loan_amount), 0) * 100 ) AS Profit_or_Loss_Percentage
FROM bank_loan
GROUP BY loan_status;


-- MONTH

SELECT 
    MONTH(issue_date) AS Month_Number, 
    MONTHNAME(issue_date) AS Month_Name, 
    COUNT(id) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM bank_loan
GROUP BY MONTH(issue_date), MONTHNAME(issue_date)
ORDER BY MONTH(issue_date);


-- STATE

SELECT 
	address_state AS State, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM bank_loan
GROUP BY address_state
ORDER BY address_state;

-- IN ORDER TOTAL FUNDED AMOUNT MAXIMUM

SELECT 
	address_state AS State, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM bank_loan
GROUP BY address_state
ORDER BY SUM(loan_amount) DESC;


-- IN ORDER TOTAL LOAN APPLICATION


SELECT 
	address_state AS State, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM bank_loan
GROUP BY address_state
ORDER BY COUNT(id) DESC;

-- TERM

SELECT 
	term AS Term, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM bank_loan
GROUP BY term
ORDER BY term;


-- EMPLOYEE LENGTH

SELECT 
	emp_length AS Employee_Length, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM bank_loan
GROUP BY emp_length
ORDER BY emp_length;


-- PURPOSE

SELECT 
	purpose AS PURPOSE, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM bank_loan
GROUP BY purpose
ORDER BY purpose;


-- HOME OWNERSHIP

SELECT 
	home_ownership AS Home_Ownership, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM bank_loan
GROUP BY home_ownership
ORDER BY home_ownership
