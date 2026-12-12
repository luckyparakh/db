# Chapter 1: What Is Relational?

Chapter 1 explains how a relational database is built: tables, columns, rows, keys, views and the three kinds of relationship. Teaching started on 11 December 2026. The opening questions are answered and corrected, and topic 1 is taught; its check questions are next.

The notes for each topic are added below the opening questions as the topic is taught, followed by the chapter test, the harder problems, the key ideas in the learner's words and the common mistakes.

## Goal

After this chapter a learner can:

- Say what a table, a row and a column each represent.
- Find the primary key and the foreign keys in any schema, and say what each one guarantees.
- Say what a view is and how it differs from a table.
- Classify a relationship as one-to-one, one-to-many or many-to-many, and explain how a many-to-many is made to work.
- Explain where the word "relational" comes from.

## Checklist

The chapter has 14 topics. Topic 1 is taught; the others are not taught yet. The detailed points and nuances under each topic are written into this file when the topic is taught, so they do not give away the opening questions.

Status moves through four levels: Not taught, Taught (explained with an example), Passed (answered correctly in the same session), Retained (answered correctly again in a later session).

| # | Topic | Book section | Status |
| --- | --- | --- | --- |
| 1 | What a database is | Types of Databases | Taught |
| 2 | Operational and analytical databases | Types of Databases | Not taught |
| 3 | Where the relational model came from, and what "relational" means | A Brief History of the Relational Model: In the Beginning | Not taught |
| 4 | Database management systems and how they evolved | A Brief History of the Relational Model: Relational Database Systems | Not taught |
| 5 | Tables | Anatomy of a Relational Database: Tables | Not taught |
| 6 | Columns | Anatomy of a Relational Database: Columns | Not taught |
| 7 | Rows | Anatomy of a Relational Database: Rows | Not taught |
| 8 | Primary keys | Anatomy of a Relational Database: Keys | Not taught |
| 9 | Foreign keys | Anatomy of a Relational Database: Keys | Not taught |
| 10 | Views | Anatomy of a Relational Database: Views | Not taught |
| 11 | One-to-one relationships | Anatomy of a Relational Database: Relationships | Not taught |
| 12 | One-to-many relationships | Anatomy of a Relational Database: Relationships | Not taught |
| 13 | Many-to-many relationships | Anatomy of a Relational Database: Relationships | Not taught |
| 14 | Why learn this, and how database theory differs from database design | What's in It for You? | Not taught |

Topics 1–4 and 14 are background and are taught quickly. Topics 5–13 are the core of the chapter.

## Opening questions

Seven unmarked questions were set and answered on 11 December 2026, before any teaching. They use the notes dataset. Result: 1 correct, 5 partly or mostly right, 1 not yet.

1. In one sentence each, what is a table, a row, and a column?
2. Customers has 8 rows. If the rows are shuffled into a different order, has the data changed? Why or why not?
3. The primary key of OrderItems is OrderID and ProductID together. Why is OrderID alone not enough?
4. Suppose someone tries to add an order with CustomerID 99. What should happen, and why?
5. A customer can place many orders. An order can hold many products, and a product can be on many orders. Which of these is one-to-many and which is many-to-many, and which table makes the second one work?
6. What is a view, and does it store any data?
7. Why is it called a "relational" database?

### First answers and corrections

| # | Learner's first answer | Verdict | Correction |
| --- | --- | --- | --- |
| 1 | A table is a group of data in rows and columns; a row is one data set; a column is a field | Partly | Too general. A table holds data about **one subject**. A row is **one instance** of that subject (one customer). A column is **one fact** about the subject (City). |
| 2 | No, the data does not change | Correct, reason missing | Rows in a table have **no built-in order**, so shuffling changes nothing. Order is asked for at query time with `ORDER BY`. |
| 3 | OrderID and ProductID together are a unique combination | Mostly right | Slip: "an order has only one product" is wrong. An order can hold many products, so OrderID repeats in OrderItems, and ProductID repeats too. Only the **pair** is unique. |
| 4 | It fails: no such customer, so the foreign key constraint rejects it | Correct | The rule is called **referential integrity**: a foreign key value must match an existing primary key value (or be NULL, if the column allows it). |
| 5 | Customer to order is one-to-many; order to product and product to order are each one-to-many; unsure | Partly | When the relationship is "many" in **both** directions, it is **many-to-many**. **OrderItems** makes it work by splitting it into two one-to-many links: Orders → OrderItems and Products → OrderItems. |
| 6 | A read-only virtual table that stores no data | Mostly right | Right that it is virtual and stores no data, only its query. But a view can draw on several tables, and it is not always read-only. (Taught in topic 10.) |
| 7 | Because tables are related to each other through primary and foreign keys | Not yet | The common misconception, which the book itself points out. "Relation" is a set-theory term for what we call a **table**. "Relational" means *built from relations (tables)*. |

Evidence for Q3, run on the notes dataset:

```sql
SELECT OrderID, ProductID, Quantity
FROM OrderItems
WHERE OrderID IN (101, 107) OR ProductID = 1
ORDER BY OrderID, ProductID;
```

```
OrderID | ProductID | Quantity
--------+-----------+---------
101     | 1         | 2
101     | 4         | 1
104     | 1         | 1
107     | 1         | 1
107     | 3         | 1
107     | 4         | 2
111     | 1         | 4
(7 row(s))
```

Order 101 appears twice and product 1 appears four times, but no OrderID–ProductID pair repeats.

Evidence for Q4, run on the notes dataset (rolled back):

```sql
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status)
VALUES (113, 99, 2, '2026-12-11', 'Pending');
```

```
SQL error: FOREIGN KEY constraint failed
```

SQLite vs the standard: SQLite enforces foreign keys only after `PRAGMA foreign_keys = ON`, which is off by default; `dataset/run_sql.py` turns it on. PostgreSQL, SQL Server and MySQL (InnoDB) always enforce declared foreign keys.

## Topic notes

### Topic 1: What a database is

**Explanation.** A database is an organised collection of data, kept for a specific purpose, that models an organisation or one of its processes. What makes it a database is that the data is organised and has a purpose. The medium does not matter: a well-kept paper ledger is a database, and a heap of unlabelled notes is not. From here on, "database" means data kept by software.

**Example.** The notes dataset is a database for a tea and spice shop. It records who buys what, which supplier the shop buys from, and which employee took each order, in six tables:

```sql
SELECT 'Suppliers' AS TableName, COUNT(*) AS NumRows FROM Suppliers
UNION ALL SELECT 'Customers', COUNT(*) FROM Customers
UNION ALL SELECT 'Employees', COUNT(*) FROM Employees
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'OrderItems', COUNT(*) FROM OrderItems;
```

```
TableName  | NumRows
-----------+--------
Suppliers  | 4
Customers  | 8
Employees  | 4
Products   | 8
Orders     | 12
OrderItems | 22
(6 row(s))
```

(The query uses `COUNT` and `UNION ALL`, taught in chapters 12 and 10; here only the result matters.)

**Nuances.**

- "Organised" and "for a purpose" are both needed. Data that is stored but not organised is not a database.
- A database models only what its purpose needs; anything outside that purpose is simply not recorded.

**Check questions** (set 11 December 2026; the learner's answers are pending, so the model answers are added after the attempt):

1. A shop owner keeps a paper notebook. Each line is one sale: date, customer name, item and amount. Is that a database? Why or why not?
2. A phone folder holds 500 photos with random file names, in no order and with no labels. Is that a database? What would make it one?
3. Looking at the six table names, name one thing about the shop's business that this database does not record.

**How to teach it.** Keep it short. Contrast one organised collection (a sales notebook) with one disorganised collection (a photo dump), then ask what the notes dataset leaves out.
