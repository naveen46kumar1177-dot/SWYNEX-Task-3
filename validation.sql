PRAGMA foreign_keys = ON;

-- 1. Foreign-key violations: expected no rows.
PRAGMA foreign_key_check;

-- 2. Duplicate customer emails: expected no rows.
SELECT email, COUNT(*) AS occurrences
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;

-- 3. Invalid product prices or stock: expected no rows.
SELECT * FROM products
WHERE unit_price < 0 OR stock_qty < 0;

-- 4. Invalid order item quantity or price: expected no rows.
SELECT * FROM order_items
WHERE quantity <= 0 OR unit_price < 0;

-- 5. List indexes created for the database.
SELECT name, tbl_name, sql
FROM sqlite_master
WHERE type = 'index' AND name NOT LIKE 'sqlite_%'
ORDER BY tbl_name, name;

-- 6. Confirm row counts.
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items;
