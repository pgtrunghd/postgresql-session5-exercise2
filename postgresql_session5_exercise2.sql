CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_id INT,
    quantity INT NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO
    products (product_id, product_name, category)
VALUES
    (1, 'Laptop Dell', 'Electronics'),
    (2, 'IPhone 15', 'Electronics'),
    (3, 'Bàn học gỗ', 'Furniture'),
    (4, 'Ghế xoay', 'Furniture');

INSERT INTO
    orders (order_id, product_id, quantity, total_price)
VALUES
    (101, 1, 2, 2200),
    (102, 2, 3, 3300),
    (103, 3, 5, 2500),
    (104, 4, 4, 1600),
    (105, 1, 1, 1100);

SELECT
    SUM(o.total_price * o.quantity) as total_revenue,
    p.product_name as product_name
FROM
    orders o
    JOIN products p ON o.product_id = p.product_id
GROUP BY
    p.product_name
HAVING
    SUM(o.total_price * o.quantity) = (
        SELECT
            MAX(revenue_per_product)
        FROM
            (
                SELECT
                    SUM(total_price * quantity) as revenue_per_product
                FROM
                    orders
                GROUP BY
                    product_id
            )
    );

SELECT
    SUM(o.total_price * o.quantity) as total_revenue,
    p.category
FROM
    orders o
    JOIN products p ON o.product_id = p.product_id
GROUP BY
    p.category
