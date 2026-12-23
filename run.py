import sqlite3
from pathlib import Path

db = sqlite3.connect(":memory:")
sql_file = Path(__file__).with_name("billing.sql")
db.executescript(sql_file.read_text())

query = """
SELECT
    customers.customer_name,
    invoices.amount_cents
        - COALESCE(SUM(payments.amount_cents), 0) AS balance_cents
FROM invoices
JOIN customers
    ON customers.customer_id = invoices.customer_id
LEFT JOIN payments
    ON payments.invoice_id = invoices.invoice_id
GROUP BY invoices.invoice_id, customers.customer_name, invoices.amount_cents
ORDER BY invoices.invoice_id;
"""

for name, balance in db.execute(query):
    if balance > 0:
        print(f"{name}: Owes ${balance / 100:.2f}")
    elif balance < 0:
        print(f"{name}: Overpaid ${-balance / 100:.2f}")
    else:
        print(f"{name}: Paid in full")

db.close()