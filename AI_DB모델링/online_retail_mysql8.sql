-- Run once on MySQL 8 with a new sample schema name.
CREATE DATABASE online_retail_sample CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_as_cs;
USE online_retail_sample;

CREATE TABLE customers (
    customer_id INT UNSIGNED NOT NULL,
    PRIMARY KEY (customer_id)
) ENGINE = InnoDB;

CREATE TABLE products (
    stock_code VARCHAR(32) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (stock_code)
) ENGINE = InnoDB;

CREATE TABLE orders (
    invoice_no VARCHAR(32) NOT NULL,
    invoice_date DATETIME NOT NULL,
    customer_id INT UNSIGNED NOT NULL,
    PRIMARY KEY (invoice_no),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
) ENGINE = InnoDB;

CREATE TABLE order_items (
    invoice_no VARCHAR(32) NOT NULL,
    line_no INT UNSIGNED NOT NULL,
    stock_code VARCHAR(32) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(13,3) NOT NULL,
    PRIMARY KEY (invoice_no, line_no),
    CONSTRAINT fk_items_order
        FOREIGN KEY (invoice_no) REFERENCES orders (invoice_no),
    CONSTRAINT fk_items_product
        FOREIGN KEY (stock_code) REFERENCES products (stock_code),
    CONSTRAINT chk_items_quantity CHECK (quantity > 0),
    CONSTRAINT chk_items_unit_price CHECK (unit_price > 0)
) ENGINE = InnoDB;

START TRANSACTION;

INSERT INTO customers (customer_id) VALUES (17850);

INSERT INTO products (stock_code, product_name) VALUES
    ('22633', 'HAND WARMER UNION JACK'),
    ('22632', 'HAND WARMER RED POLKA DOT');

INSERT INTO orders (invoice_no, invoice_date, customer_id) VALUES
    ('536366', '2010-12-01 08:28:00', 17850),
    ('536372', '2010-12-01 09:01:00', 17850);

-- line_no follows the CSV row order within each invoice.
INSERT INTO order_items (invoice_no, line_no, stock_code, quantity, unit_price) VALUES
    ('536366', 1, '22633', 6, 1.85),
    ('536366', 2, '22632', 6, 1.85),
    ('536372', 1, '22632', 6, 1.85),
    ('536372', 2, '22633', 6, 1.85);

COMMIT;

SELECT
    o.invoice_no,
    o.invoice_date,
    o.customer_id,
    COUNT(*) AS detail_count,
    SUM(i.quantity * i.unit_price) AS total_gbp
FROM orders AS o
JOIN order_items AS i ON i.invoice_no = o.invoice_no
GROUP BY o.invoice_no, o.invoice_date, o.customer_id
ORDER BY o.invoice_no;
