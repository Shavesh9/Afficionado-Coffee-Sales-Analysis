-- =============================================================================================================================================
-- 													AFFICONADO COFFEE ROASTERS
-- 												 SALES TREND & TIME-BASED ANALYSIS
-- ==============================================================================================================================================

CREATE DATABASE afficionado_coffee ;
USE afficionado_coffee ;

#  CREATE TRANSACTION TABLE 
CREATE TABLE transactions (
    transaction_id INT,
    year INT,
    transaction_time TIME,
    transaction_qty INT,
    store_id VARCHAR(20),
    store_location VARCHAR(100),
    product_id VARCHAR(50),
    unit_price DECIMAL(10,2),
    product_category VARCHAR(100),
    product_type VARCHAR(100),
    product_detail VARCHAR(150),
    hour INT,
    revenue DECIMAL(10,2),
    time_bucket VARCHAR(30)
);

SET GLOBAL local_infile = 1;

SHOW VARIABLES LIKE 'local_infile';

#LOAR DATASET 
LOAD DATA LOCAL INFILE  "D:/Afficionado-Coffee-Sales-Analysis/cleaned_sales.csv"
INTO TABLE transactions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS ;
-- (transaction_id, year, transaction_time, transaction_qty, store_id, 
-- store_location, product_id, unit_price, product_category, product_type, 
-- product_detail, hour, revenue, time_bucket
-- );

-- DATA VALIDATION 
SELECT * FROM transactions ;

select count(*) as total_rows 
from transactions ; 

# CHECHK TABLE 
 SELECT * FROM transactions
 LIMIT 10 ;
 
 DESCRIBE transactions;
 
 # BUSINESS QUESTIONS 
 
 -- TOTAL REVENUE 
 
 SELECT SUM(revenue) AS total_revnue
 FROM transactions;

-- TOTAL TRANSACTIONS  

SELECT COUNT(*) AS total_transaction
FROM transactions;

-- TOTAL QUANTITY SOLD 

SELECT SUM(transaction_qty) AS total_quantity_sold 
FROM transactions;

-- AVERAGE TRANSACTION VALUE  

SELECT AVG(revenue) AS average_transaction_value
FROM transactions;

-- REVENUE BY STORE 

SELECT store_location , SUM(revenue) AS total_revenue
FROM transactions
GROUP BY store_location
ORDER BY total_revenue DESC ;

-- TRANSACTIONS BY STORE 

SELECT store_location , COUNT(*) AS total_transaction
FROM transactions
GROUP BY store_location 
ORDER BY total_transaction DESC ; 

-- TRANSACTIONS BY HOUR 

SELECT hour , COUNT(*) AS total_transaction 
FROM transactions
GROUP BY hour
ORDER BY total_transaction DESC ; 

-- REVENUE BY STORE 

SELECT hour , SUM(revenue) AS total_revenue
FROM transactions
GROUP BY hour
ORDER BY total_revenue DESC ; 

