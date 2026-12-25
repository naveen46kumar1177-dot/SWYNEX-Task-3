PRAGMA foreign_keys = ON;

INSERT INTO customers VALUES
(1, 'Arun Kumar', 'arun@example.com', '9000000001'),
(2, 'Meena Raj', 'meena@example.com', '9000000002'),
(3, 'Kavin S', 'kavin@example.com', '9000000003');

INSERT INTO products VALUES
(101, 'Wireless Mouse', 499.00, 40, 1),
(102, 'USB Keyboard', 799.00, 25, 1),
(103, 'Laptop Stand', 999.00, 15, 1),
(104, 'USB-C Cable', 199.00, 100, 1);

INSERT INTO orders VALUES
(1001, 1, '2026-12-20', 'CONFIRMED'),
(1002, 2, '2026-12-21', 'SHIPPED'),
(1003, 1, '2026-12-22', 'PENDING');

INSERT INTO order_items VALUES
(1, 1001, 101, 2, 499.00),
(2, 1001, 104, 1, 199.00),
(3, 1002, 102, 1, 799.00),
(4, 1002, 103, 1, 999.00),
(5, 1003, 104, 3, 199.00);
