CREATE database BankDB
--checking DATATYPES of all table--
sp_help Customers
sp_help Accounts
sp_help Branches
sp_help loans
sp_help Transactions
ALTER table Accounts 
ALTER COLUMN branch_id INT 

--1:Display all customers--
SELECT*
FROM Customers;

--2:Display only customer name and city.--
SELECT
	name,
	city
FROM Customers;

--3:Find customers from Mumbai.--
SELECT 
	name
FROM Customers
WHERE city='Mumbai';

--4:Display Current accounts only.--
SELECT *
	--account_type--
FROM Accounts
WHERE account_type='current';

--5:Display Savings accounts only.--
SELECT *
FROM Accounts
WHERE account_type='savings';

--6:Find Active loans.--
SELECT *
FROM loans
WHERE loan_status='Active';

--7:Find Closed loans.--
SELECT *
FROM loans
WHERE loan_status='closed';

--8:Display transactions greater than 10,000.--
SELECT *
FROM Transactions
WHERE amount>10000;

--9:Display customers who joined after 2018.--
SELECT *
FROM Customers
WHERE YEAR(join_date)>2018;

--10:Sort customers alphabetically.--
SELECT *
FROM Customers
ORDER BY name ASC;

--11:Find customers from Mumbai or Delhi.--
SELECT *
FROM Customers
WHERE city IN('Mumbai','Delhi');

--12:Find balances between 50,000 and 500,000.--
SELECT *
FROM Accounts
WHERE balance BETWEEN 50000 and 500000;

--13:Find loan amounts greater than 1 million.--
SELECT *
FROM loans
WHERE loan_amount>1000000;

--14:Display customers whose name starts with "A".--
SELECT *
FROM Customers
WHERE name LIKE 'A%' ;

--15:Display customers whose name ends with "K".--
SELECT * 
FROM Customers
WHERE name LIKE '%k' ;

--16:Display customers whose city contains "pur".--
SELECT *
FROM Customers
WHERE city LIKE '%pur%';

--17:Find Debit transactions only.--
SELECT *
FROM Transactions
WHERE transaction_type = 'Debit';

--18:Find Credit transactions only.--
SELECT *
FROM Transactions
WHERE transaction_type='Credit';

--19:Display accounts with NULL balance (if any).--
SELECT *
FROM Accounts 
WHERE balance is NULL;

--20:Display duplicate customer names.--
SELECT 
	name,
	COUNT(*) AS DuplicateName
FROM Customers 
group by name
HAVING COUNT(*)  > 1;

--21:Count total customers.--
SELECT 
	COUNT(customer_id) TotalCustomers
from Customers;

--22:Count total branches.--
SELECT
	COUNT(branch_id) AS TotalBranches
FROM Branches;

--23:Calculate total balance.--
SELECT 
	ROUND(SUM(balance),2)AS TotalBalance
FROM Accounts;

--24:Calculate average balance.--
SELECT 
	ROUND(AVG(balance),2)AS AverageBalance
FROM Accounts;

--25:Find maximum balance.--
SELECT 
	ROUND(MAX(balance),2)AS MaximumBalance
FROM Accounts;

--26:Find minimum balance.--
SELECT
    ROUND(MIN(balance),2) AS MinimiumBalance
FROM Accounts;

--27:Count Active loans.--
SELECT 
	count(loan_id) AS ActiveLoan
FROM loans
GROUP BY loan_status
HAVING loan_status='Active';

--28:Calculate average loan amount.--
SELECT
	ROUND(AVG(loan_amount),2)AS AverageLoan
FROM loans ;

--29:Calculate total Credit amount.--
SELECT
	ROUND(SUM(amount),2) AS TotalCreditAmount
FROM Transactions
GROUP BY transaction_type
HAVING transaction_type='Credit';

--30:Calculate total Debit amount.--
SELECT
	ROUND(SUM(amount),2) AS TotalDeditAmount
FROM Transactions
GROUP BY transaction_type
HAVING transaction_type='Debit';



--31:Customers by city.--
SELECT 
	city,
	 COUNT(customer_id) AS TotalCustomers
FROM Customers
GROUP BY city;

--32: Count Accounts by account type.--
SELECT 
	account_type,
	COUNT(account_id) AS Count
FROM Accounts
GROUP BY account_type;

--33: Balance by branch.--
SELECT 
	branch_id,
	ROUND(SUM(balance),2)AS TotalBranchBalance
FROM Accounts
GROUP BY branch_id
ORDER BY branch_id ASC;

--34:Loan amount by loan status.--
SELECT
	loan_status,
	ROUND(SUM(loan_amount),2) AS TotalLoanAmount
FROM loans
GROUP BY loan_status;

--35:Transactions by transaction type.--
SELECT
	transaction_type,
	ROUND(SUM(amount),2) AS TotalLoanAmount
FROM Transactions
GROUP BY transaction_type;

--36:Average balance by account type.--
SELECT
	account_type,
	ROUND(AVG(balance),2) AS AverageBalance
FROM Accounts
GROUP BY account_type;

--37:Maximum balance by branch.--
SELECT 
	branch_id,
	ROUND(MAX(balance),2)AS MaxBranchBalance
FROM Accounts
GROUP BY branch_id
ORDER BY branch_id ASC;

--38:Minimum balance by branch.--
SELECT 
	branch_id,
	ROUND(MIN(balance),2)AS MinBranchBalance
FROM Accounts
GROUP BY branch_id
ORDER BY branch_id ASC;

--39:Average interest rate by loan status.--
SELECT 
     loan_status,
	 ROUND(AVG(interest_rate),2)AS AverageInterstRate
FROM loans
GROUP BY loan_status
ORDER BY AverageInterstRate ;

--40:Branch with highest balance.--
SELECT TOP 1
	branch_id,
	ROUND(MAX(balance),2)AS HighestBranchBalance
FROM Accounts
GROUP BY branch_id
ORDER BY HighestBranchBalance desc;

--41:Display customer name with account details.--
SELECT 
     c.customer_id,
	 c.name,
	 a.account_id,
	 a.account_type,
	 a.balance,
	 a.branch_id
FROM Customers c
LEFT JOIN Accounts a
ON c.customer_id=a.customer_id
ORDER BY c.customer_id;

--42:Display customer name with loan details.--
SELECT
	c.customer_id,
	c.name,
	l.loan_id,
	l.loan_amount,
	l.interest_rate,
	l.loan_status
FROM Customers c
INNER JOIN loans l
ON c.customer_id=l.customer_id
ORDER BY c.customer_id;

--43:Display account with branch name.--
SELECT
     a.account_id,
	 a.account_type,
	 b.branch_id,
	 b.branch_name,
	 b.city
FROM Accounts a
LEFT JOIN Branches b
ON  a.branch_id = b.branch_id;

--44:Display transaction with customer name.--
SELECT
	 c.customer_id,
	 c.name,
	 t.transaction_id,
	 t.transaction_type,
	 t.amount,
	 t.transaction_date
FROM Customers c
left JOIN Accounts a
ON c.customer_id=a.customer_id
left JOIN Transactions t
ON a.account_id=t.account_id
ORDER BY c.customer_id;

--45:Display customer, branch, and balance.--
SELECT
	 c.customer_id,
	 c.name,
	 a.account_type,
	 a.balance,
	 b.branch_name,
	 b.city
FROM Customers c
LEFT JOIN Accounts a
ON c.customer_id=a.customer_id
LEFT JOIN Branches b
ON  a.branch_id= b.branch_id
ORDER BY c.customer_id;

--46:Display customers without loans.--
SELECT
     c.customer_id,
	 c.name, 
	 l.loan_status
FROM Customers c
LEFT JOIN loans l
ON c.customer_id=l.customer_id 
WHERE l.loan_id IS NULL;

--47:Display customers having both loan and account.--
SELECT 
	c.customer_id,
	c.name,
	a.account_id,
	a.account_type,
	ROUND(l.loan_amount,2)AS loan_Amount
FROM Customers c
INNER JOIN Accounts a
ON c.customer_id=a.customer_id
INNER JOIN loans l
ON a.customer_id=l.customer_id
ORDER BY c.customer_id;

--48:Display customers with multiple accounts.--
SELECT
	c.customer_id,
	c.name,
	COUNT(a.account_id)AS account_id
FROM Customers c
LEFT JOIN Accounts a
ON c.customer_id=a.customer_id
group by c.customer_id,c.name
HAVING COUNT(a.account_id)>1
ORDER BY c.customer_id;

--49:Display branch-wise customer count.--
SELECT 
	COUNT(DISTINCT(c.customer_id)) AS TotalCustomers,
	b.branch_name
FROM Customers c
LEFT JOIN Accounts a
ON c.customer_id=a.customer_id
LEFT JOIN Branches b
ON a.branch_id=b.branch_id
GROUP BY b.branch_name;

--50:Display customer total balance.--
SELECT 
     c.customer_id,
	 c.name,
    ROUND(SUM( a.balance),2) AS TotalBalance
FROM Customers c
LEFT JOIN Accounts a
ON c.customer_id=a.customer_id
GROUP BY    
	 c.customer_id,
	 c.name
ORDER BY  c.customer_id;
	
--51:Top 10 customers by balance.--
SELECT TOP 10
     c.customer_id,
	 c.name,
    ROUND(SUM( a.balance),2) AS TotalBalance
FROM Customers c
INNER JOIN Accounts a
ON c.customer_id=a.customer_id
GROUP BY    
	 c.customer_id,
	 c.name
ORDER BY TotalBalance DESC;

--52:Top 5 branches by total balance.--
SELECT TOP 5 
	 b.branch_name,
	 ROUND(SUM( a.balance),2) AS TotalBalance
FROM Branches b
LEFT JOIN Accounts a
ON  b.branch_id=  a.branch_id
GROUP BY 
	  b.branch_name
ORDER BY TotalBalance DESC;

--53:Customer with highest loan--
SELECT 
    TOP 1 
	c.name,
	l.loan_amount
FROM Customers c
INNER JOIN loans l 
ON c.customer_id=l.customer_id
ORDER BY loan_amount DESC;

--54:Highest balance in each branch.--
SELECT
     b.branch_name,
	MAX(ROUND(a.balance ,2))AS HighestBalance
FROM Accounts a
INNER JOIN Branches b
ON a.branch_id =b.branch_id
GROUP BY  b.branch_name
ORDER BY HighestBalance desc;

--55:Highest balance in each account type.--
SELECT
	account_type,
    ROUND(MAX(balance),2)AS HighestBalance
FROM Accounts
GROUP BY
	account_type;

--56:Monthly transaction totals.--
SELECT
	YEAR(transaction_date) AS Year,
	MONTH(transaction_date)	AS Month,
	COUNT(transaction_id)AS  TotalTransactions
FROM Transactions
GROUP BY YEAR(transaction_date) ,
	MONTH(transaction_date)	
ORDER BY  year ASC,Month ASC;

--57:Yearly transaction totals.--
SELECT 
	YEAR(transaction_date) AS Year,
	COUNT(transaction_id)AS  TotalTransactions
FROM Transactions
GROUP BY YEAR(transaction_date) 
ORDER BY Year;

--58:Customer with most transactions.--
SELECT 
	c.name,
	COUNT(t.transaction_id)AS TotalTransactions
FROM Customers c
INNER JOIN Accounts a
ON c.customer_id=a.customer_id
INNER JOIN Transactions t
ON a.account_id=t.account_id
GROUP BY c.name
HAVING COUNT(t.transaction_id) = (
SELECT
MAX( TotalTransactions)AS HighestTransactions
FROM 
	(SELECT
	COUNT(t.transaction_id)AS TotalTransactions
FROM Customers c
INNER JOIN Accounts a
ON c.customer_id=a.customer_id
INNER JOIN Transactions t
ON a.account_id=t.account_id
GROUP BY c.name
  )AS Counts
  );

--59:Branch with most customers.--
SELECT TOP 1
	b.branch_name,
	COUNT(DISTINCT c.customer_id)AS CustomerCount
FROM Branches b
INNER JOIN Accounts a
ON b.branch_id=a.branch_id
INNER JOIN Customers c
ON a.customer_id=c.customer_id
GROUP BY
	b.branch_name
ORDER BY  CustomerCount DESC;

--60:Average transaction amount per account.--
SELECT
    account_id,
	ROUND(AVG(amount),2) AS AverageTransactionAmount
FROM Transactions
GROUP BY account_id
ORDER BY account_id;

--61:Rank customers by balance.--
SELECT
	RANK() OVER(ORDER BY balance DESC) AS CustomerRank,
	c.name,
	a.balance
FROM Customers c 
INNER JOIN Accounts a
ON c.customer_id=a.customer_id;

--62:Dense Rank customers by balance.--
SELECT
	DENSE_RANK() OVER(ORDER BY balance DESC) AS CustomerRank,
	c.name,
	a.balance
FROM Customers c 
INNER JOIN Accounts a
ON c.customer_id=a.customer_id;

--63:Row Number for transactions.--
SELECT
	transaction_id,
	row_number()OVER(ORDER BY transaction_id) AS RowNumber
FROM Transactions;

--64:Running balance of transactions.--
SELECT
	transaction_id,
	transaction_date,
	amount,
	ROUND(SUM(amount)OVER(ORDER BY transaction_date,transaction_id),2)AS RunningBalance
FROM Transactions;

--65:Monthly cumulative transaction amount.--
SELECT
	transaction_id,
	transaction_date,
	MONTH(transaction_date) AS months,
	YEAR(transaction_date) AS year,
	amount,
	ROUND(SUM(amount)OVER( PARTITION BY YEAR(transaction_date),MONTH(transaction_date) ORDER BY transaction_date ASC),2)AS CommulativeTransaction
FROM Transactions;

--66:Previous transaction amount using LAG().--
SELECT
	 transaction_id,
	 amount, 
	 LAG(amount)OVER(ORDER BY  transaction_id) PreviuosTransactionAmount
FROM Transactions;

--67:Next transaction amount using LEAD().--
SELECT
	 transaction_id,
	 amount, 
	 LEAD(amount)OVER(ORDER BY  transaction_id) NextTransactionAmount
FROM Transactions;

--68:Top 3 customers in every branch.--
SELECT *
FROM

(SELECT 
      c.customer_id,
	  c.name,
	  a.balance,
	  b.branch_name,
	  RANK()OVER(PARTITION BY branch_name ORDER BY balance DESC) TopCustomer
FROM Customers c
Inner join Accounts a 
ON c.customer_id=a.customer_id
INNER JOIN Branches b
ON a.branch_id=b.branch_id
)t
WHERE  TopCustomer<=3;

--69:Highest loan in every city.--
SELECT 
	 b.city,
	 MAX(loan_amount)HighestLoan
FROM loans l
INNER JOIN Accounts a
ON a.customer_id=l.customer_id
INNER JOIN Branches b
ON a.branch_id=b.branch_id
GROUP BY b.city

--70:Rank branches by total balance.--
SELECT *,
	RANK()OVER(ORDER BY TotalBalance DESC) AS Rank
FROM
(SELECT
	 b.branch_name,
	 SUM(a.balance)AS TotalBalance
FROM Accounts a
INNER JOIN Branches b
ON a.branch_id=b.branch_id
GROUP BY b.branch_name
)t
;

--71:Create a customer summary view.--
GO
CREATE VIEW  Customer_Sumary_vw
AS SELECT 
     c.customer_id,
	 c.name,
	 c.city,
	SUM( a.balance)AS Balance,
	 b.branch_name
FROM Customers c
LEFT JOIN Accounts a
ON c.customer_id=a.customer_id
INNER JOIN Branches b 
ON a.branch_id=b.branch_id
GROUP BY c.customer_id,
	 c.name,
	 	 c.city,
		 b.branch_name;

SELECT * FROM Customer_Sumary_vw

--72:Create a branch performance view.--
GO 
CREATE VIEW Branch_Performance_vw
AS
SELECT 
	 b.branch_id,
	 b.branch_name,
	 b.city,
	COUNT( DISTINCT c.customer_id) AS TotalCustomers,
	 COUNT(DISTINCT a.account_id)AS TotalAccounts,
	ROUND( SUM(a.balance),2) AS TotalBalnce
FROM Branches b 
INNER JOIN Accounts a
ON b.branch_id=a.branch_id
INNER JOIN Customers c
ON a.customer_id=c.customer_id
GROUP BY
	 b.branch_id,
	 b.branch_name,
	 b.city
; 

--73:Create a monthly transaction summary view.--
GO 
CREATE VIEW Transaction_Summary_vw
AS
SELECT 
	b.branch_name,
	YEAR(t. transaction_date)AS YEAR,
    MONTH(t.transaction_date)AS MonthNo,
	COUNT(t. transaction_id)AS TotalTransactions,
	ROUND(SUM(t. amount),2)AS TotalAmount
FROM Branches b
INNER JOIN Accounts a
ON b.branch_id =a.branch_id
INNER JOIN Transactions t 
ON t.account_id=a.account_id
GROUP BY
      b.branch_name,
	  YEAR(t. transaction_date),
    MONTH(t.transaction_date)
ORDER BY
         YEAR ASC,
		 MonthNo ASC

--74:Find inactive customers (no transactions).--
SELECT 
     c.customer_id,
	 c.name,
	 t.Transaction_id,
	 t.amount
FROM Customers c
LEFT JOIN accounts a
ON c.customer_id=a.customer_id
LEFT JOIN Transactions t
ON t.account_id=a.account_id
where transaction_id IS NULL
ORDER BY customer_id;

--75:Find customers with only Credit transactions.--
SELECT 
     c.customer_id,
	 c.name
FROM customers c
LEFT JOIN Accounts a 
ON c.customer_id=a.customer_id
INNER JOIN Transactions t
ON t.account_id=a.account_id
GROUP BY c.customer_id,
 c.name
HAVING SUM(CASE WHEN transaction_type = 'Debit' THEN 1 ELSE 0 END)=0

--76:Find customers with only Debit transactions.--
SELECT 
	c.customer_id,
	c.name
FROM Customers c
LEFT JOIN Accounts a
ON c.customer_id=a.customer_id
LEFT JOIN Transactions t
ON t.account_id=a.account_id
GROUP BY 
	c.customer_id,
	c.name
HAVING SUM(CASE WHEN transaction_type='credit' THEN 1 ELSE 0 END)=0

--77:Identify potential VIP customers based on balance and loan activity.--
SELECT
	s.customer_id,
	s.name,
    s.TotalBalance,
	SUM(l.loan_amount) AS TotalLoanAmount
FROM loans l
INNER JOIN 
(SELECT 
	c.customer_id,
	c.name,
	SUM(a.balance ) TotalBalance
FROM Customers c
INNER JOIN Accounts a
ON c.customer_id=a.customer_id
GROUP BY 
	c.customer_id,
	c.name
)s 
ON s.customer_id=l.customer_id
GROUP BY 
	s.customer_id,
	s.name,
    s.TotalBalance
ORDER BY TotalBalance DESC,
		TotalLoanAmount DESC;

--78:Calculate each customer's share (%) of the bank's total balance.--
SELECT
     c.customer_id,
	 c.name,
	 SUM(a.balance) *100 / 
(SELECT 
	SUM(balance)
FROM Accounts) AS SharePercentage
FROM Customers c
LEFT JOIN Accounts a
ON c.customer_id=a.customer_id
GROUP BY   
	c.customer_id,
	 c.name
ORDER BY c.customer_id ;

--79:Generate a customer risk score using balance, loan amount, and loan status.--
SELECT 
     c.customer_id,
	 c.name,
	SUM( a.balance) AS TotalBalance,
	SUM( l.loan_amount)AS TotalLoanAmount,
	 l.loan_status,
CASE 
    WHEN SUM(CASE WHEN loan_status = 'Defaulted' THEN 1 ELSE 0 END) > 0
        THEN 'High Risk'

    WHEN SUM(CASE WHEN loan_status IN ('Active','Pending Approval','Restructured')
                  THEN 1 ELSE 0 END) > 0
        THEN 'Medium Risk'

    ELSE 'Low Risk'
END AS RiskScore
FROM Customers c
INNER JOIN Accounts a
ON c.customer_id=a.customer_id
INNER JOIN loans l
ON l.customer_id=a.customer_id
GROUP BY 
	 c.customer_id,
	 c.name,
	 l.loan_status

--80:Create a reusable stored procedure to return all banking details for a given customer.--
CREATE PROCEDURE GetCustomerBankDetails
    @CustomerID INT
AS
BEGIN
   SELECT 
		c.customer_id,
		c.name, 
		c.city,
		a.account_id,
		a.account_type,
		a.balance,
		t.transaction_id,
		t.amount,
		l.loan_amount,
		l.loan_status
FROM Customers c
LEFT JOIN Accounts a
ON c.customer_id=a.customer_id
LEFT JOIN Transactions t
ON t.account_id=a.account_id
LEFT JOIN loans L
ON l.customer_id=c.customer_id
 WHERE c.customer_id = @CustomerID;
 END

 EXEC GetCustomerBankDetails 4;

























































































	

























