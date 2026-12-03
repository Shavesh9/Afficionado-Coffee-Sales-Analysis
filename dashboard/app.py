import streamlit as st
import pandas as pd
import mysql.connector


# ---------------------------------
# PAGE CONFIGURATION
# ---------------------------------

st.set_page_config(
    page_title="Afficionado Coffee Sales Dashboard",
    page_icon="☕",
    layout="wide"
)


# ---------------------------------
# MYSQL CONNECTION
# ---------------------------------


connection = mysql.connector.connect(
    host=st.secrets["mysql"]["host"],
    port=st.secrets["mysql"]["port"],
    user=st.secrets["mysql"]["user"],
    password=st.secrets["mysql"]["password"],
    database=st.secrets["mysql"]["database"]
)



# ---------------------------------
# TITLE
# ---------------------------------

st.title("☕ Afficionado Coffee Roasters")

st.subheader(
    "Sales Trend and Time-Based Performance Analysis"
)


# ---------------------------------
# KPI DATA
# ---------------------------------

kpi_query = """
SELECT *
FROM kpi_summary;
"""

kpi = pd.read_sql(
    kpi_query,
    connection
)


# ---------------------------------
# KPI VALUES
# ---------------------------------

total_transactions = int(
    kpi["total_transactions"].iloc[0]
)

total_quantity = int(
    kpi["total_quantity_sold"].iloc[0]
)

total_revenue = float(
    kpi["total_revenue"].iloc[0]
)

average_transaction_value = float(
    kpi["average_transaction_value"].iloc[0]
)


# ---------------------------------
# KPI CARDS
# ---------------------------------

col1, col2, col3, col4 = st.columns(4)

with col1:
    st.metric(
        "Total Transactions",
        f"{total_transactions:,}"
    )

with col2:
    st.metric(
        "Quantity Sold",
        f"{total_quantity:,}"
    )

with col3:
    st.metric(
        "Total Revenue",
        f"${total_revenue:,.2f}"
    )

with col4:
    st.metric(
        "Avg. Transaction Value",
        f"${average_transaction_value:,.2f}"
    )


# ---------------------------------
# HOURLY PERFORMANCE DATA
# ---------------------------------

hourly_query = """
SELECT
    hour,
    total_transactions,
    total_quantity,
    total_revenue,
    average_transaction_value
FROM hourly_performance
ORDER BY hour;
"""

hourly = pd.read_sql(
    hourly_query,
    connection
)


# ---------------------------------
# TIME-BUCKET PERFORMANCE DATA
# ---------------------------------

time_bucket_query = """
SELECT
    time_bucket,
    total_transactions,
    total_quantity,
    total_revenue,
    average_transaction_value
FROM time_bucket_performance
ORDER BY bucket_order;
"""

time_bucket = pd.read_sql(
    time_bucket_query,
    connection
)


# ---------------------------------
# HOURLY PERFORMANCE
# ---------------------------------

st.subheader("Hourly Performance")

col1, col2 = st.columns(2)

with col1:
    st.write("Hourly Transactions")

    st.line_chart(
        hourly.set_index("hour")["total_transactions"]
    )

with col2:
    st.write("Hourly Revenue")

    st.line_chart(
        hourly.set_index("hour")["total_revenue"]
    )


# ---------------------------------
# TIME-OF-DAY PERFORMANCE
# ---------------------------------

st.subheader("Performance by Time of Day")

col1, col2 = st.columns(2)

with col1:
    st.write("Transactions")

    st.bar_chart(
        time_bucket.set_index("time_bucket")[
            "total_transactions"
        ]
    )

with col2:
    st.write("Revenue")

    st.bar_chart(
        time_bucket.set_index("time_bucket")[
            "total_revenue"
        ]
    )


# ---------------------------------
# BUSINESS INSIGHTS
# ---------------------------------


# -----------------------------------------
# STAGE 6.3: STORE PERFORMANCE ANALYSIS
# -----------------------------------------

st.subheader("Store Performance Analysis")

# Load store-level performance
store_query = """
SELECT
    store_location,
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS average_transaction_value
FROM transactions
GROUP BY store_location
ORDER BY total_revenue DESC;
"""

store_performance = pd.read_sql(
    store_query,
    connection
)



store_performance = pd.read_sql(store_query, connection)

# Let the user choose a metric
metric_options = {
    "Revenue": "total_revenue",
    "Transactions": "total_transactions",
    "Quantity Sold": "total_quantity"
}

selected_metric = st.selectbox(
    "Choose a metric to compare stores",
    options=list(metric_options.keys())
)

metric_column = metric_options[selected_metric]

# Display comparison across stores
store_chart = store_performance[
    ["store_location", metric_column]
].set_index("store_location")

st.bar_chart(store_chart)


# Load hourly performance directly from transactions
store_hourly_query = """
SELECT
    store_location,
    hour,
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revenue
FROM transactions
GROUP BY store_location, hour
ORDER BY store_location, hour;
"""

store_hourly = pd.read_sql(
    store_hourly_query,
    connection
)


# Store selection filter
store_options = sorted(
    store_hourly["store_location"].dropna().unique().tolist()
)

selected_store = st.selectbox(
    "Select a store for hourly analysis",
    options=store_options
)

# Filter hourly data for the selected store
filtered_store_hourly = store_hourly[
    store_hourly["store_location"] == selected_store
].copy()

# Choose the metric for hourly analysis
hourly_metric_options = {
    "Revenue": "total_revenue",
    "Transactions": "total_transactions",
    "Quantity Sold": "total_quantity"
}

selected_hourly_metric = st.selectbox(
    "Choose the hourly metric",
    options=list(hourly_metric_options.keys())
)

hourly_metric_column = hourly_metric_options[
    selected_hourly_metric
]

st.write(f"Hourly {selected_hourly_metric}: {selected_store}")

hourly_store_chart = filtered_store_hourly[
    ["hour", hourly_metric_column]
].set_index("hour")

st.line_chart(hourly_store_chart)

# Highlight the selected store's peak transaction hour
if not filtered_store_hourly.empty:
    peak_store_hour = filtered_store_hourly.loc[
        filtered_store_hourly["total_transactions"].idxmax()
    ]

    st.info(
        f"{selected_store}'s busiest hour is "
        f"{int(peak_store_hour['hour']):02d}:00, "
        f"with "
        f"{int(peak_store_hour['total_transactions']):,} "
        f"transactions."
    )


peak_hour = hourly.loc[
    hourly["total_transactions"].idxmax()
]

peak_bucket = time_bucket.loc[
    time_bucket["total_transactions"].idxmax()
]


st.info(
    f"Busiest transaction hour: "
    f"{int(peak_hour['hour']):02d}:00 "
    f"with "
    f"{int(peak_hour['total_transactions']):,} transactions."
)


st.info(
    f"Peak transaction period: "
    f"{peak_bucket['time_bucket']} "
    f"with "
    f"{int(peak_bucket['total_transactions']):,} transactions."
)





# -----------------------------------------
# STAGE 6.4: STORE × HOUR HEATMAP
# -----------------------------------------

import matplotlib.pyplot as plt
import seaborn as sns

st.subheader("Store × Hour Performance Heatmap")

st.write(
    "Compare hourly performance across store locations "
    "to identify busy and quiet periods."
)

# Choose the metric
heatmap_options = {
    "Transactions": "total_transactions",
    "Revenue": "total_revenue",
    "Quantity Sold": "total_quantity"
}

selected_heatmap_metric = st.selectbox(
    "Choose heatmap metric",
    options=list(heatmap_options.keys())
)

heatmap_column = heatmap_options[selected_heatmap_metric]

# Prepare data for the heatmap
heatmap_data = store_hourly.pivot(
    index="store_location",
    columns="hour",
    values=heatmap_column
).fillna(0)

# Sort hours from earliest to latest
heatmap_data = heatmap_data.reindex(
    sorted(heatmap_data.columns),
    axis=1
)

# Draw heatmap
fig, ax = plt.subplots(figsize=(14, 5))

sns.heatmap(
    heatmap_data,
    cmap="YlOrRd",
    annot=False,
    fmt=".0f",
    linewidths=0.5,
    ax=ax
)

ax.set_title(
    f"{selected_heatmap_metric} by Store and Hour"
)
ax.set_xlabel("Hour of Day")
ax.set_ylabel("Store Location")

plt.tight_layout()

st.pyplot(fig)
plt.close(fig)



# -----------------------------------------
# STAGE 6.5: PRODUCT & CATEGORY ANALYSIS
# -----------------------------------------

st.subheader("Product and Category Analysis")

# Load category-level performance directly from transactions
category_query = """
SELECT
    product_category,
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revenue,
    AVG(unit_price) AS average_unit_price
FROM transactions
GROUP BY product_category
ORDER BY total_revenue DESC;
"""

category_performance = pd.read_sql(
    category_query,
    connection
)

# Load product-type performance directly from transactions
product_query = """
SELECT
    product_type,
    COUNT(*) AS total_transactions,
    SUM(transaction_qty) AS total_quantity,
    SUM(revenue) AS total_revenue,
    AVG(unit_price) AS average_unit_price
FROM transactions
GROUP BY product_type
ORDER BY total_revenue DESC;
"""

product_performance = pd.read_sql(
    product_query,
    connection
)

# Category comparison
st.write("### Performance by Product Category")

category_metric_options = {
    "Revenue": "total_revenue",
    "Transactions": "total_transactions",
    "Quantity Sold": "total_quantity"
}

selected_category_metric = st.selectbox(
    "Choose category metric",
    options=list(category_metric_options.keys())
)

category_column = category_metric_options[
    selected_category_metric
]

col1, col2 = st.columns(2)

with col1:
    st.bar_chart(
        category_performance.set_index("product_category")[
            category_column
        ]
    )

with col2:
    st.dataframe(
        category_performance,
        use_container_width=True,
        hide_index=True
    )

# Product-type comparison
st.write("### Performance by Product Type")

product_metric_options = {
    "Revenue": "total_revenue",
    "Transactions": "total_transactions",
    "Quantity Sold": "total_quantity"
}

selected_product_metric = st.selectbox(
    "Choose product metric",
    options=list(product_metric_options.keys())
)

product_column = product_metric_options[
    selected_product_metric
]

# Display the top 10 product types for the selected metric
top_products = product_performance.nlargest(
    10,
    product_column
).sort_values(product_column, ascending=True)

st.bar_chart(
    top_products.set_index("product_type")[product_column]
)

# Detailed product-type table
st.write("Top 10 Product Types")

st.dataframe(
    product_performance.nlargest(10, product_column),
    use_container_width=True,
    hide_index=True
)


# -----------------------------------------
# STAGE 6.6: EXECUTIVE SUMMARY
# -----------------------------------------

st.subheader("Executive Summary")

# Overall busiest hour
peak_hour = hourly.loc[
    hourly["total_transactions"].idxmax()
]

# Overall quietest hour
quiet_hour = hourly.loc[
    hourly["total_transactions"].idxmin()
]

# Highest-revenue store
top_store = store_performance.loc[
    store_performance["total_revenue"].idxmax()
]

# Highest-revenue product category
top_category = category_performance.loc[
    category_performance["total_revenue"].idxmax()
]

col1, col2 = st.columns(2)

with col1:
    st.markdown("### Transaction Patterns")

    st.write(
        f"**Busiest hour:** {int(peak_hour['hour']):02d}:00 "
        f"({int(peak_hour['total_transactions']):,} transactions)"
    )

    st.write(
        f"**Quietest recorded hour:** "
        f"{int(quiet_hour['hour']):02d}:00 "
        f"({int(quiet_hour['total_transactions']):,} transactions)"
    )

with col2:
    st.markdown("### Revenue Performance")

    st.write(
        f"**Top store by revenue:** "
        f"{top_store['store_location']} "
        f"(${top_store['total_revenue']:,.2f})"
    )

    st.write(
        f"**Top category by revenue:** "
        f"{top_category['product_category']} "
        f"(${top_category['total_revenue']:,.2f})"
    )

st.caption(
    "Findings are based on the available transaction records. "
    "The dataset does not contain a transaction date column, "
    "so daily and day-of-week trends cannot be established."
)


# -----------------------------------------
# DASHBOARD SIDEBAR
# -----------------------------------------

with st.sidebar:
    st.title("☕ Coffee Analytics")

    st.write(
        "Sales Trend and Time-Based Performance Analysis"
    )

    st.divider()

    st.markdown("### Project Scope")
    st.write("• Hourly sales performance")
    st.write("• Store-level comparisons")
    st.write("• Time-of-day analysis")
    st.write("• Product and category performance")

    st.divider()

    st.caption(
        "Tools: Python, Pandas, MySQL, Streamlit, "
        "Matplotlib and Seaborn"
    )

