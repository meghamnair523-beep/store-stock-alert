
-- Store Product Stock Management

-- Create Products Table
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100),
    stock_quantity INTEGER,
    reorder_level INTEGER,
    status VARCHAR(20)
);

-- Insert Sample Products
INSERT INTO products VALUES
(1, 'Laptop', 5, 10, 'Active'),
(2, 'Mouse', 3, 15, 'Active'),
(3, 'Keyboard', 20, 10, 'Active'),
(4, 'Monitor', 2, 8, 'Active'),
(5, 'Printer', 4, 5, 'Inactive'),
(6, 'Headphones', 6, 12, 'Active');

-- Display Products Below Reorder Level
SELECT
    product_id,
    product_name,
    stock_quantity,
    reorder_level,
    (reorder_level - stock_quantity) AS shortage
FROM products
WHERE status = 'Active'
AND stock_quantity < reorder_level
ORDER BY shortage DESC;
