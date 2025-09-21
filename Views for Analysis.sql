----- To view Account Summary

Create View AccountSummary as
Select a.account_id, c.name as customer_name, a.account_type, a.balance, a.created_at
From accounts a
Join customers c on a.customer_id = c.customer_id

----- To view Loan Overview

Create View LoanOverview as
Select l.loan_id, c.name as customer_name, l.loan_amount, l.interest_rate, l.start_date
From loans l
Join customers c on l.customer_id = c.customer_id

----- To view Audit Report

Create View AuditReport as
Select
au.log_id,
au.account_id,
au.transaction_id,
au.action_type,
au.action_time,
c.customer_id,
c.name as customer_name
From AuditLog au
Left Join accounts a on au.account_id = a.account_id
Left Join customers c on a.customer_id = c.customer_id
Order by au.action_time desc

----- To view Inactive Customers

Create view InactiveCustomers as
Select 
c.customer_id,
c.name as customer_name
From customers c
Left Join accounts a on c.customer_id = a.customer_id
Where a.account_id is null

----- To view Transaction History

Create View TransactionHistory as
Select 
t.transaction_id,
t.transaction_type,
t.amount,
t.transaction_date,
a.account_id,
c.customer_id,
c.name as customer_name
From transactions t
Join accounts a on t.account_id = a.account_id
Join customers c on a.customer_id = c.customer_id

----- To view Loan Status

Create view LoanStatus as
Select 
l.loan_id,
l.loan_amount as loan_amount,
l.interest_rate,
l.start_date,
c.customer_id,
c.name as customer_name
From loans l
Join customers c on l.customer_id = c.customer_id

Select * From AccountSummary
Select * From LoanOverview
Select * From TransactionHistory
Select * From LoanStatus
Select * From InactiveCustomers
Select * From AuditReport