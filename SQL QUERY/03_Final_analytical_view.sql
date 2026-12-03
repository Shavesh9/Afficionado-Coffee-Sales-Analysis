USE afficionado_coffee ;




SHOW FULL TABLES
WHERE Table_type = 'VIEW';


SELECT DATABASE();


SELECT
    @@hostname AS hostname,
    @@port AS port,
    @@server_uuid AS server_uuid,
    VERSION() AS mysql_version,
    DATABASE() AS database_name;

SELECT *
FROM afficionado_coffee.kpi_summary;
       
SELECT COUNT(*) AS total_rows
FROM transactions;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';

USE afficionado_coffee;

CREATE OR REPLACE VIEW kpi_summary AS
SELECT
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity_sold,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS average_transaction_value,
    AVG(unit_price) AS average_unit_price
FROM transactions;

SELECT *
FROM kpi_summary;

-- CREATE KPI'S 

CREATE OR REPLACE VIEW kpi_summary AS 
SELECT 
		COUNT(*) AS total_transactions,
        SUM(transaction_qty) AS total_quantity_sold,
        SUM(revenue) AS total_revenue,
        AVG(revenue) AS average_transactions_price,
        AVG(unit_price) AS average_unit_price 
FROM transactions ; 

SELECT * FROM kpi_summary ;

-- CREATE STORE PERFORMANCE VIEW 

USE afficionado_coffee;

CREATE OR REPLACE VIEW store_performance AS
SELECT
    store_location,
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS average_transaction_value,
    SUM(revenue) /
        NULLIF(SUM(SUM(revenue)) OVER (), 0) * 100
        AS revenue_percentage
FROM transactions
GROUP BY store_location;

SELECT * FROM store_performance ; 

-- REVENUE PERCENTAGE 

CREATE OR REPLACE VIEW store_performance_percentage AS
SELECT
    store_location,
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS average_transaction_value,

    SUM(revenue) /
    SUM(SUM(revenue)) OVER () * 100
    AS revenue_percentage
FROM transactions
GROUP BY store_location;

SELECT * FROM store_performance_percentage ;

-- HOURLY PERFORMACE VIEW 

CREATE OR REPLACE VIEW hourly_performance AS
SELECT
    hour,
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS average_transaction_value
FROM transactions
GROUP BY hour;

SELECT * FROM hourly_performance
ORDER BY hour ;
        
-- REVENUE CONTRIBUTION BY HOUR 

CREATE OR REPLACE VIEW hourly_performance_percentage AS
SELECT
    hour,
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS average_transaction_value,

    SUM(revenue) /
    SUM(SUM(revenue)) OVER () * 100
    AS revenue_percentage
FROM transactions
GROUP BY hour;

SELECT * FROM hourly_performance_percentage ;

-- TIME BUCKET VIEW 

-- CREATE OR REPLACE VIEW time_bucket_performance AS
-- SELECT
--     time_bucket,
--     COUNT(*) AS total_transactions,
--     SUM(transaction_qty) AS total_quantity,
--     SUM(revenue) AS total_revenue,
--     AVG(revenue) AS average_transaction_value
-- FROM transactions
-- GROUP BY time_bucket;

-- SELECT * FROM time_bucket_performance
-- ORDER BY time_bucket ;

-- CORRECT ORDER 

CREATE OR REPLACE VIEW time_bucket_performance AS
SELECT
    time_bucket,
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS average_transaction_value,

    CASE
        WHEN time_bucket = 'Morning' THEN 1
        WHEN time_bucket = 'Afternoon' THEN 2
        WHEN time_bucket = 'Evening' THEN 3
        WHEN time_bucket = 'Late Hours' THEN 4
    END AS bucket_order
FROM transactions
GROUP BY time_bucket;

SELECT
    time_bucket,
    total_transactions,
    total_quantity,
    total_revenue,
    average_transaction_value
FROM time_bucket_performance
ORDER BY bucket_order;

-- STORE x HOUR VIEW 

CREATE OR REPLACE VIEW store_hourly_performance AS 
SELECT 	
	store_location,
    hour,
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revnue
FROM transactions
GROUP BY store_location,hour ;

SELECT *
FROM store_hourly_performance
ORDER BY 
	store_location, hour;

-- STORE x TIME BUCKET VIEW 

CREATE OR REPLACE VIEW store_time_bucket_performance AS
SELECT
    store_location,
    time_bucket,
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revenue
FROM transactions
GROUP BY
    store_location,time_bucket;
    
SELECT * FROM store_time_bucket_performance ;

-- CATEGORY PERFORMANCE VIEW 

CREATE OR REPLACE VIEW  category_performance AS 
SELECT 
	product_category,
    COUNT(*) AS total_transcations,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS average_unit_price
FROM transactions
GROUP BY product_category ;

SELECT * FROM category_performance
ORDER BY total_revenue DESC  ;

-- PRODUCT TYPE PERFORMANCE 

CREATE OR REPLACE VIEW product_performance AS
SELECT
    product_type,
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revenue,
    AVG(unit_price) AS average_unit_price
FROM transactions
GROUP BY product_type;

SELECT *
FROM product_performance
ORDER BY total_revenue DESC;

-- PEAK HOURS BY STORE 

CREATE OR REPLACE VIEW store_peak_hours AS

WITH store_hourly AS
(
    SELECT
        store_location,
        hour,
        COUNT(*) AS total_transactions,
        SUM(revenue) AS total_revenue
    FROM transactions

    GROUP BY
        store_location,
        hour
),

ranked_hours AS
(
    SELECT
        store_location,
        hour,
        total_transactions,
        total_revenue,

        RANK() OVER (
            PARTITION BY store_location
            ORDER BY total_transactions DESC
        ) AS hour_rank

    FROM store_hourly
)

SELECT
    store_location,
    hour,
    total_transactions,
    total_revenue

FROM ranked_hours

WHERE hour_rank = 1;

SELECT * FROM store_peak_hours ;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';


use afficionado_coffee;
DESCRIBE store_performance;
