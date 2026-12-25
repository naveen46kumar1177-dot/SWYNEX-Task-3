# Assumptions and design decisions

1. The Task 3 title visible in the SWYNEX screenshot begins “Add indexes and c…”, and the instructions explicitly say to add indexes and constraints.
2. The project uses the same simulated order database entities: customers, products, orders, and order_items.
3. Primary keys uniquely identify rows.
4. Foreign keys preserve relationships between customers and orders, orders and order_items, and products and order_items.
5. UNIQUE prevents duplicate customer emails and duplicate product entries within one order.
6. CHECK constraints prevent negative prices/stock and non-positive quantities; order status is restricted to known values.
7. Indexes are added to columns used in joins and common filters.
8. SQLite-compatible SQL is used for straightforward testing.
9. The sample records are illustrative only because the official SWYNEX input files were not supplied here.

## Limitations
Indexes improve some lookups but use storage and add write overhead. Actual index selection should be checked with the official workload and `EXPLAIN QUERY PLAN`. Match all constraints and expected results to the official Task Brief and Validation File.
