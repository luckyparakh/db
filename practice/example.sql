-- Example: customers in Mumbai, A to Z.
-- Run with:  python dataset/run_sql.py practice/example.sql
SELECT Name, City
FROM Customers
WHERE City = 'Mumbai'
ORDER BY Name;
