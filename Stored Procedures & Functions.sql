---Deposit Funcrion

Create or Replace Function deposit
(
p_account_id Int,
p_amount Decimal
)
Returns Void
As $$
Begin
If p_amount <= 0 then
Raise Exception 'Deposit amount must be positive';
End If;

Update Accounts
Set balance = balance + p_amount
Where account_id = p_account_id;

Insert into transactions(account_id, transaction_type, amount)
Values (p_account_id, 'Deposit', p_amount);

End;
$$ Language plpgsql;

---Withdrawal Function

Create or Replace Function withdraw(p_account_id Int, p_amount Decimal)
Returns Void 
As $$
Declare current_balance Decimal;
Begin

Select balance into current_balance From accounts
Where account_id = p_account_id;

If current_balance is null then
Raise Exception 'Account not found';
End if;

If p_amount < 0 then
Raise Exception 'Account must be positive';
End if;
+
I-f current_balance < p_amount then
Raise Exception 'Insufficient_balance';
End if;

Update accounts
Set balance = balance - p_amount
Where accoun_id = p_account_id;

Insert into transactions(account_id, transaction_type, account)
Values (p_account_id, 'withdrawal', p_account);

End;
$$ Language plpgsql;

---Total Loan Function

Create or Replace Function total_loans(p_customer_id Int)
Returns decimal as $$
Declare Total decimal;
Begin

Select coalesce(sum(loan_amount), 0) into total
From loans
Where customer_id = p_customer_id;
Return total;

End;
$$ Language plpgsql;
