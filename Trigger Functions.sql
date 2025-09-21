---Trigger & Audit log

CREATE TABLE AuditLog (
    log_id SERIAL PRIMARY KEY,
    account_id INT,
    transaction_id INT,
    action_type VARCHAR(50) NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id) ON DELETE SET NULL,
    FOREIGN KEY (transaction_id) REFERENCES Transactions(transaction_id) ON DELETE SET NULL
)

---Create Trigger Function for Transaction Log(Insert)

Create or Replace Function log_transaction()
Returns Trigger as $$
Begin

Insert into AuditLog(account_id, transaction_id, action_type)
Values (new.account_id, new.transaction_id, new.transaction_type);
Return new;

End;
$$ Language plpgsql;

Create Trigger trg_after_transaction
After insert on transactions
For each row
Execute Function log_transaction();

---Create Trigger Function for Transaction Log(Update)

Create or Replace Function log_transaction_update()
Returns Trigger as $$

Begin 
Insert into AuditLog(account_id, transaction_id, action_type)
Values (new.account_id, new.transaction_id, 'Transaction Updated');
Return new;

End;
$$ Language plpgsql;

Create Trigger trg_update_transaction
After update on transactions
For each row
Execute function log_transaction();

---Create Trigger Function for Transaction Log(Delete)

Create or Replace Function log_transaction_delete()
Returns Trigger as $$

Begin 
Insert into AuditLog(account_id, transaction_id, transaction_type)
Values (old.account_id, old.transaction_id, 'Transaction Deleted');
Return old;

End;
$$ Language plpgsql;

Create Trigger trg_delete_transaction
After delete on transactions
For each row
Execute function log_transaction_delete();

------Create Trigger Function for Loan Log(Insert)

Create or Replace Function log_loan_insert()
Returns Trigger as $$

Begin

Insert into AuditLog(account_id, action_type)
Values(Null, 'Loan Created for Customer' || new.customer_id::text);
Return new;

End;
$$ Language plpgsql;

Create Trigger trg_insert_loan
After insert on Loans
For each row
Execute function log_loan_insert();

------Create Trigger Function for Loan Log(Update)

Create or Replace Function log_loan_update()
Returns Trigger as $$
Begin

Insert into AuditLog (account_id, action_type)
Values (Null, 'Loan Updated for Customer' || new.customer_id::text);
Return new;

End;
$$ Language plpgsql;

Create Trigger trg_upadte_loan
After update on Loans
For each row
Execute function log_loan_update();

-----Create Trigger for Account open

Create or Replace Function log_account_open()
Returns Trigger as $$
Begin

Insert into AuditLog(account_id, action_type)
Values (new.account_id, 'Account Opened for Customer' || new.customer_id::text);
Return new;

End;
$$ Language plpgsql;

Create Trigger trg_account_open
After insert on accounts
For each row
Execute function log_account_open();

-----Create Trigger for Account update

Create or Replace Function log_account_update()
Returns Trigger as $$
Begin

Insert into AuditLog(account_id, action_type)
Values(new.account_id, 'Account updated for Customer' || new.customer_id::text);
Return new;

End;
$$ Language plpgsql;

Create Trigger trg_account_update
After update on accounts
For each row
Execute Function log_account_update();

-----Create Trigger for Account close

Create or Replace Function log_account_close()
Returns Trigger as $$
Begin

Insert into AuditLog(account_id, action_type)
Values (old.account_id, 'Account closed for customer' || old.customer_id::text);
Return old;

End;
$$ Language plpgsql;

Create Trigger trg_account_close
After delete on accounts
For each row
Execute function log_account_close();
