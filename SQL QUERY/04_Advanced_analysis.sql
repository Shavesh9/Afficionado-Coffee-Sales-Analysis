use afficionado_coffee ;

-- TIME BUCKET ANALYSIS 
SELECT 
	time_bucket , 
	COUNT(*) AS total_transactions ,
	SUM(transaction_qty) AS total_quantity,
	SUM(revenue) AS total_revenue
FROM transactions
GROUP BY time_bucket 
ORDER BY total_revenue DESC ;

-- STORE x HOUR ANALYSIS 

SELECT store_location, hour , 
COUNT(*) AS total_transactions,
SUM(revenue) AS total_revenue 
FROM transactions
GROUP BY store_location, hour 
ORDER BY store_location , hour ;

-- REVENUE BY PRODUCT CATEGORY 

SELECT product_category,
SUM(revenue) AS total_revenue 
FROM transactions
GROUP BY product_category
ORDER BY total_revenue DESC ;

-- REVENUE BY PRODUCT TYPE 

SELECT product_type , 
SUM(revenue) AS total_revenue 
FROM transactions 
GROUP BY product_type
ORDER BY total_revenue DESC ;

-- AVERAGE SELLING PRICE PER UNT  

SELECT AVG(unit_price) AS average_unit_price 
FROM transactions;


-- Advance SQL querey

SELECT hour,
CASE 
	WHEN hour BETWEEN 6 AND 11 THEN "Morning"
    WHEN hour BETWEEN 12 AND 16 THEN "Afternoon"
    WHEN hour BETWEEN 17 AND 21 THEN "Evening"
    ELSE "Late hours" 
END AS time_bucket 
FROM transactions ;

-- COUNT THE TRANSACTION BY TIME BUCKET     
    
    SELECT
    CASE
        WHEN hour BETWEEN 6 AND 11 THEN 'Morning'
        WHEN hour BETWEEN 12 AND 16 THEN 'Afternoon'
        WHEN hour BETWEEN 17 AND 21 THEN 'Evening'
        ELSE 'Late Hours'
    END AS time_bucket,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY
    CASE
        WHEN hour BETWEEN 6 AND 11 THEN 'Morning'
        WHEN hour BETWEEN 12 AND 16 THEN 'Afternoon'
        WHEN hour BETWEEN 17 AND 21 THEN 'Evening'
        ELSE 'Late Hours'
    END;

-- CONDITIONAL 
-- TRANSACTIONS BY TIME BUCKET 

SELECT
    SUM(CASE
        WHEN hour BETWEEN 6 AND 11 THEN 1
        ELSE 0
    END) AS morning_transactions,

    SUM(CASE
        WHEN hour BETWEEN 12 AND 16 THEN 1
        ELSE 0
    END) AS afternoon_transactions,

    SUM(CASE
        WHEN hour BETWEEN 17 AND 21 THEN 1
        ELSE 0
    END) AS evening_transactions,

    SUM(CASE
        WHEN hour >= 22 OR hour <= 5 THEN 1
        ELSE 0
    END) AS late_transactions

FROM transactions;

-- SUBQUEREY

SELECT hour,
	COUNT(*) AS total_transactions
FROM transactions
GROUP BY hour 
HAVING COUNT(*) > 
( 
	SELECT AVG(hourly_transactions)
    FROM 
    ( 	
		SELECT 
			hour,
            COUNT(*) AS hourly_transactions
            FROM transactions
            GROUP BY hour 
		) AS hourly_data
	)
	ORDER BY total_transactions DESC ;

-- CTE 

WITH hourly_sales AS
(
    SELECT
        hour,
        COUNT(*) AS total_transactions
    FROM transactions
    GROUP BY hour
)

SELECT *
FROM hourly_sales;

-- AVERAGE HOURLY TRANSACTIONS 

WITH hourly_sales AS (
SELECT hour ,
	COUNT(*) AS total_transactions
FROM transactions
GROUP BY hour 
)
SELECT 
	AVG(total_transactions) AS average_hourly_transactions
FROM hourly_sales ;

-- ABOVE AVG TRANSACTIONS 

WITH hourly_sales AS
(
    SELECT
        hour,
        COUNT(*) AS total_transactions
    FROM transactions
    GROUP BY hour
)

SELECT
    hour,
    total_transactions
FROM hourly_sales
WHERE total_transactions >
(
    SELECT AVG(total_transactions)
    FROM hourly_sales
)
ORDER BY total_transactions DESC;

-- HOURLY REVENUE 

WITH hourly_revenue AS 
(	SELECT hour,
	SUM(revenue) AS total_revenue 
	FROM transactions
    GROUP BY hour 
)
SELECT * FROM hourly_revenue 
ORDER BY hour ;

-- REVENUE PERCENTAGE BY STORE 

SELECT store_location , 
SUM(revenue) AS total_revenue ,
SUM(revenue) / SUM(SUM(revenue)) OVER() * 100 AS revenue_percentage 
FROM transactions	
GROUP BY store_location
ORDER BY total_revenue DESC ;

-- RANK STORE BY REVENUE 

SELECT store_location,
SUM(revenue) AS total_revenue,
RANK() OVER( ORDER BY SUM(revenue) DESC ) AS revenue_rank 
FROM transactions
GROUP BY store_location ; 

-- RANK STORE BY TRANSACTIONS VOLUME 

SELECT store_location,
COUNT(*) AS toal_transactions,
RANK() OVER( ORDER BY COUNT(*) DESC ) AS rank_transactions
FROM transactions
GROUP BY store_location ;

-- RANK PRODUCTS CATEGORY 

SELECT product_category ,
SUM(revenue) AS total_revenue,
RANK() OVER( ORDER BY SUM(revenue) DESC ) AS revenue_rank 
FROM transactions
GROUP BY product_category;

-- PEAK HOURS OF STORE 

WITH store_hourly AS 
( SELECT store_location,hour, 
COUNT(*) AS total_transactions
FROM transactions
GROUP BY store_location,hour)
SELECT * FROM store_hourly ;

-- MOST TRANSACTIONS WITH IN EACH STORE 

WITH store_hourly AS
(
    SELECT
        store_location,
        hour,
        COUNT(*) AS total_transactions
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

        RANK() OVER (
            PARTITION BY store_location
            ORDER BY total_transactions DESC
        ) AS hour_rank

    FROM store_hourly
)

SELECT
    store_location,
    hour,
    total_transactions
FROM ranked_hours
WHERE hour_rank = 1
ORDER BY store_location;

-- STORE PEAK REVENUE HOUR

WITH store_hourly_revenue AS
(
    SELECT
        store_location,
        hour,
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
        total_revenue,

        RANK() OVER (
            PARTITION BY store_location
            ORDER BY total_revenue DESC
        ) AS revenue_rank

    FROM store_hourly_revenue
)

SELECT
    store_location,
    hour,
    total_revenue
FROM ranked_hours
WHERE revenue_rank = 1
ORDER BY store_location;

-- RUNNING REVENUE BY HOUR 

WITH hourly_revenue AS
(
    SELECT
        hour,
        SUM(revenue) AS total_revenue
    FROM transactions
    GROUP BY hour
)

SELECT
    hour,
    total_revenue,

    SUM(total_revenue) OVER (
        ORDER BY hour
    ) AS cumulative_revenue

FROM hourly_revenue
ORDER BY hour;

-- REVENUE CONTRIBUTION BY HOUR 

WITH hourly_revenue AS
(
    SELECT
        hour,
        SUM(revenue) AS total_revenue
    FROM transactions
    GROUP BY hour
)

SELECT
    hour,
    total_revenue,

    total_revenue /
        SUM(total_revenue) OVER () * 100
        AS revenue_percentage

FROM hourly_revenue
ORDER BY hour;