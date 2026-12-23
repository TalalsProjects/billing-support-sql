
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL
);

INSERT INTO customers (customer_id, customer_name)
VALUES
    (1, 'Alex Morgan'),
    (2, 'Jordan Lee'),
    (3, 'Sam Taylor');

SELECT * FROM customers;
PRAGMA foreign_keys = ON;

CREATE TABLE invoices (
    invoice_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    amount_cents INTEGER NOT NULL CHECK(amount_cents > 0),
    due_date TEXT NOT NULL
);

INSERT INTO invoices (
    invoice_id, customer_id, amount_cents, due_date
)
VALUES
    (101, 1, 10000, '2026-12-01'),
    (102, 2, 7500, '2026-12-05'),
    (103, 3, 12000, '2026-12-10');

    CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    invoice_id INTEGER NOT NULL REFERENCES invoices(invoice_id),
    amount_cents INTEGER NOT NULL CHECK(amount_cents > 0),
    payment_date TEXT NOT NULL
);

INSERT INTO payments (
    payment_id, invoice_id, amount_cents, payment_date
)
VALUES
    (201, 101, 10000, '2026-12-01'),
    (202, 103, 12000, '2026-12-10'),
    (203, 103, 12000, '2026-12-10');