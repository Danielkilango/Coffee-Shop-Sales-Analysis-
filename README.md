# Coffee Shop Sales Analysis

> An end-to-end analysis of coffee shop transactions to understand revenue, product demand, store performance and peak trading periods, supporting evidence-based operational and commercial decisions.

## Project Type Flags

- [x] Exploratory Data Analysis (EDA)
- [x] SQL Analysis / Querying
- [x] Dashboard / Data Visualization
- [x] Data Cleaning / Wrangling
- [x] End-to-End (multiple of the above)

## 1. Project Overview

**Context:** The business operates coffee shops across multiple locations and needs a clear view of sales performance across products, stores and trading periods.

**Problem Statement:** Management needs to understand which products and locations contribute most to revenue, when customer demand is highest, and how sales patterns can inform staffing, inventory and promotional decisions.

**Approach:** The supplied transaction-level CSV was explored and analysed using Python, SQL and Excel. A Power BI report was also developed in Power BI Desktop to present the business KPIs and trends.

**Outcome:** A documented analysis containing KPI calculations, product and store comparisons, time-based trends, visualizations and business recommendations.

## 2. Objectives

- Calculate total revenue, transaction count, units sold, average transaction value and average items per transaction.
- Compare revenue and quantity across product categories and individual products.
- Identify the highest- and lowest-selling products by quantity and revenue.
- Compare sales performance across Astoria, Hell's Kitchen and Lower Manhattan.
- Identify daily, monthly and hourly sales patterns.
- Use demand patterns to inform staffing, product preparation and inventory planning.

## 3. Project Scope & Tools

### Scope

| Dimension | Details |
|---|---|
| In scope | Transaction sales, product categories/types, products, three store locations and time-based trends |
| Out of scope | Customer-level segmentation, profitability/margins, cost analysis and forecasting; the supplied dataset does not provide all required fields |
| Time period | 01 January 2023 – 30 June 2023 |
| Source | `data/raw/Coffee_Shop_Sales.csv` |

### Tools & Technologies

| Category | Tool(s) Used |
|---|---|
| Data storage | CSV |
| Data processing | Python, pandas |
| Analysis | SQL Server, Python, Excel |
| Visualization | Power BI Desktop, Matplotlib |
| Notebook | Jupyter Notebook |
| Documentation | Markdown, Word, PDF |

## 4. Repository Structure

```text
coffee-shop-sales-analysis/
├── data/
│   └── raw/
│       └── Coffee_Shop_Sales.csv
├── docs/
│   ├── Business_Requirements.docx
│   └── Data_Dictionary.md
├── notebooks/
│   └── Coffee_Shop_Analysis.ipynb
├── scripts/
│   └── analyze_sales.py
├── queries/
│   ├── exploratory/
│   │   └── Data_Exploration.sql
│   └── final/
│       ├── KPI_Analysis.sql
│       ├── Product_Analysis.sql
│       ├── Store_Analysis.sql
│       └── Sales_Trends.sql
├── reports/
│   ├── Project_Insights.pdf
│   ├── Excel_Analysis.xlsx
│   └── Coffee_Shop_Dashboard.pbix
├── visuals/
│   ├── charts/
│   └── dashboard/
│       └── dashboard_preview.png
├── project_metadata.yml
├── .gitignore
└── README.md
```

## 5. Data Workflow

```text
Source CSV
   ↓
Data inspection and quality checks
   ↓
Date/time parsing and revenue calculation
   ↓
SQL and Python analysis
   ↓
KPI summaries and visualizations
   ↓
Excel and Power BI reporting
   ↓
Insights and recommendations
```

1. **Source:** Coffee shop transaction data supplied as a CSV file.
2. **Ingestion:** Loaded into pandas and used as the source for SQL and spreadsheet analysis.
3. **Cleaning / validation:** Inspected column types, missing values and exact duplicate rows. See the notebook for the checks performed.
4. **Transformation:** Revenue was calculated as `transaction_qty * unit_price`; date and time fields were used to derive weekday, month and hour.
5. **Analysis:** KPI calculations and comparisons by product, category, store and time period.
6. **Output:** SQL scripts, notebook, charts, Excel workbook, Power BI Desktop report and PDF insight summary.

## 6. Data Model & Schema

### Dataset: `Coffee_Shop_Sales`

| Field | Description |
|---|---|
| `transaction_id` | Unique transaction identifier |
| `transaction_date` | Transaction date |
| `transaction_time` | Transaction time |
| `transaction_qty` | Quantity sold |
| `store_id` | Store identifier |
| `store_location` | Store location |
| `product_id` | Product identifier |
| `unit_price` | Selling price per unit |
| `product_category` | Product category |
| `product_type` | Product type |
| `product_detail` | Product name / detail |

**Dataset size:** 149,116 rows and 15 columns.  
**Date range:** 2023-01-01 to 2023-06-30.  
**Derived measure:** `revenue = transaction_qty * unit_price`.


## 7. Analysis & Metrics

### Key Metrics Defined

| Metric | Definition | Why It Matters |
|---|---|---|
| Total revenue | Sum of quantity × unit price | Measures sales value |
| Total transactions | Count of distinct transaction IDs | Measures transaction volume |
| Total products sold | Sum of transaction quantity | Measures unit demand |
| Average transaction value | Revenue ÷ distinct transactions | Indicates average spend per transaction |
| Average items per transaction | Units sold ÷ distinct transactions | Indicates basket size |
| Revenue per store | Revenue grouped by store location | Compares store performance |

### KPI Results

| KPI | Result |
|---|---:|
| Total revenue | $698,812.33 |
| Total transactions | 149,116 |
| Products sold | 214,470 |
| Average transaction value | $4.69 |
| Average items per transaction | 1.44 |
| Store locations | 3 |

### Methods Used

- Data profiling and validation.
- Descriptive aggregation using SQL and pandas.
- Trend analysis by weekday, hour and month.
- Product and category comparisons by revenue and quantity.
- Store-level performance comparison.
- Heatmap of transaction counts by weekday and hour.

## 8. Key Insights

1. **Store performance:** Hell's Kitchen recorded the highest revenue at $236,511.17. Store revenue comparisons are close enough that operational context should be considered before attributing the difference to performance alone.
2. **Weekday demand:** Monday generated the highest weekday revenue ($101,677.28); Saturday recorded the lowest ($96,894.48).
3. **Hourly demand:** The highest revenue hour was 10:00 ($88,673.39). Transaction counts should also be reviewed when planning staffing.
4. **Monthly performance:** June was the strongest month in the available period ($166,485.88). The data only covers January to June, not a complete year.
5. **Category mix:** Coffee was the leading category by revenue in the supplied SQL analysis results. Refer to the exported category chart and query results for the full ranking.

## 9. Recommendations

| Priority | Recommendation | Based On | Suggested Owner |
|---|---|---|---|
| High | Review staffing and preparation schedules around high-demand hours and weekdays | Hourly and weekday demand patterns | Store managers |
| High | Monitor stock availability for high-volume products | Product quantity analysis | Inventory / store teams |
| Medium | Compare store practices and investigate differences in sales mix | Store revenue comparison | Operations manager |
| Medium | Test targeted promotions for products with low sales, after reviewing margin and stock availability | Bottom-selling product analysis | Marketing / category team |
| Low | Extend the analysis to a full year to assess seasonality | Six-month dataset limitation | Business analyst |


## 10. Future Enhancements

- Add a full 12-month dataset to investigate seasonality.
- Incorporate product cost and margin to assess profitability.
- Add inventory and stock-out data to evaluate lost sales opportunities.
- Add customer-level data, where appropriate and permitted, to analyse purchasing patterns.
- Automate refresh and reporting when a reliable data source is available.

## 11. Deliverables

| Deliverable | Description | Location |
|---|---|---|
| Source dataset | Original transaction CSV | `data/raw/` |
| Business requirements | Project objectives and requirements | `docs/` |
| Data dictionary | Field descriptions | `docs/Data_Dictionary.md` |
| Python notebook | Data exploration and analysis | `notebooks/` |
| Python script | Reusable KPI and summary export | `scripts/` |
| SQL queries | Exploration and business analysis | `queries/` |
| Excel workbook | Spreadsheet analysis | `reports/` |
| Power BI report | Desktop report file | `reports/` |
| Dashboard preview | Static image for quick review | `visuals/dashboard/` |
| Insights report | Findings and recommendations | `reports/` |
| Charts | Exported analytical visuals | `visuals/charts/` |

## 12. Author

**Daniel Mwangangi**  
  Data Analyst

- LinkedIn: https://www.linkedin.com/in/daniel-mwangangi/
-  GitHub: https://github.com/Danielkilango

Last updated: December 2026
