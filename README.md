# Afficionado Coffee Roasters – Sales Trend and Time-Based Performance Analysis

## Project Overview

This project focuses on analyzing coffee shop sales data to identify sales trends, understand customer purchasing patterns, and evaluate business performance across different time periods.

An interactive dashboard was developed using Python and Streamlit, with MySQL used for data storage and SQL for business analysis.

## Business Objectives

- Analyze overall coffee sales performance.
- Understand hourly sales trends.
- Identify high-performing time periods.
- Compare sales performance across different time buckets.
- Present key business performance indicators through an interactive dashboard.

## Technology Stack

- **SQL & MySQL:** Data storage, querying and business analysis.
- **Python:** Data processing and analysis.
- **Pandas:** Data manipulation.
- **Matplotlib & Seaborn:** Data visualization.
- **Streamlit:** Interactive dashboard development.

## Key Analysis

The project includes:

- KPI-based sales performance analysis.
- Hourly sales performance analysis.
- Time-of-day performance comparison.
- Revenue calculation using transaction quantity and unit price.

Revenue calculation:

`Revenue = Transaction Quantity × Unit Price`

Time-based categories:

- Morning: 6 AM – 11 AM
- Afternoon: 12 PM – 4 PM
- Evening: 5 PM – 9 PM
- Late Night: 10 PM – 5 AM

## Project Structure

```text
Afficionado-Coffee-Sales-Analysis/
│
├── dashboard/
│   └── app.py
│
├── Notebooks/
├── SQL QUERY/
├── Reports/
│
├── Afficionado Coffee Roasters.xlsx
├── cleaned_sales.csv
├── requirements.txt
├── .gitignore
└── README.md
```

## How to Run the Project Locally

### 1. Clone the repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
cd Afficionado-Coffee-Sales-Analysis
```

### 2. Install dependencies

```bash
pip install -r requirements.txt
```

### 3. Configure MySQL

Create the database:

```sql
CREATE DATABASE afficionado_coffee;
```

Import the required SQL scripts and prepare the tables used by the dashboard.

### 4. Configure application secrets

Create a file named `.streamlit/secrets.toml` and add your own MySQL credentials:

```toml
[mysql]
host = "localhost"
port = 3306
user = "YOUR_MYSQL_USER"
password = "YOUR_MYSQL_PASSWORD"
database = "afficionado_coffee"
```

Never upload this file or expose your database credentials publicly.

### 5. Launch the dashboard

```bash
streamlit run dashboard/app.py
```

Open the local URL displayed in your terminal, usually:

`http://localhost:8501`

## Learning Outcomes

Through this project, I gained practical experience in:

- Writing SQL queries for business analysis.
- Working with structured sales data.
- Performing data manipulation using Pandas.
- Building interactive dashboards using Streamlit.
- Connecting Python applications with MySQL.
- Converting business questions into data-driven analysis.

## Future Improvements

- Deploy the dashboard online.
- Add more detailed product and customer analysis.
- Introduce additional business performance metrics.
- Improve dashboard filtering and interactivity.

---

**Project:** Afficionado Coffee Roasters – Sales Trend and Time-Based Performance Analysis  
**Domain:** Retail / Coffee Shop Analytics  
**Role:** Data Analyst Project