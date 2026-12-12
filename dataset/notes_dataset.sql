-- Notes dataset for the SQL Learning Log: a small tea-and-spice shop.
-- Original teaching data (not from the book). Written for SQLite; standard SQL types.
-- Version 1, 2026-12-06.
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS OrderItems;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Suppliers;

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

INSERT INTO Suppliers (SupplierID, SupplierName, City) VALUES
    (1, 'Brahmaputra Tea Co', 'Guwahati'),
    (2, 'Malabar Traders',    'Kochi'),
    (3, 'Himalaya Organics',  'Dehradun'),
    (4, 'Deccan Foods',       'Pune');

INSERT INTO Customers (CustomerID, Name, City, JoinDate) VALUES
    (1, 'Aarav Shah',  'Mumbai',  '2024-03-15'),
    (2, 'Diya Nair',   'Kochi',   '2024-07-02'),
    (3, 'Kabir Mehta', 'Delhi',   '2025-01-20'),
    (4, 'Meera Iyer',  'Chennai', '2025-04-11'),
    (5, 'Rohan Gupta', 'Delhi',   '2025-06-30'),
    (6, 'Sana Khan',   NULL,      '2025-09-05'),
    (7, 'Vikram Rao',  'Mumbai',  '2026-02-14'),
    (8, 'Zoya Das',    'Pune',    '2026-05-01');

INSERT INTO Employees (EmployeeID, Name, ManagerID, HireDate) VALUES
    (1, 'Anita Joshi', NULL, '2023-01-10'),
    (2, 'Farhan Ali',  1,    '2024-02-01'),
    (3, 'Priya Menon', 1,    '2024-08-19'),
    (4, 'Tarun Bose',  2,    '2026-03-01');

INSERT INTO Products (ProductID, ProductName, Category, Price, SupplierID) VALUES
    (1, 'Assam Black Tea',      'Tea',       320.00, 1),
    (2, 'Darjeeling Green Tea', 'Tea',       450.00, 1),
    (3, 'Masala Chai Blend',    'Tea',       280.00, 3),
    (4, 'Black Pepper',         'Spice',     180.00, 2),
    (5, 'Green Cardamom',       'Spice',     650.00, 2),
    (6, 'Turmeric Powder',      'Spice',     120.00, 3),
    (7, 'Tea Infuser',          'Accessory', 240.00, NULL),
    (8, 'Saffron',              'Spice',     900.00, 2);

INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES
    (101, 1, 2,    '2025-11-03', 'Delivered'),
    (102, 2, 3,    '2025-11-18', 'Delivered'),
    (103, 1, 2,    '2025-12-09', 'Delivered'),
    (104, 3, 2,    '2026-01-14', 'Delivered'),
    (105, 4, 3,    '2026-02-02', 'Delivered'),
    (106, 5, 3,    '2026-02-20', 'Cancelled'),
    (107, 1, 3,    '2026-03-05', 'Delivered'),
    (108, 6, 2,    '2026-04-17', 'Delivered'),
    (109, 3, 1,    '2026-06-08', 'Delivered'),
    (110, 2, 2,    '2026-08-25', 'Shipped'),
    (111, 5, 3,    '2026-10-12', 'Shipped'),
    (112, 4, NULL, '2026-11-28', 'Pending');

INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice) VALUES
    (101, 1, 2, 300.00), (101, 4, 1, 180.00),
    (102, 2, 1, 450.00), (102, 5, 1, 620.00),
    (103, 3, 3, 280.00),
    (104, 1, 1, 320.00), (104, 6, 2, 120.00), (104, 7, 1, 240.00),
    (105, 5, 2, 650.00),
    (106, 2, 2, 450.00),
    (107, 1, 1, 320.00), (107, 3, 1, 280.00), (107, 4, 2, 180.00),
    (108, 6, 5, 120.00),
    (109, 2, 1, 450.00), (109, 7, 2, 240.00),
    (110, 4, 3, 180.00), (110, 5, 1, 650.00),
    (111, 1, 4, 320.00), (111, 3, 2, 280.00),
    (112, 2, 1, 450.00), (112, 6, 1, 120.00);
