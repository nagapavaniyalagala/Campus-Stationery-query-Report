PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name TEXT NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category_id INTEGER NOT NULL,
    unit_price INTEGER NOT NULL CHECK (unit_price >= 0),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price INTEGER NOT NULL CHECK (unit_price >= 0),
    sale_date TEXT NOT NULL,
    region TEXT,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    CHECK (length(sale_date) = 10)
);

INSERT INTO categories (category_id, category_name) VALUES
(1, 'Stationery'),
(2, 'Notebooks'),
(3, 'Art Supplies');

INSERT INTO products (product_id, product_name, category_id, unit_price) VALUES
(101, 'Blue Pen', 1, 10),
(102, 'Pencil', 1, 5),
(103, 'A4 Notebook', 2, 60),
(104, 'Pocket Diary', 2, 45),
(105, 'Colour Pencils', 3, 80),
(106, 'Watercolour Set', 3, 150);

-- 15 synthetic sales. One sale has a missing region (NULL).
-- Product 106 is intentionally unsold.
INSERT INTO sales (sale_id, product_id, quantity, unit_price, sale_date, region) VALUES
(1, 101, 10, 10, '2026-11-01', 'North'),
(2, 102, 20, 5, '2026-11-01', 'South'),
(3, 103, 5, 60, '2026-11-02', 'East'),
(4, 104, 4, 45, '2026-11-02', 'West'),
(5, 105, 3, 80, '2026-11-03', 'North'),
(6, 101, 8, 10, '2026-11-03', 'South'),
(7, 103, 7, 60, '2026-11-04', 'North'),
(8, 102, 15, 5, '2026-11-04', NULL),
(9, 104, 6, 45, '2026-11-05', 'East'),
(10, 105, 2, 80, '2026-11-05', 'West'),
(11, 101, 12, 10, '2026-11-06', 'East'),
(12, 103, 3, 60, '2026-11-06', 'South'),
(13, 104, 5, 45, '2026-11-07', 'North'),
(14, 102, 18, 5, '2026-11-07', 'West'),
(15, 105, 4, 80, '2026-11-08', 'South');
