# Notes dataset

The teaching notes use one small, original dataset: a tea and spice shop with six tables and 58 rows. It was built and checked in SQLite 3.53 on 6 December 2026, with no foreign key or integrity errors.

Practice does not use this dataset. Practice problems come from the book and run on the book's own sample databases, whose schemas are in the book's Appendix B.

## How the tables connect

![Notes dataset schema: six tables linked by six foreign keys](img/notes-dataset-schema.png)

Orders sit in the middle: each order belongs to one customer and is taken by at most one employee. OrderItems links orders to products, so one order can hold many products and one product can appear on many orders.

## Tables

| Table | Rows | One row is | Primary key |
| --- | --- | --- | --- |
| Suppliers | 4 | A company that supplies products | SupplierID |
| Customers | 8 | A person who can place orders | CustomerID |
| Employees | 4 | A staff member who takes orders | EmployeeID |
| Products | 8 | An item the shop sells | ProductID |
| Orders | 12 | One order placed by one customer on one date | OrderID |
| OrderItems | 22 | One product on one order | OrderID + ProductID |

An order's amount is not stored. It is calculated as Quantity × UnitPrice, summed over the order's items. The diagnostic used a simpler Orders table with an Amount column; the notes use this design from chapter 4 onward.

## Built-in teaching cases

The data is small on purpose, and specific rows are planted so every topic has a visible example. Each case below was confirmed by running a query.

| Case | Rows | Teaches |
| --- | --- | --- |
| Customer with no city (NULL) | Sana Khan | How NULL behaves in comparisons |
| Customers with no orders | Vikram Rao, Zoya Das | OUTER JOIN, "never ordered" problems |
| Product never ordered | Saffron | OUTER JOIN, NOT EXISTS |
| Supplier with no products | Deccan Foods | OUTER JOIN from the other side |
| Product with no supplier (NULL foreign key) | Tea Infuser | Optional relationships |
| Employee with no orders | Tarun Bose | OUTER JOIN, NOT IN and its NULL trap |
| Order with no employee (NULL foreign key) | Order 112, placed online | Rows an INNER JOIN drops |
| Cities shared by customers and suppliers | Kochi, Pune | UNION, INTERSECT, EXCEPT |
| Customers who bought both Assam Black Tea and Masala Chai Blend | Aarav Shah, Rohan Gupta | "AND" problems across rows |
| Employees who report to another employee | Farhan Ali, Priya Menon, Tarun Bose | Joining a table to itself |
| Price charged differs from the current list price | Orders 101 and 102 | Why the price is stored on the order line |
| Orders spread over two years | 3 in 2025, 9 in 2026 | Date filters, grouping by period |
| Four order statuses | Pending, Shipped, Delivered, Cancelled | Filtering, CASE, conditional totals |

## Schema

These statements create the six empty tables. They are written for SQLite and use standard SQL types, so they need only small changes for PostgreSQL, MySQL or SQL Server. The full script with the data is `dataset/notes_dataset.sql`; `dataset/build_db.py` builds the database from it.

```sql
CREATE TABLE Suppliers (
    SupplierID   INTEGER      PRIMARY KEY,
    SupplierName VARCHAR(50)  NOT NULL,
    City         VARCHAR(30)  NOT NULL
);

CREATE TABLE Customers (
    CustomerID   INTEGER      PRIMARY KEY,
    Name         VARCHAR(50)  NOT NULL,
    City         VARCHAR(30),             -- NULL = city not recorded
    JoinDate     DATE         NOT NULL
);

CREATE TABLE Employees (
    EmployeeID   INTEGER      PRIMARY KEY,
    Name         VARCHAR(50)  NOT NULL,
    ManagerID    INTEGER      REFERENCES Employees (EmployeeID),  -- NULL = no manager
    HireDate     DATE         NOT NULL
);

CREATE TABLE Products (
    ProductID    INTEGER      PRIMARY KEY,
    ProductName  VARCHAR(50)  NOT NULL,
    Category     VARCHAR(20)  NOT NULL,
    Price        DECIMAL(8,2) NOT NULL CHECK (Price > 0),          -- current list price, rupees
    SupplierID   INTEGER      REFERENCES Suppliers (SupplierID)    -- NULL = no supplier on file
);

CREATE TABLE Orders (
    OrderID      INTEGER      PRIMARY KEY,
    CustomerID   INTEGER      NOT NULL REFERENCES Customers (CustomerID),
    EmployeeID   INTEGER      REFERENCES Employees (EmployeeID),   -- NULL = placed online
    OrderDate    DATE         NOT NULL,
    Status       VARCHAR(10)  NOT NULL
                 CHECK (Status IN ('Pending', 'Shipped', 'Delivered', 'Cancelled'))
);

CREATE TABLE OrderItems (
    OrderID      INTEGER      NOT NULL REFERENCES Orders (OrderID),
    ProductID    INTEGER      NOT NULL REFERENCES Products (ProductID),
    Quantity     INTEGER      NOT NULL CHECK (Quantity > 0),
    UnitPrice    DECIMAL(8,2) NOT NULL CHECK (UnitPrice > 0),      -- price charged on that order
    PRIMARY KEY (OrderID, ProductID)
);
```

## Data

Every row of all six tables is listed here, so any query result can be checked by eye. Prices are in rupees and dates are year-month-day.

### Suppliers

| SupplierID | SupplierName | City |
| --- | --- | --- |
| 1 | Brahmaputra Tea Co | Guwahati |
| 2 | Malabar Traders | Kochi |
| 3 | Himalaya Organics | Dehradun |
| 4 | Deccan Foods | Pune |

### Customers

| CustomerID | Name | City | JoinDate |
| --- | --- | --- | --- |
| 1 | Aarav Shah | Mumbai | 2024-03-15 |
| 2 | Diya Nair | Kochi | 2024-07-02 |
| 3 | Kabir Mehta | Delhi | 2025-01-20 |
| 4 | Meera Iyer | Chennai | 2025-04-11 |
| 5 | Rohan Gupta | Delhi | 2025-06-30 |
| 6 | Sana Khan | NULL | 2025-09-05 |
| 7 | Vikram Rao | Mumbai | 2026-02-14 |
| 8 | Zoya Das | Pune | 2026-05-01 |

### Employees

| EmployeeID | Name | ManagerID | HireDate |
| --- | --- | --- | --- |
| 1 | Anita Joshi | NULL | 2023-01-10 |
| 2 | Farhan Ali | 1 | 2024-02-01 |
| 3 | Priya Menon | 1 | 2024-08-19 |
| 4 | Tarun Bose | 2 | 2026-03-01 |

### Products

| ProductID | ProductName | Category | Price | SupplierID |
| --- | --- | --- | --- | --- |
| 1 | Assam Black Tea | Tea | 320.00 | 1 |
| 2 | Darjeeling Green Tea | Tea | 450.00 | 1 |
| 3 | Masala Chai Blend | Tea | 280.00 | 3 |
| 4 | Black Pepper | Spice | 180.00 | 2 |
| 5 | Green Cardamom | Spice | 650.00 | 2 |
| 6 | Turmeric Powder | Spice | 120.00 | 3 |
| 7 | Tea Infuser | Accessory | 240.00 | NULL |
| 8 | Saffron | Spice | 900.00 | 2 |

### Orders

| OrderID | CustomerID | EmployeeID | OrderDate | Status |
| --- | --- | --- | --- | --- |
| 101 | 1 | 2 | 2025-11-03 | Delivered |
| 102 | 2 | 3 | 2025-11-18 | Delivered |
| 103 | 1 | 2 | 2025-12-09 | Delivered |
| 104 | 3 | 2 | 2026-01-14 | Delivered |
| 105 | 4 | 3 | 2026-02-02 | Delivered |
| 106 | 5 | 3 | 2026-02-20 | Cancelled |
| 107 | 1 | 3 | 2026-03-05 | Delivered |
| 108 | 6 | 2 | 2026-04-17 | Delivered |
| 109 | 3 | 1 | 2026-06-08 | Delivered |
| 110 | 2 | 2 | 2026-08-25 | Shipped |
| 111 | 5 | 3 | 2026-10-12 | Shipped |
| 112 | 4 | NULL | 2026-11-28 | Pending |

### OrderItems

| OrderID | ProductID | Quantity | UnitPrice |
| --- | --- | --- | --- |
| 101 | 1 | 2 | 300.00 |
| 101 | 4 | 1 | 180.00 |
| 102 | 2 | 1 | 450.00 |
| 102 | 5 | 1 | 620.00 |
| 103 | 3 | 3 | 280.00 |
| 104 | 1 | 1 | 320.00 |
| 104 | 6 | 2 | 120.00 |
| 104 | 7 | 1 | 240.00 |
| 105 | 5 | 2 | 650.00 |
| 106 | 2 | 2 | 450.00 |
| 107 | 1 | 1 | 320.00 |
| 107 | 3 | 1 | 280.00 |
| 107 | 4 | 2 | 180.00 |
| 108 | 6 | 5 | 120.00 |
| 109 | 2 | 1 | 450.00 |
| 109 | 7 | 2 | 240.00 |
| 110 | 4 | 3 | 180.00 |
| 110 | 5 | 1 | 650.00 |
| 111 | 1 | 4 | 320.00 |
| 111 | 3 | 2 | 280.00 |
| 112 | 2 | 1 | 450.00 |
| 112 | 6 | 1 | 120.00 |
