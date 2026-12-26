# Retail Business Intelligence — Olist E-Commerce Analytics

End-to-end BI dashboard built in **Power BI Desktop** over the Brazilian E-Commerce (Olist) relational schema in PostgreSQL (`retail_bi`) and an RFM customer segmentation table (`rfm_segments`).

## Architecture & Semantic Model
- **Tables:** 8 Olist relational tables (`orders`, `customers`, `order_items`, `order_payments`, `order_reviews`, `products`, `sellers`, `geolocation`), `rfm_segments`, an active `DimDate` calendar table (sorted via `YearMonthSort`), and a dedicated `_Measures` KPI table.
- **Relationships:** Star schema with active `1:*` / `*:1` single-direction joins (including `DimDate[Date]` to `public orders[order_purchase_timestamp]` and `products` to `order_items`), verified against **99,441 orders** and **96,096 / 93,358** unique customers depending on scope.
- **DAX KPIs (`_Measures`):** `Total Revenue`, `Total Freight`, `Gross Order Value`, `Total Orders`, `Average Order Value`, `Unique Customers`, `Avg Review Score`, `Late Delivery Rate`, `Freight to Revenue %`, `MoM Revenue Growth %`, and `Champions Count`.

## Dashboard Pages (`powerbi/retail_dashboard.pbix`)
1. **Executive Overview** (`reports/dashboard_screenshots/page1_executive.png`) — Slicers (`Year`, `order_status`, `customer_state`), 6 KPI cards (`13.59M` revenue, `15.84M` GOV, `99K` orders, `159.33` AOV, `96K` unique customers, `8.11%` late delivery rate), `YearMonth` revenue trend, and Top 10 categories.
2. **Sales & Product Analysis** (`reports/dashboard_screenshots/page2_sales.png`) — Top 10 and Bottom 10 categories, `Freight to Revenue %` vs. `Total Revenue` scatter plot sized by `Total Orders`, payment-method donut (`16.01M` total payment value; `credit_card` at `78.34%`), and category breakdown table.
3. **Customer Insights** (`reports/dashboard_screenshots/page3_customers.png`) — RFM segment table (`At-Risk Spenders`, `Potential High-Value`, `Hibernating`, `Recent Low-Spend`, `Champions / Loyal`), `Avg Review Score` (`4.09`), `Champions Count` (`1,379` champions), customer distribution bar chart, and AOV comparison.
4. **Regional & Delivery Performance** (`reports/dashboard_screenshots/page4_regional.png`) — State revenue (`SP`, `RJ`, `MG`, `RS`, `PR` leading), descending `Late Delivery Rate` by state, `Avg Review Score` by `is_late_delivery`, and state delivery-days table (`12.56` avg days overall).

## Repository Layout
- `notebooks/` — `01_data_understanding.ipynb`, `02_data_cleaning.ipynb`, `03_exploratory_analysis.ipynb` (plus `test` placeholder)
- `powerbi/` — `retail_dashboard.pbix` (currently `test1` placeholder)
- `reports/dashboard_screenshots/` — 4-page Power BI dashboard exports (`page1_executive.png` through `page4_regional.png`)
- `reports/eda_charts/` — Exploratory data analysis charts (plus `test` placeholder)
- `sql/` — PostgreSQL schema, queries, and BI modeling scripts[cite: 6]
