# Chapter 1: What Is Relational?

Chapter 1 explains how a relational database is built: tables, columns, rows, keys, views and the three kinds of relationship. Teaching started on 11 December 2026. All 14 topics are taught: topics 1 and 2 are retained and topics 3–14 are passed. The chapter test is set; the learner's answers are next.

The notes for each topic are added below the opening questions as the topic is taught, followed by the chapter test, the harder problems, the key ideas in the learner's words and the common mistakes.

## Goal

After this chapter a learner can:

- Say what a table, a row and a column each represent.
- Find the primary key and the foreign keys in any schema, and say what each one guarantees.
- Say what a view is and how it differs from a table.
- Classify a relationship as one-to-one, one-to-many or many-to-many, and explain how a many-to-many is made to work.
- Explain where the word "relational" comes from.

## Checklist

The chapter has 14 topics, all taught. Topics 1 and 2 are retained and topics 3–14 are passed. The detailed points and nuances under each topic are written into this file when the topic is taught, so they do not give away the opening questions.

Status moves through four levels: Not taught, Taught (explained with an example), Passed (answered correctly in the same session), Retained (answered correctly again in a later session).

| # | Topic | Book section | Status |
| --- | --- | --- | --- |
| 1 | What a database is | Types of Databases | Retained |
| 2 | Operational and analytical databases | Types of Databases | Retained |
| 3 | Where the relational model came from, and what "relational" means | A Brief History of the Relational Model: In the Beginning | Passed |
| 4 | Database management systems and how they evolved | A Brief History of the Relational Model: Relational Database Systems | Passed |
| 5 | Tables | Anatomy of a Relational Database: Tables | Passed |
| 6 | Columns | Anatomy of a Relational Database: Columns | Passed |
| 7 | Rows | Anatomy of a Relational Database: Rows | Passed |
| 8 | Primary keys | Anatomy of a Relational Database: Keys | Passed |
| 9 | Foreign keys | Anatomy of a Relational Database: Keys | Passed |
| 10 | Views | Anatomy of a Relational Database: Views | Passed |
| 11 | One-to-one relationships | Anatomy of a Relational Database: Relationships | Passed |
| 12 | One-to-many relationships | Anatomy of a Relational Database: Relationships | Passed |
| 13 | Many-to-many relationships | Anatomy of a Relational Database: Relationships | Passed |
| 14 | Why learn this, and how database theory differs from database design | What's in It for You? | Passed |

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

**Check questions** (set 11 December 2026, answered 14 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | A shop owner keeps a paper notebook. Each line is one sale: date, customer name, item and amount. Is that a database? | Yes. It is organised (one line per sale, the same facts on each line) and kept for a purpose (tracking sales). The medium does not matter. | Correct |
| 2 | A phone folder holds 500 photos with random file names, in no order and with no labels. Is that a database? What would make it one? | No. A lot of data is not enough; it is a heap, not an organised collection. It becomes one when each photo has organised facts recorded for a purpose: date taken, place, people, album. A gallery app builds exactly that behind the scenes. | Said yes: confused having data with having organised data |
| 3 | Looking at the six tables, name one thing about the shop's business that this database does not record. | Any of: stock on hand, payments, delivery addresses, employee pay, purchases from suppliers. To find what is missing, read the tables *and their columns*. | Said "sales", which are recorded (Orders and OrderItems) |

Retry questions, both answered correctly, so the topic is Passed:

| # | Question | Answer |
| --- | --- | --- |
| 4 | A spreadsheet has one row per random thing: a recipe, a phone number, a cricket score. Each row has different columns. Is it a database? | No. There is no common subject or purpose, so it is not organised. |
| 5 | Can the shop's database tell you how many packs of Saffron are in the storeroom right now? | No. No table or column records stock; a database knows only what it was designed to record. |

**Later review (22 December 2026).** Asked from memory what two things a collection needs to be a database, the learner answered "relation", which is wrong: it is organised data kept for a purpose. A retry the same day was right (a box of unsorted receipts is not a database, because it is not organised). The topic stays Passed, not Retained, and is retested next session.

**Later review (23 December 2026).** Asked the same question from memory, the learner gave half: "organised", without "kept for a purpose". Completed correctly when prompted. Still Passed, not Retained; retest next session.

**Later review (25 December 2026).** Answered from memory: "organised and purpose". Correct, so the topic is Retained.

**How to teach it.** Keep it short. Contrast one organised collection (a sales notebook) with one disorganised collection (a photo dump), then ask what the notes dataset leaves out. Learners tend to say any pile of data is a database, and to guess at what is missing without reading the columns; the retry questions target both.

### Topic 2: Operational and analytical databases

**Explanation.** Databases come in two broad kinds.

| | Operational | Analytical |
| --- | --- | --- |
| Used for | Running the business day to day: adding, changing and removing data | Looking back: trends, statistics over long periods, tactical and strategic planning |
| Data is | **Dynamic**: changes constantly and shows the present moment | **Static**: old rows are almost never changed; new rows are added |
| Freshness | Up to the minute | A **snapshot** as of a point in time, so usually not fully up to date |
| Source | Entered as things happen | Usually copied and summarised **from an operational database** |

Typical users of operational databases are shops, factories, hospitals and publishers, whose data is always changing. Analytical databases suit work that studies history: market analysis, research labs, long-term reporting.

**Example.** The notes dataset is operational. These orders are still in progress; order 112 may move from Pending to Shipped tomorrow:

```sql
SELECT OrderID, OrderDate, Status
FROM Orders
WHERE Status IN ('Pending', 'Shipped')
ORDER BY OrderID;
```

```
OrderID | OrderDate  | Status
--------+------------+--------
110     | 2026-08-25 | Shipped
111     | 2026-10-12 | Shipped
112     | 2026-11-28 | Pending
(3 row(s))
```

An analytical database would hold summaries derived from it, such as revenue per year without cancelled orders:

```sql
SELECT strftime('%Y', o.OrderDate)        AS SalesYear,
       COUNT(DISTINCT o.OrderID)          AS Orders,
       SUM(oi.Quantity * oi.UnitPrice)    AS Revenue
FROM Orders o
JOIN OrderItems oi ON oi.OrderID = o.OrderID
WHERE o.Status <> 'Cancelled'
GROUP BY strftime('%Y', o.OrderDate)
ORDER BY SalesYear;
```

```
SalesYear | Orders | Revenue
----------+--------+--------
2025      | 3      | 2690
2026      | 8      | 8190
(2 row(s))
```

The 2025 row will never change again. The 2026 row is true only as of the day it was taken. (Joins, grouping and totals are taught in chapters 8 and 12–13. `strftime` is SQLite's way to pull out the year; standard SQL uses `EXTRACT(YEAR FROM OrderDate)`.)

**Nuances.**

- "Static" does not mean nothing is ever added. New periods are added as new rows; existing rows are left alone.
- An analytical database lagging behind the operational one is expected, not a fault: it is refreshed on a schedule (nightly, monthly).
- Analytical data is usually derived from operational data, not typed in separately.

**Check questions** (set and answered 14 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | A hospital system records patients being admitted, moved between wards and discharged, all day. Operational or analytical? | Operational: day-to-day data that changes constantly. | Correct |
| 2 | Every month the shop copies its total sales per product into a separate database and never edits those rows. Which kind? Describe its data. | Analytical. Its data is static (rows are not changed once written, only new rows are added), historical, a point-in-time snapshot, and derived from the operational database. | "Analytical" correct; then gave column names (product, month) instead of describing the data. The question said "properties", which was unclear. On retry gave "never updated" and "comes from the operational database": correct. |
| 3 | A manager checks the analytical database at 4 pm and cannot see an order placed at 2 pm. Is something broken? | No. It is a snapshot, refreshed only at set times, so it is not up to the minute. | Correct |

**Later review (22 December 2026).** Asked from memory for two differences between operational and analytical databases, the learner answered correctly: operational data is day-to-day and can be updated or deleted; analytical data is static and only added to. Topic marked Retained.

**How to teach it.** Use the shop's own open orders for "operational" and a yearly summary for "analytical". Ask "describe its data" rather than "name its properties", which learners read as "name its columns".

### Topic 3: Where the relational model came from, and what "relational" means

**Explanation.**

- Before the relational model, the common models were **hierarchical** and **network**; they now survive mainly in legacy systems. Object, object-relational and OLAP models also exist, and the SQL standard has some extensions for them, but the book stays with the relational model.
- **Dr. Edgar F. Codd**, a mathematician working at IBM, was unhappy with how the databases of the late 1960s handled large amounts of data. He conceived the relational model in 1969 and published it in June 1970.
- He aimed to fix three problems: **redundancy** (the same fact stored in many places), **weak integrity** (nothing stopping bad or contradictory data) and **dependence on physical storage** (needing to know how data was laid out to get at it).
- He based the model on two branches of mathematics: **set theory** and **first-order predicate logic**. Designing and using a database does not need the maths. A predicate is simply a filter (chapter 6), and set ideas return in chapter 7.
- **"Relational" comes from "relation"**, the set-theory word for what database systems call a **table**. It does *not* come from tables being linked to one another, which is a very common misconception.

| Formal term | Everyday term |
| --- | --- |
| Relation | Table |
| Tuple | Row (record) |
| Attribute | Column (field) |

**Example.** Customers is a relation; each row is a tuple; Name, City and the others are attributes.

```sql
SELECT CustomerID, Name, City, JoinDate
FROM Customers
WHERE CustomerID <= 3
ORDER BY CustomerID;
```

```
CustomerID | Name        | City   | JoinDate
-----------+-------------+--------+-----------
1          | Aarav Shah  | Mumbai | 2024-03-15
2          | Diya Nair   | Kochi  | 2024-07-02
3          | Kabir Mehta | Delhi  | 2025-01-20
(3 row(s))
```

The query asks for rows by meaning (`CustomerID <= 3`), not by where they sit on disk: Codd's fix for dependence on physical storage.

**Nuances.**

- Expect the formal words (relation, tuple, attribute) in other books, papers and some error messages.
- Links between tables (foreign keys) are real and important, but they are not where the name comes from.

**Check questions** (set 14 December 2026, answered 22 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | A colleague says: "It's called relational because the tables are joined by foreign keys." What is wrong with that? | "Relation" is the set-theory word for a table, so a relational database is one made of relations (tables). Links between tables are real, but they are not where the name comes from. | Repeated the misconception ("for it to be relational, the data should be related"). Second time, after opening question 7. |
| 2 | In formal terms, what are a tuple and an attribute in Orders? Give one real example of each. | Tuple = one row, such as order 101 below. Attribute = one column, such as `Status`. | Right idea (tuple = a row, attribute = a property of the relation), but the example came from Customers, not Orders |
| 3 | Name two of the three problems Codd set out to fix. | Any two of: redundancy, weak integrity, dependence on physical storage. | Don't know |

One tuple of Orders:

```sql
SELECT OrderID, CustomerID, EmployeeID, OrderDate, Status
FROM Orders
WHERE OrderID = 101;
```

```
OrderID | CustomerID | EmployeeID | OrderDate  | Status
--------+------------+------------+------------+----------
101     | 1          | 2          | 2025-11-03 | Delivered
(1 row(s))
```

Retry questions, same session:

| # | Question | Answer | Learner's answer |
| --- | --- | --- | --- |
| R1 | True or false: a database with just one table and no foreign keys can still be called relational. Why? | True. That one table is a relation, so the database is made of relations. | "True", but gave the reason it is a *database* (organised, has a purpose), not why it is *relational* |
| R2 | In Products, the row `(8, Saffron, Spice, 900.00, 2)`: what is the row called formally, what is `Category` called, and what is Products called? | Tuple; attribute; relation. | Correct |
| R3 | Which of Codd's problems does each show? (a) A phone number stored in five places, two of which disagree. (b) A program can save an order for a customer who does not exist. (c) A program must know the file and disk position of a record to find it. | (a) Redundancy; the disagreement is the integrity damage it causes. (b) Weak integrity. (c) Dependence on physical storage. | Correct |
| R4 | Fill in: "relational" comes from the word ___, which in maths means a ___; so a relational database is made of ___; foreign keys are / are not the reason for the name. | relation; table; tables; are not. | First three blanks right; the last left empty |

Marked Passed on R2, R3 and the fill-in. The foreign-key point is retested in the chapter test.

**How to teach it.** Lead with the misconception, since most learners hold it. Keep dates and names light; the terms table and the "relation = table" point are what matter for later chapters. The true/false question about a one-table database is the best test: a learner who still thinks "relational = linked" answers it wrongly or gives the wrong reason.

**Beyond the book: relational, columnar and NoSQL.** Raised by the learner on 22 December 2026. This is general background, not from the book, which only mentions object, object-relational and OLAP models in passing.

The key is to separate the **logical model** (what the data looks like to you) from the **physical layout** (how it is stored), which is Codd's third fix.

| Kind | What it is | Relational? |
| --- | --- | --- |
| Relational | Data held as relations (tables): every row has the same columns, one value per column, keys and integrity rules, queried with SQL | Yes |
| Columnar (column-oriented) | A **storage layout**: each column's values are stored together on disk instead of each row together. Fast for "total one column over millions of rows", so suited to analytical work. Examples: Amazon Redshift, Snowflake, ClickHouse, DuckDB | Usually yes: you still see tables and write SQL; only the storage underneath differs |
| NoSQL ("not only SQL") | A family of non-relational models: document (MongoDB), key-value (Redis), wide-column (Cassandra, HBase), graph (Neo4j) | No, even when a product calls its containers "tables" (Cassandra, DynamoDB) |

Nuances:

- Having "tables" does not make a system relational. In NoSQL systems rows *need not* share the same fields, foreign keys are not enforced by the database, and data is often duplicated **on purpose** for speed, which is the opposite of Codd's aim of removing redundancy.
- Name trap: a **wide-column** store (Cassandra) is NoSQL; a **columnar** database (Redshift) is relational. Do not assume a wide-column store keeps data column by column.
- The lines blur: PostgreSQL can store JSON documents in a table, and some NoSQL products offer SQL-like languages (Cassandra's CQL).
- The three things Codd set out to fix are problems, not "laws". Codd's later "12 rules" for what counts as relational are a separate topic, not covered in this chapter.

In one line: relational is a logical model (tables, rows, columns, keys); columnar is a storage layout a relational database can use; NoSQL is a family of non-relational models.

### Topic 4: Database management systems and how they evolved

**Explanation.** A **relational database management system (RDBMS)** is the software used to create, maintain, change and query a relational database. Many also include tools for building applications on top of the data. Keep two words apart: the **database** is the data; the **RDBMS** is the program that manages it (Oracle, SQL Server, PostgreSQL, MySQL, SQLite).

| Era | What happened |
| --- | --- |
| Early 1970s: mainframes | The first RDBMSs were research systems: **System R** (IBM, San Jose) and **INGRES** (University of California, Berkeley). They showed the relational idea worked, and companies began moving slowly away from hierarchical and network systems. |
| 1980s: commercial and PC | Commercial mainframe RDBMSs (Oracle, IBM). Then personal computers: the first PC "databases" were only simple file managers; true PC RDBMSs followed and brought databases to ordinary users' desks. |
| Late 1980s–1990s: client/server | Users needed to share data, so one central database served many users. This also made data easier to manage and secure. |
| 1990s onward: data warehouses | Organisations wanted to mine years of stored data for decisions. IBM proposed the **data warehouse**; early attempts failed through complexity and poor performance, and it became practical from the 1990s. **Bill Inmon** is regarded as its father. |
| Internet and cloud | Websites store and gather data in databases; **XML** became a common way to combine data from different systems. Data is now often kept in the **cloud**, away from the user's site, and reached over the internet from anywhere. |

**Example.** The notes dataset runs on **SQLite**, an RDBMS that keeps the whole database in one file (`dataset/notes_dataset.db`) and runs inside the program that uses it, with no separate server: the opposite of client/server.

```sql
SELECT sqlite_version() AS SQLiteVersion;
```

```
SQLiteVersion
-------------
3.37.2
(1 row(s))
```

This is the SQLite built into the Python used here (run 22 December 2026). `notes-dataset.md` records that the dataset was first built on SQLite 3.53; the difference does not matter for this course.

**Nuances.**

- "My database is PostgreSQL" mixes the two words: PostgreSQL is the RDBMS, and one PostgreSQL server can hold many databases.
- A data warehouse is an analytical database (topic 2): years of historical, static data, added to but not changed, used for analysis.
- Early PC "databases" were file managers, not true RDBMSs.

**Check questions** (set and answered 22 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | A friend says "My database is PostgreSQL." What is muddled? | PostgreSQL is the RDBMS (the software), not the database (the data). | Correct |
| 2 | Put in time order: cloud, client/server, mainframe, PC desktop. | Mainframe, PC desktop, client/server, cloud. | Correct |
| 3 | A data warehouse is closest to which kind of database from topic 2? Give one reason. | Analytical: it holds years of historical, static data that is added to, not changed, and is used for analysis. | "Analytical" with no reason; reason given correctly on request |

**How to teach it.** Background only: keep it to the database-versus-RDBMS distinction and the order of the eras. Link the data warehouse back to analytical databases.

### Topic 5: Tables

**Explanation.** Tables are the main structures in a relational database. Four rules:

1. **One table, one subject.** Each table is about exactly one specific thing.
2. **The subject is an object or an event.** An **object** is tangible: a person, place or thing (Customers, Suppliers, Employees, Products). An **event** happens at a point in time and has facts worth recording (an appointment, a lab test, a delivery). Some subjects are both: an order is a thing (the order form) and an event (placed on a date). The Orders table records it mainly as an event, hence `OrderDate`.
3. **The order of rows and columns does not matter.** A table has no "first row" or "third column"; order is chosen at query time.
4. **Every table has a primary key** that identifies each row uniquely (topic 8).

Rules 3 and 4 together are why a user never needs to know where a row is physically stored: rows are found by key or by value.

**Example.** These two queries return the same data from Customers; only the presentation differs.

```sql
SELECT CustomerID, Name, City
FROM Customers
WHERE City IN ('Delhi', 'Mumbai')
ORDER BY CustomerID;
```

```
CustomerID | Name        | City
-----------+-------------+-------
1          | Aarav Shah  | Mumbai
3          | Kabir Mehta | Delhi
5          | Rohan Gupta | Delhi
7          | Vikram Rao  | Mumbai
(4 row(s))
```

```sql
SELECT City, Name, CustomerID
FROM Customers
WHERE City IN ('Delhi', 'Mumbai')
ORDER BY Name DESC;
```

```
City   | Name        | CustomerID
-------+-------------+-----------
Mumbai | Vikram Rao  | 7
Delhi  | Rohan Gupta | 5
Delhi  | Kabir Mehta | 3
Mumbai | Aarav Shah  | 1
(4 row(s))
```

Same four customers, same facts. `ORDER BY` changes only how the result is shown, never the stored table.

**Nuances.**

- A table's subject is what each row *is*. Customers records a `JoinDate`, and joining is an event, but each row is a person, so it is an object table. A date column does not turn an object table into an event table.
- Mixing subjects in one table leads straight to Codd's problems: the same fact repeated on many rows (redundancy), and copies that drift apart (integrity).

**Check questions** (set and answered 22 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | Object or event, and why: Products, Customers, and a new table Deliveries (DeliveryID, OrderID, DeliveredOn, CourierName)? | Products and Customers are objects; Deliveries is an event, since each delivery happens at a point in time (`DeliveredOn`). | Correct; also asked whether a customer joining makes Customers an event (see nuances) |
| 2 | A table `ShopStuff` has CustomerName, ProductName, SupplierCity, EmployeeHireDate. Which rule does it break, and what instead? | One table, one subject: it mixes four subjects. Split it into Customers, Products, Suppliers and Employees. | Correct: "not about one subject; has customer details, product details…" |
| 3 | True or false: after a query with `ORDER BY Name DESC`, Customers is stored in reverse name order. | False. ORDER BY affects only the query's result, never the stored table. | Correct |

**How to teach it.** Show the same data in two orders first, then ask the true/false question; it targets the common ORDER BY confusion. Use a date column in an object table to test the object-versus-event idea.

### Topic 6: Columns

**Explanation.** A column is the **smallest structure** in a database and the place where data is actually stored. Three rules:

1. **A column is one characteristic of the table's subject.** In Customers, `Name`, `City` and `JoinDate` all describe the customer. A column that describes something else belongs in another table.
2. **One value per column per row, never a list.** `City` holds `Delhi`, not `Delhi, Pune`.
3. **The name says what kind of value goes in.** `City` and `OrderDate` are clear; `Info`, `Data1` or `Misc` are warning signs.

The quality of the information you get out of a database depends directly on how carefully its columns were designed and kept accurate.

**Example.** A badly designed table that keeps each order's products as one text list, built on the fly from the real data with a `WITH` clause (the real tables are not changed). Searching the list for "Black" to find Black Pepper orders:

```sql
WITH BadOrders AS (
    SELECT oi.OrderID, group_concat(p.ProductName, ', ') AS ProductList
    FROM OrderItems oi
    JOIN Products p ON p.ProductID = oi.ProductID
    WHERE oi.OrderID IN (101, 104, 107, 110)
    GROUP BY oi.OrderID
)
SELECT OrderID, ProductList
FROM BadOrders
WHERE ProductList LIKE '%Black%'
ORDER BY OrderID;
```

```
OrderID | ProductList
--------+-------------------------------------------------
101     | Assam Black Tea, Black Pepper
104     | Assam Black Tea, Turmeric Powder, Tea Infuser
107     | Assam Black Tea, Masala Chai Blend, Black Pepper
110     | Black Pepper, Green Cardamom
(4 row(s))
```

Order 104 is wrong: "Assam Black Tea" also contains "Black". With one product per row, as OrderItems really stores it, the question is exact:

```sql
SELECT oi.OrderID, p.ProductName
FROM OrderItems oi
JOIN Products p ON p.ProductID = oi.ProductID
WHERE oi.OrderID IN (101, 104, 107, 110)
  AND p.ProductName = 'Black Pepper'
ORDER BY oi.OrderID;
```

```
OrderID | ProductName
--------+-------------
101     | Black Pepper
107     | Black Pepper
110     | Black Pepper
(3 row(s))
```

**Nuances.**

- Lists in a column make searching unreliable, and counting, sorting and totalling hard. Chapter 2 goes deeper.
- `group_concat` is SQLite's function (standard SQL has `LISTAGG`, PostgreSQL `string_agg`), and SQLite does not guarantee the order of items in the list. It is used here only to build the bad example.

**Check questions** (set 22 December 2026, answered 23 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | A Products table has a column `Details` holding values like `Tea / 320 / Brahmaputra Tea Co`. Which rules does it break, and what columns would you use instead? | It packs three characteristics into one column (breaks one value per column), and the name `Details` does not say what it holds (breaks the naming rule). The parts are category, price and supplier: use `Category`, `Price` and `SupplierID`, with the supplier stored as an ID linking to Suppliers, not as a name. | Half: saw that it holds several characteristics, but named the parts as product name. The question did not say what each part was, which made it harder than intended. |
| 2 | An Employees table has a column `PhoneNumbers` holding `98200 11111, 98200 22222`. What is wrong, and name one query that becomes hard. | It holds a list. Finding the employee with a given number needs a text search, with the same false-match risk as the "Black" example. The plural name is itself a warning sign. | Correct: "contains a list; find employee by phone number" |
| 3 | Should Customers have a column `ProductName` for "the product they like most"? | A favourite product is a fact about the customer, so it can belong in Customers, but storing the product's name copies product data (redundancy). Store `FavouriteProductID` as a foreign key to Products. | Correct, with the foreign-key design proposed unprompted |

Retry, same session:

| # | Question | Answer | Learner's answer |
| --- | --- | --- | --- |
| R1 | An Orders table has a column `Info` holding `2026-11-28 / Pending / Tarun Bose`. What is wrong, and which real Orders columns replace it? | Vague name; several characteristics in one column; the employee's name belongs in Employees. Replace with `OrderDate`, `Status` and `EmployeeID`. | Correct |

**How to teach it.** Show the false match from a list column before stating the one-value rule; seeing order 104 wrongly returned makes the rule obvious. When asking a learner to split a packed column, say what each part is, or use a value whose parts are obvious.

### Topic 7: Rows

**Explanation.** A row is one unique instance of the table's subject: one customer, one product, one order.

1. **Every row has every column**, even when a value is missing. A missing value is marked **NULL** ("no value recorded") and is still part of the row.
2. **Each row is unique**, and its primary key value identifies it across the whole database.
3. **Rows have no built-in order.** "First" or "fifth" only has meaning in a sorted query result.
4. **Rows are how tables connect**: relationships are about how a row in one table matches rows in another.

**Example.** Sana Khan's city was not recorded, but her row still has the City column:

```sql
SELECT CustomerID, Name, City, JoinDate
FROM Customers
WHERE CustomerID = 6;
```

```
CustomerID | Name      | City | JoinDate
-----------+-----------+------+-----------
6          | Sana Khan | NULL | 2025-09-05
(1 row(s))
```

Her key, 6, identifies her in Orders too:

```sql
SELECT OrderID, CustomerID, OrderDate, Status
FROM Orders
WHERE CustomerID = 6;
```

```
OrderID | CustomerID | OrderDate  | Status
--------+------------+------------+----------
108     | 6          | 2026-04-17 | Delivered
(1 row(s))
```

**Nuances.**

- NULL is not zero and not an empty string; it means no value was recorded. Its behaviour in comparisons is taught in chapters 5–6.
- Two rows may share every value except the primary key; the key is what makes them different rows.
- To make "the 5th customer" meaningful, choose a sort: "the 5th customer to join".

```sql
SELECT CustomerID, Name, JoinDate
FROM Customers
ORDER BY JoinDate
LIMIT 1 OFFSET 4;   -- skip 4 rows, take 1
```

```
CustomerID | Name        | JoinDate
-----------+-------------+-----------
5          | Rohan Gupta | 2025-06-30
(1 row(s))
```

`LIMIT … OFFSET` is SQLite, PostgreSQL and MySQL; standard SQL writes `OFFSET 4 ROWS FETCH FIRST 1 ROW ONLY`. Both are taught in chapter 4.

**Check questions** (set and answered 23 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | Sana Khan's City is NULL. Does her row have 3 columns or 4? | 4. Every row has every column; NULL marks the missing value. | Correct |
| 2 | Two customers have the same Name, City and JoinDate. Allowed? How are they told apart? | Allowed; the primary key (`CustomerID`) tells them apart. | Correct; added that the key is often generated by autoincrement |
| 3 | "Show me the 5th customer in the table." What is wrong, and how would you rewrite it? | Rows have no built-in order, so "5th" means nothing until a sort is chosen: for example, the 5th customer by join date. | Correct |

**How to teach it.** Use the NULL row to show that a missing value does not shorten a row, then the "5th customer" request to test the no-order rule.

### Topic 8: Primary keys

**Explanation.** A key is a column with a special job; the two most important are the primary key and the foreign key. A **primary key** is one or more columns whose value identifies exactly one row. A one-column key is **simple** (`CustomerID`); a key of two or more columns is **composite** (`OrderID + ProductID` in OrderItems).

A primary key:

1. Identifies one row across the whole database.
2. Identifies its table: a `CustomerID` column anywhere points back to Customers.
3. Guarantees no duplicate rows (**table-level integrity**).
4. Lets other tables link to the row (topic 9).
5. Is never NULL.

Every table should have one.

**Example.** Each statement was run separately and rolled back.

```sql
INSERT INTO Customers (CustomerID, Name, City, JoinDate)
VALUES (6, 'Neha Kapoor', 'Pune', '2026-12-23');
```

```
SQL error: UNIQUE constraint failed: Customers.CustomerID
```

```sql
INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice)
VALUES (101, 1, 5, 300.00);
```

```
SQL error: UNIQUE constraint failed: OrderItems.OrderID, OrderItems.ProductID
```

A new pair is accepted:

```sql
INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice)
VALUES (101, 2, 1, 450.00);
SELECT OrderID, ProductID, Quantity FROM OrderItems WHERE OrderID = 101;
```

```
OrderID | ProductID | Quantity
--------+-----------+---------
101     | 1         | 2
101     | 2         | 1
101     | 4         | 1
(3 row(s))
```

**Nuances.**

- In a composite key, each column may repeat on its own; only the combination must be unique.
- A good key does not change. Names make poor keys because they repeat and change.
- SQLite vs the standard: in standard SQL a primary key column can never be NULL. SQLite, for historical reasons, allows NULL in a primary key column unless the column is `INTEGER PRIMARY KEY` or declared `NOT NULL`. The notes dataset declares the OrderItems key columns `NOT NULL`, so it behaves like the standard.

**Check questions** (set and answered 23 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | Write the composite primary key of OrderItems, and explain why `ProductID` alone cannot be the key. | `OrderID + ProductID`. A product appears on many orders: product 2 is on orders 102, 106, 109 and 112. | Correct |
| 2 | Could `Name` be the primary key of Customers? | No: two customers can share a name, and names change. | Correct (shared names) |
| 3 | True or false: a primary key value can be NULL if we don't know it yet. | False. NULL means unknown, so it cannot identify a row and nothing could link to it. | Correct ("false, or we could have duplicate rows") |

**How to teach it.** Let the database reject a duplicate key, then accept a new composite pair; seeing both errors and the success makes "only the combination is unique" concrete.

### Topic 9: Foreign keys

**Explanation.** To link two tables, copy the primary key of one into the other; in the second table that column is a **foreign key**. `Orders.CustomerID` is a foreign key pointing to `Customers.CustomerID`. It is "foreign" because Orders already has its own primary key (`OrderID`).

A foreign key:

1. Makes the link: each order row says which customer it belongs to.
2. Protects the link: every foreign key value must match an existing primary key value (**relationship-level integrity**). This prevents **orphan rows**, such as an order with no real customer.

**Example.** Adding an order for customer 99 fails (opening question 4). Deleting a customer who still has orders also fails:

```sql
DELETE FROM Customers WHERE CustomerID = 6;
```

```
SQL error: FOREIGN KEY constraint failed
```

A foreign key may be NULL when the column allows it, meaning "not linked to anything":

```sql
SELECT OrderID, CustomerID, EmployeeID, Status
FROM Orders
WHERE OrderID IN (108, 112);
```

```
OrderID | CustomerID | EmployeeID | Status
--------+------------+------------+----------
108     | 6          | 2          | Delivered
112     | 4          | NULL       | Pending
(2 row(s))
```

**Nuances.**

- A primary key can never be NULL; a foreign key can, unless the column is declared `NOT NULL` (as `Orders.CustomerID` is).
- NULL in a foreign key is no link, not a broken link.
- Integrity is enforced in both directions: you cannot add a row pointing at nothing, and you cannot delete a row that others still point at.
- SQLite enforces foreign keys only after `PRAGMA foreign_keys = ON`, which `run_sql.py` sets (see opening question 4).

**Check questions** (set and answered 23 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | Name the foreign key in Products, and what it points to. | `SupplierID`, pointing to `Suppliers.SupplierID`. | Correct |
| 2 | Why did deleting customer 6 fail, and what would go wrong if it were allowed? | Order 108 still points at customer 6; deleting her would leave an orphan order. | Correct |
| 3 | Why may `Orders.EmployeeID` be NULL but not `Orders.CustomerID`? | Every order is placed by a customer, but online orders have no employee. | Correct on the customer side; the online-order side was added in feedback |

**How to teach it.** Show integrity in both directions (insert for a missing customer, delete of a customer with orders), then the NULL foreign key on order 112.

### Topic 10: Views

**Explanation.** A view is a **virtual table**: a saved query that shows columns from one or more tables, called its **base tables**.

- It stores no data; the database keeps only its definition. Each use reads fresh data from the base tables.
- Tables are designed one subject each, but answers usually span subjects; a view puts them together once for reuse.
- Many systems call a view a **saved query** or just a **query**.
- Whether you can change data through a view depends on the system and the view. Standard SQL allows it for simple views (for example one table, no totals). SQLite views are read-only unless `INSTEAD OF` triggers are added. (Updatable views are beyond chapter 1.)

**Example.** All of this was run in one rolled-back transaction.

```sql
CREATE VIEW CustomerOrders AS
SELECT o.OrderID, c.Name, o.OrderDate, o.Status
FROM Orders o
JOIN Customers c ON c.CustomerID = o.CustomerID;

SELECT * FROM CustomerOrders WHERE Name LIKE 'Diya%' ORDER BY OrderID;
```

```
OrderID | Name      | OrderDate  | Status
--------+-----------+------------+----------
102     | Diya Nair | 2025-11-18 | Delivered
110     | Diya Nair | 2026-08-25 | Shipped
(2 row(s))
```

Change the name in the base table only, then query the view again:

```sql
UPDATE Customers SET Name = 'Diya N. Menon' WHERE CustomerID = 2;
SELECT * FROM CustomerOrders WHERE OrderID IN (102, 110) ORDER BY OrderID;
```

```
OrderID | Name          | OrderDate  | Status
--------+---------------+------------+----------
102     | Diya N. Menon | 2025-11-18 | Delivered
110     | Diya N. Menon | 2026-08-25 | Shipped
(2 row(s))
```

What the database stores for the view is only its query:

```sql
SELECT type, name, sql FROM sqlite_master WHERE name = 'CustomerOrders';
```

```
type | name           | sql
-----+----------------+------------------------------------------------------------------------------------------------------------------------------
view | CustomerOrders | CREATE VIEW CustomerOrders AS SELECT o.OrderID, c.Name, o.OrderDate, o.Status FROM Orders o JOIN Customers c ON c.CustomerID = o.CustomerID
(1 row(s))
```

(`sqlite_master` is SQLite's own catalogue; other systems use `INFORMATION_SCHEMA.VIEWS` or similar.)

**Nuances.**

- Chapter 1 gives only the definition. The book's view is that almost every query you write is a view, so views run through the whole book; joins come in chapters 8–9.
- Opening question 6 was answered "a read-only virtual table of a table": right that it stores no data, wrong on "one table" and on "always read-only".

**Check questions** (set 23 December 2026, answered 25 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | What are base tables? Name the base tables of `CustomerOrders`. | The tables a view draws its data from: Orders and Customers. | Correct |
| 2 | After an order's status changes in Orders, do you need to refresh the view? | No. A view is only a stored query; each use runs it against the live base tables. | Correct |
| 3 | A teammate says, "Views are read-only copies of one table." Correct the mistakes. | Not *copies*: a view stores no data, only its query. Not *one table*: it can draw on several. Not *always read-only*: that depends on the system and the view (SQLite views are read-only; simple views are updatable in standard SQL). | Fixed "one table" and said "not read-only" (should be "not always read-only"); missed "copies". The question said "both mistakes" when there were three. |

**How to teach it.** Change a base table and query the view again: the view changing by itself proves it holds no copy. When asking the learner to correct a sentence, do not state how many mistakes it has unless the count is right.

### Topic 11: One-to-one relationships

**Explanation.** Two tables are related when rows in one can be matched with rows in the other. There are three kinds: one-to-one, one-to-many and many-to-many.

In a **one-to-one** relationship, each row in the first table matches at most one row in the second, and each row in the second matches exactly one row in the first.

- One table is the **primary table**, the other the **secondary table**.
- The link is made by copying the primary table's key into the secondary table as a foreign key. In nearly all cases that column is **also the secondary table's primary key**, which is what prevents a second matching row.
- The **primary** table is the one whose rows can exist on their own. A secondary row cannot be added unless its primary row already exists.
- One-to-one is rare. It usually comes from splitting a table in two for **confidentiality**, so that access to the sensitive part can be restricted.

**Example.** The notes dataset has no one-to-one pair, so a temporary `EmployeePay` table was created and rolled back. **The salary figures are invented for the example.**

```sql
CREATE TABLE EmployeePay (
    EmployeeID    INTEGER PRIMARY KEY REFERENCES Employees (EmployeeID),
    MonthlySalary DECIMAL(10,2) NOT NULL
);
INSERT INTO EmployeePay VALUES (1, 85000), (2, 52000), (3, 50000);
SELECT e.EmployeeID, e.Name, p.MonthlySalary
FROM Employees e LEFT JOIN EmployeePay p ON p.EmployeeID = e.EmployeeID
ORDER BY e.EmployeeID;
```

```
EmployeeID | Name        | MonthlySalary
-----------+-------------+--------------
1          | Anita Joshi | 85000
2          | Farhan Ali  | 52000
3          | Priya Menon | 50000
4          | Tarun Bose  | NULL
(4 row(s))
```

Tarun Bose has no pay row, which is allowed: a primary row can exist alone. A second pay row for employee 1 failed with `UNIQUE constraint failed: EmployeePay.EmployeeID`, and a pay row for employee 99 failed with `FOREIGN KEY constraint failed`. (`LEFT JOIN` is taught in chapter 9.)

**Nuances.**

- The shared column has two jobs: as primary key it stops duplicates; as foreign key it stops orphans.
- Choose the primary table by asking which rows can exist without a match on the other side.

**Check questions** (set and answered 25 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | In `EmployeePay`, which table is primary and which secondary, and why? | Employees is primary, EmployeePay secondary: an employee can exist without a pay row, but a pay row cannot exist without its employee. | Correct ("salary can't create an employee") |
| 2 | `EmployeeID` in EmployeePay has two jobs. What are they, and which stops two pay rows for one employee? | Primary key and foreign key; the primary key job stops duplicates. | Correct |
| 3 | Give a real-life reason, other than salary, to split a table one-to-one. | Any sensitive data kept apart for restricted access: bank details, medical records, ID documents. | Correct (bank details) |

**How to teach it.** Build a small confidential table, then show the two failures (duplicate, orphan) and the allowed missing row.

### Topic 12: One-to-many relationships

**Explanation.** In a **one-to-many** relationship, one row in the first table can match many rows in the second, but each row in the second matches only one row in the first. It is the most common kind.

- The foreign key always goes on the **"many" side**: copy the key of the "one" table into the "many" table.
- The reverse would not work, because a column holds one value (topic 6). Each order has room for one `CustomerID`; a customer row would need a list of OrderIDs.

**Example.** Customers → Orders.

```sql
SELECT CustomerID, Name FROM Customers WHERE CustomerID = 1;
SELECT OrderID, CustomerID, OrderDate FROM Orders WHERE CustomerID = 1 ORDER BY OrderID;
```

```
CustomerID | Name
-----------+-----------
1          | Aarav Shah
(1 row(s))

OrderID | CustomerID | OrderDate
--------+------------+-----------
101     | 1          | 2025-11-03
103     | 1          | 2025-12-09
107     | 1          | 2026-03-05
(3 row(s))
```

**Nuances.**

- "Many" includes zero: Vikram Rao and Zoya Das have no orders yet.
- The notes dataset has five one-to-many links: Customers → Orders, Employees → Orders, Orders → OrderItems, Products → OrderItems, Suppliers → Products. Employees → Employees (`ManagerID`) is a sixth.
- A table can be in a one-to-many relationship with itself (**self-referencing**): a manager row is the "one", the staff rows are the "many". Joining a table to itself is taught in chapter 8.
- Repeating columns such as `Order1`, `Order2`, `Order3` are the wrong fix: they cap the number, leave empty columns, and make searching mean checking every column.

**Check questions** (set and answered 25 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | Find two other one-to-many relationships in the dataset, with the "one" table, "many" table and foreign key. | Any two of: Orders → OrderItems (`OrderID`), Suppliers → Products (`SupplierID`), Employees → Orders (`EmployeeID`), Products → OrderItems (`ProductID`). | Correct (Orders → OrderItems, Suppliers → Products) |
| 2 | Why not add `Order1`, `Order2`, `Order3` to Customers? Two problems. | A fourth order has nowhere to go; customers with fewer orders leave empty columns; finding who placed an order means searching three columns. | Correct (limit and wasted columns; also called the names unclear) |
| 3 | `ManagerID` in Employees points to another Employees row. Which is the "one" side and which the "many"? | Both are Employees: the manager's row is the one, the staff rows are the many. | Correct |

**How to teach it.** Show one customer and her orders, then ask why the key cannot go the other way; the one-value-per-column rule answers it.

### Topic 13: Many-to-many relationships

**Explanation.** In a **many-to-many** relationship, one row in the first table matches many rows in the second, and one row in the second matches many rows in the first: an order holds many products, and a product is on many orders.

- A foreign key cannot go on either side, because each side would need a list. A many-to-many left like that is **unresolved**.
- The fix is a **linking table** built from a copy of each table's primary key. Those columns have two jobs: **together** they form the linking table's composite primary key; **separately** each is a foreign key to its own table.
- The linking table turns one many-to-many into two one-to-many relationships: Orders → OrderItems ← Products.
- A linking table can store **facts about the link itself**, such as quantity and price charged, and often records an event.

**Example.** OrderItems is the linking table.

```sql
SELECT oi.OrderID, oi.ProductID, p.ProductName, oi.Quantity, oi.UnitPrice,
       p.Price AS ListPriceNow
FROM OrderItems oi
JOIN Products p ON p.ProductID = oi.ProductID
WHERE oi.OrderID = 101 OR oi.ProductID = 5
ORDER BY oi.OrderID, oi.ProductID;
```

```
OrderID | ProductID | ProductName     | Quantity | UnitPrice | ListPriceNow
--------+-----------+-----------------+----------+-----------+-------------
101     | 1         | Assam Black Tea | 2        | 300       | 320
101     | 4         | Black Pepper    | 1        | 180       | 180
102     | 5         | Green Cardamom  | 1        | 620       | 650
105     | 5         | Green Cardamom  | 2        | 650       | 650
110     | 5         | Green Cardamom  | 1        | 650       | 650
(5 row(s))
```

Order 101 has many products; Green Cardamom is on many orders. `UnitPrice` belongs to the link: order 102 sold cardamom at 620 while today's list price is 650.

**Nuances.**

- Putting a few columns of one table into the other does not resolve a many-to-many; it creates lists or repeated columns and integrity problems.
- The linking table's key (`OrderID + ProductID`) allows one row per pair. If the same pair can legitimately occur twice (a student retaking a course), the key needs another column such as the term; that is a chapter 2 design question.

**Check questions** (set and answered 25 December 2026):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | Customers–Orders and Orders–Products: which is one-to-many, which many-to-many, and which table makes the many-to-many work? | Customers–Orders is one-to-many; Orders–Products is many-to-many, resolved by OrderItems. | Half: many-to-many and OrderItems right, but called Customers–Orders one-to-one |
| 2 | In OrderItems, `OrderID` and `ProductID` each have two jobs. Name them. | Together the composite primary key; separately each a foreign key. | Correct |
| 3 | Students and Courses: design the linking table, its key columns and one extra column about the link. | For example `StudentCourses (StudentID, CourseID, Grade)` with key `StudentID + CourseID`; Grade describes the link. | Correct: `StudentCourses (StudentID, CourseID, Grade, DateTaken)` |

Retry, same session:

| # | Question | Answer | Learner's answer |
| --- | --- | --- | --- |
| R1 | One-to-one, one-to-many or many-to-many, with evidence: (a) Customers–Orders (b) Employees–EmployeePay (c) Suppliers–Products | (a) One-to-many: Aarav Shah has three orders. (b) One-to-one: the shared key allows at most one pay row per employee. (c) One-to-many: a supplier supplies many products, each product has at most one supplier. | Correct (evidence for (b) not given) |

**How to teach it.** Show one order with many products and one product on many orders in the same result, then point at the columns that describe the link itself.

### Topic 14: Why learn this, and how database theory differs from database design

**Explanation.**

- The book's case for learning the relational model (written in 2018): it is the most widely used data model; most business data is kept in relational databases; it has lasted over 40 years through object-oriented programs, the web and the cloud; nearly all commercial DBMS software is relational (though purists such as C. J. Date and Fabian Pascal question whether any of it is truly relational).
- Knowing the model makes it easier to build applications on a database, makes an RDBMS's tools feel intuitive, and is the foundation for SQL, the standard language for relational databases.
- For a job in the database field the book recommends knowing how to design a relational database and implement it in a popular RDBMS, plus some web development experience.
- **Database theory** is the principles and rules of the relational model. It guarantees a structurally sound database in which every action on the data has predictable results.
- **Database design** is a structured, step-by-step method for building a database. It ensures the data is accurate and consistent, so information retrieved from it can be trusted.
- Theory is worth studying for enterprise-wide systems, large web commerce databases, data warehousing or high-end consulting; most people building databases are well served by a solid design method.
- Designing a database is relatively easy; implementing it in a specific RDBMS on a specific platform is harder.

**Example.** Theory giving predictable results: the foreign-key rule guarantees every order has a real customer, so a count of orders with no matching customer must be 0.

```sql
SELECT COUNT(*) AS OrphanOrders
FROM Orders o
WHERE NOT EXISTS (SELECT 1 FROM Customers c WHERE c.CustomerID = o.CustomerID);
```

```
OrphanOrders
------------
0
(1 row(s))
```

(`NOT EXISTS` is taught in chapter 11.)

**Nuances.**

- "Relational will not be replaced" is the author's opinion as of 2018. NoSQL systems have grown since (see "Beyond the book" under topic 3), but relational databases and SQL remain central.

**Check questions** (set and answered 25 December 2026; the learner treated this topic as low priority):

| # | Question | Answer | Learner's first answer |
| --- | --- | --- | --- |
| 1 | The difference between database theory and database design, one sentence each. | Theory: the principles and rules of the relational model. Design: a step-by-step method for building a sound database. | Correct |
| 2 | Which does the book say most people need, and who should go further into theory? | A design method; theory for those building enterprise-wide, web commerce or data warehouse systems, and high-end consultants. | Correct in outline ("people building production-grade databases") |
| 3 | Which is harder: designing a database or implementing it in a particular RDBMS? | Implementing it. | Correct |

**How to teach it.** Keep it short; it is motivation, not technique. The theory-versus-design table is the one thing worth retaining.

## Chapter test

Twelve mixed questions, set on 25 December 2026, to be answered from memory. Several retest logged mistakes. The model answers and the learner's answers are added after the attempt.

1. In one sentence each: what is a table, a row, and a column?
2. Saffron's row in Products has `SupplierID = 2`. Someone runs `DELETE FROM Suppliers WHERE SupplierID = 2;`. What happens, and why?
3. True or false, with a reason: "A database with one table and no foreign keys isn't relational, because nothing is related to anything."
4. What is wrong with `Courses (CourseID, CourseName, StudentNames)`, where StudentNames holds `'Asha, Ravi, Meena'`? Which tables would you have instead?
5. A view `OpenOrders` shows orders whose Status is Pending or Shipped. Order 112 is then updated to Delivered in Orders. Does 112 still appear in the view? Why?
6. Name the three problems Codd designed the relational model to fix.
7. Each night a company copies the day's sales totals into a separate database for reports. Which kind of database is that? Describe its data in two points.
8. Patients and Doctors: a patient sees many doctors and a doctor sees many patients. What kind of relationship is it? Design the missing table: name, key columns, one extra column.
9. Each country has exactly one capital, and each capital belongs to one country. What kind of relationship is it? A new country might not have chosen its capital yet: which table is primary, and why?
10. Name one thing the shop database cannot tell you, and what table or column you would add so it could.
11. Is a pile of unlabelled voice notes on your phone a database? Why or why not?
12. Can a primary key be NULL? Can a foreign key? For the one that can, give a real example from the notes dataset.
