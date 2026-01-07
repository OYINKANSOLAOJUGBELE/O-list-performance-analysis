-- Create the database
CREATE DATABASE olist;

-- Use the database
USE olist;

## Create tables and import data
##Create tables
-- Table 1 Orders

CREATE TABLE orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    order_status VARCHAR(20),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME
);

-- TABLE 2: Order Items

CREATE TABLE order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    PRIMARY KEY (order_id, order_item_id)
);

-- TABLE 3: Order Payments

CREATE TABLE order_payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(20),
    payment_installments INT,
    payment_value DECIMAL(10,2),
    PRIMARY KEY (order_id, payment_sequential)
);

-- TABLE 4: Order Reviews

CREATE TABLE order_reviews (
    review_id VARCHAR(50) PRIMARY KEY,
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title VARCHAR(255),
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME
);

-- TABLE 5: Customers

CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix VARCHAR(10),
    customer_city VARCHAR(100),
    customer_state VARCHAR(2)
);

-- TABLE 6: Sellers

CREATE TABLE sellers (
    seller_id VARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix VARCHAR(10),
    seller_city VARCHAR(100),
    seller_state VARCHAR(2)
);

-- TABLE 7: Products

CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name VARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);

-- TABLE 8: Geolocation

CREATE TABLE geolocation (
    geolocation_zip_code_prefix VARCHAR(10),
    geolocation_lat DECIMAL(10,6),
    geolocation_lng DECIMAL(10,6),
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(2)
);

-- TABLE 9: Product Category Translation

CREATE TABLE product_category_translation (
    product_category_name VARCHAR(100) PRIMARY KEY,
    product_category_name_english VARCHAR(100)
);
-- Enable local infile first
SET GLOBAL local_infile = 1;

-- Import Orders
LOAD DATA LOCAL INFILE  'C:/Users/user/OneDrive/Documents/MySQLData/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_status, order_purchase_timestamp, 
 order_approved_at, order_delivered_carrier_date, 
 order_delivered_customer_date, order_estimated_delivery_date);
 
 -- Import Order Items
 LOAD DATA LOCAL INFILE "C:/Users/user/OneDrive/Documents/MySQLData/olist_order_items_dataset.csv"
INTO TABLE order_items
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Import Order Payments
LOAD DATA LOCAL INFILE 'C:/Users/user/OneDrive/Documents/MySQLData/olist_order_payments_dataset.csv'
INTO TABLE order_payments
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- Import Order Reviews
LOAD DATA LOCAL INFILE 'C:/Users/user/OneDrive/Documents/MySQLData/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- Import Customers
LOAD DATA LOCAL INFILE 'C:/Users/user/OneDrive/Documents/MySQLData/olist_customers_dataset.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Import Sellers
LOAD DATA LOCAL INFILE 'C:/Users/user/OneDrive/Documents/MySQLData/olist_sellers_dataset.csv'
INTO TABLE sellers
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- Import Products
LOAD DATA LOCAL INFILE 'C:/Users/user/OneDrive/Documents/MySQLData/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- Import Geolocation
LOAD DATA LOCAL INFILE 'C:/Users/user/OneDrive/Documents/MySQLData/olist_geolocation_dataset.csv'
INTO TABLE geolocation
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Import Category Translation
LOAD DATA LOCAL INFILE 'C:/Users/user/OneDrive/Documents/MySQLData/product_category_name_translation.csv'
INTO TABLE product_category_translation
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Verify Import
-- Check record counts
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM order_payments;
SELECT COUNT(*) FROM customers;

-- Check for Duplicate Records

SELECT order_id, COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Handle Missing Values 

SELECT order_status, COUNT(*)
FROM orders
WHERE order_delivered_customer_date IS NULL
GROUP BY order_status;

-- Create Clean Orders View (Core Table)
CREATE OR REPLACE VIEW vw_orders_clean AS
SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    DATE(o.order_purchase_timestamp) AS order_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    /* Delivery time in days */
    CASE 
        WHEN o.order_delivered_customer_date IS NOT NULL 
        THEN DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp)
        ELSE NULL
    END AS delivery_days

FROM orders o;

-- Aggregate Payments 

CREATE OR REPLACE VIEW vw_payments_agg AS
SELECT
    order_id,
    SUM(payment_value) AS total_payment_value
FROM order_payments
GROUP BY order_id;

-- Create Order Items View
CREATE OR REPLACE VIEW vw_order_items_clean AS
SELECT
    order_id,
    product_id,
    seller_id,
    price,
    freight_value
FROM order_items;

-- Create Product View
CREATE OR REPLACE VIEW vw_products_clean AS
SELECT
    product_id,
    product_category_name
FROM products;

-- Create Customer View
CREATE OR REPLACE VIEW vw_customers_clean AS
SELECT
    customer_id,
    customer_unique_id,
    customer_state,
    customer_city
FROM customers;


CREATE OR REPLACE VIEW vw_order_revenue AS
SELECT
    order_id,
    SUM(payment_value) AS order_revenue
FROM order_payments
GROUP BY order_id;

CREATE OR REPLACE VIEW vw_orders_summary AS
SELECT
    o.order_id,
    o.customer_id,
    DATE(o.order_purchase_timestamp) AS order_date,
    o.order_status,
    r.order_revenue
FROM orders o
LEFT JOIN vw_order_revenue r
    ON o.order_id = r.order_id;



-- CREATE MASTER ANALYTICS VIEW 

CREATE OR REPLACE VIEW vw_olist_complete_analytics AS
SELECT
    o.order_id,
    o.order_status,
    DATE(o.order_purchase_timestamp) AS order_date,
    o.delivery_days,
    
    -- Operational Dates
    o.order_delivered_customer_date,   
    o.order_estimated_delivery_date,   
    
    -- Customer Info (Required for Repeat Buyers)
    c.customer_unique_id, 
    c.customer_city,
    c.customer_state,
    
    -- Product Info (Required for Top 10 Products & Category Revenue)
    i.product_id, 
    -- Use English translation, fall back to Portuguese if NULL
    COALESCE(t.product_category_name_english, p.product_category_name) as product_category,
    
    -- Seller Info (Required for Seller Performance & Location)
    s.seller_id,
    s.seller_city,
    s.seller_state, 
    
    -- Financials (Item Level Revenue Source - SUM this in Power BI)
    i.price,
    i.freight_value,
    (i.price + i.freight_value) as total_revenue,
    
    -- Reviews (Required for Satisfaction Analysis)
    r.review_score

FROM vw_orders_clean o
JOIN vw_order_items_clean i ON o.order_id = i.order_id
LEFT JOIN vw_products_clean p ON i.product_id = p.product_id
LEFT JOIN product_category_translation t ON p.product_category_name = t.product_category_name
LEFT JOIN vw_customers_clean c ON o.customer_id = c.customer_id
LEFT JOIN sellers s ON i.seller_id = s.seller_id
LEFT JOIN order_reviews r ON o.order_id = r.order_id;