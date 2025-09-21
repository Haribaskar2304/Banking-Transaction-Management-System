---CTE's, Joins & Aggregates

---Top Customer by balance

With RankAccounts as(
    Select a.account_id,
           c.name,
           a.balance,
           Rank() Over(Order by a.balance Desc) as rank
    From accounts a
    Join customers c on a.customer_id = c.customer_id
)

Select account_id, name, balance, rank
From RankAccounts
Where rank <= 3

-----Total Transaction Amount per Account

Select a.account_id, c.name as Customer_name, Sum(t.amount) as total_amount
From accounts a
Join customers c on a.customer_id = c.customer_id
Join transactions t on a.account_id = t.account_id
Group by a.account_id, c.name
