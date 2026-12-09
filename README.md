Supply Chain & Delivery Performance Dashboard (Power BI, SQL & Excel)

Author: Hemant Sharma | Belfast, UK | [LinkedIn / Contact: hemant.sharmavk@gmail.com]

Project Overview

An end-to-end operational analytics project evaluating order fulfillment, shipping mode efficiency, regional profitability, and sub-category margin leakage across 9,994+ retail and supply chain orders. Designed to help operations and commercial managers identify cost bottlenecks, track delivery SLAs, and improve profit margins.

Tools & Tech Stack

• SQL (SQLite): Data extraction, multi-dimension aggregation, shipping mode efficiency, and negative-margin variance filtering (supply_chain_analysis.sql).
• Microsoft Power BI & Power Query: ETL data cleansing, date-type standardization, DAX KPI measures (Total Revenue, Profit Margin %), and interactive executive dashboard (Supply_Chain_Performance_Dashboard.pbix).
• Microsoft Excel: Exploratory pivot validation and summary reconciliation.

Key Business Insights Uncovered

1. Shipping Mode & Cost Trade-Offs: Standard Class accounts for ~60% of total order volume with the strongest overall profit contribution, while heavily discounted expedited shipments erode net margin.
2. Sub-Category Margin Leakage: While Technology (Phones, Copiers) and Office Supplies (Binders, Paper) drive healthy margins, Furniture sub-categories—specifically Tables and Bookcases—consistently generate negative net profit due to high shipping overhead and excessive discounting (>20%).
3. Regional Performance Variance: The West and East regions lead in both order volume and net profitability, whereas the Central region lags in profit margin due to higher average promotional discounts.

Repository Files

• supply_chain_analysis.sql — Core SQL queries for KPI summary, regional breakdown, shipping mode analysis, and loss-making variance detection.
• Supply_Chain_Performance_Dashboard.pbix — Interactive Power BI report file.
• Dashboard_Preview.png — Executive one-page dashboard snapshot.
