# Sales Trend and Time-Based Performance Analysis for Afficionado Coffee Roasters

## 1. Executive Summary

This project analyzes transaction-level sales data from Afficionado Coffee Roasters to understand hourly demand, store performance, time-of-day patterns, and product performance.

The analysis uses Python for data preparation and exploratory analysis, MySQL for business-focused queries and aggregations, and Streamlit to present findings through an interactive dashboard.

The dashboard enables users to compare transaction volume, sales revenue, and quantity sold across stores, hours, time periods, and product categories. The objective is to support evidence-based operational decisions, including staffing allocation and sales performance monitoring.

*Final quantitative findings will be added after validating the dashboard's results.*

## 2. Business Problem

Coffee shops experience different demand levels throughout their operating hours. Without a consolidated view of sales patterns, management may struggle to identify peak periods, compare store performance, and determine which products contribute most to revenue.

This project addresses these challenges by transforming raw transaction records into useful business metrics and interactive visualizations.

## 3. Project Objectives

### Primary Objectives

* Analyze transaction volume and revenue by hour.
* Identify the busiest and quietest recorded transaction hours.
* Compare sales performance across store locations.
* Examine performance across defined time-of-day periods.

### Secondary Objectives

* Compare product categories and product types.
* Develop an interactive dashboard for exploring business metrics.
* Provide data-supported recommendations for operational planning.

## 4. Dataset Description

The dataset contains 149,116 transaction records and 11 original columns.

The original fields include transaction ID, year, transaction time, transaction quantity, unit price, store ID, store location, product ID, product category, product type, and product detail.

Additional analytical features include hour, revenue, and time bucket.

Revenue is calculated as:

Revenue = Transaction Quantity × Unit Price

The dataset does not contain a complete transaction date or a customer identifier. Therefore, daily trends, weekday-versus-weekend comparisons, and customer-level behavior cannot be reliably analyzed from the available fields.

## 5. Tools and Technologies

* Python: data preparation and exploratory analysis.
* Pandas and NumPy: data manipulation and calculations.
* MySQL: data storage, aggregation, and analytical queries.
* Streamlit: interactive dashboard development.
* Matplotlib and Seaborn: heatmap visualization.
* Jupyter Notebook: documenting and validating the analytical workflow.

## 6. Methodology

### 6.1 Data Understanding

Inspected the dataset's structure, data types, missing values, duplicate records, and basic numerical ranges.

### 6.2 Data Cleaning

Standardized column names and text fields, converted transaction time into a time data type, and checked transaction quantities and unit prices.

### 6.3 Feature Engineering

Created an hour feature from transaction time and calculated transaction revenue.

Transactions were grouped into the following periods:

* Morning: 06:00–11:59
* Afternoon: 12:00–16:59
* Evening: 17:00–21:59
* Late Hours: 22:00–05:59

### 6.4 SQL Analysis

Used SQL aggregations and analytical views to summarize KPIs, store performance, hourly performance, time buckets, and product performance.

### 6.5 Exploratory Data Analysis

Used Python to compare transaction counts, revenue, quantities sold, store performance, and product/category performance.

### 6.6 Dashboard Development

Built a Streamlit dashboard containing KPI cards, hourly charts, time-of-day comparisons, store-level analysis, a store-by-hour heatmap, and product/category visualizations.

## 7. Key Business Questions

1. Which recorded hour has the highest transaction volume?
2. Which recorded hour has the lowest transaction volume?
3. Which store generates the most revenue?
4. Which time-of-day period records the most transactions?
5. Which product category generates the most revenue?
6. How do hourly patterns differ between store locations?

## 8. Results and Findings

Complete this section using verified outputs from the final dashboard.

* Total transactions: 149116
* Total quantity sold: 214470
* Total revenue: $698812.33
* Busiest hour: 10:00
* Highest-revenue store: Hell's Kitchen($236511.17)
* Highest-revenue product category: Coffee($269952.45)

Explain each finding in business terms and reference the corresponding chart or SQL result.

## 9. Business Recommendations

Recommendations should be based on the actual results. Potential actions include:

* Consider additional staffing during consistently high-volume hours.
* Review store-level differences before introducing common staffing schedules.
* Evaluate high-revenue product categories when planning promotions and inventory.
* Monitor low-volume periods to identify opportunities for targeted offers.
* Track sales and staffing metrics regularly to evaluate operational changes.

These are potential actions, not proven outcomes; operational decisions should also consider staffing costs, profit margins, stock availability, and customer experience.

## 10. Limitations

* No complete transaction date is available.
* Daily, weekly, and weekday-versus-weekend trends cannot be established.
* No customer identifier is available for customer-level analysis.
* Revenue is not equivalent to profit because product costs and operating expenses are unavailable.
* The Late Hours bucket may contain no observations because the recorded transactions occur within a narrower operating-time range.

## 11. Conclusion

This project demonstrates an end-to-end data analytics workflow, from data validation and feature engineering to SQL analysis, exploratory analysis, and interactive dashboard development.

The dashboard provides a consolidated view of hourly demand, store performance, and product/category metrics. These findings can support operational planning and sales monitoring, subject to the limitations of the available dataset.

## 12. Project Deliverables

* Cleaned analytical dataset.
* Python notebooks documenting preparation and analysis.
* MySQL scripts and analytical views.
* Interactive Streamlit dashboard.
* Research paper and executive summary.
* Project documentation and screenshots.
