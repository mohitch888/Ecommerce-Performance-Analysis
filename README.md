# E-Commerce Sales Analytics
What drives sales? Which markets generate the highest revenue? Which products deliver the most profit, and where is the business losing money?
This end-to-end E-Commerce Sales Analytics project explores these questions using Excel, MySQL and Power BI, analysing sales performance, profitability, customer behaviour, product trends and seasonality to uncover actionable business insights and recommendations.

## Dashboard Preview

### 1. Executive Overview
![Executive Overview](dashboard/Dashboard_Images/Page_1-Executive_Overview.png)

### 2. Sales Analysis
![Sales Analysis](dashboard/Dashboard_Images/Page_2-Sales_Analysis.png)

### 3. Product Insights
![Product Insights](dashboard/Dashboard_Images/Page_3-Product_Insights.png)

## Project Overview

The analysis covers **51,246 cleaned order lines across 7 markets**. The business generated **$12.63M in sales** and **$1.47M in profit** over the 2011–2014 period.

## Tools & Technologies

- **Excel:** data cleaning, audit sheets and exploratory analysis
- **MySQL:** database creation and 10 business-question queries
- **Power BI:** interactive three-page dashboard
- **PDF reports:** dashboard export and business insights report

## Repository Structure

```text
ecommerce-sales-business-analytics/
├── dashboard/
│   ├── Dashboard.pdf
│   └── Dashboard_Images/
│       ├── Page_1-Executive_Overview.png
│       ├── Page_2-Sales_Analysis.png
│       └── Page_3-Product_Insights.png
├── data/
│   └── Cleaned_Dataset.csv
├── excel/
│   └── Excel_Analysis.xlsx
├── powerbi/
│   └── PowerBI_Dashboard.pbix
├── report/
│   └── Final_Business_Insights_Report.pdf
├── sql/
│   ├── import_orders.sql
│   └── SQL_Queries.sql
├── .gitignore
└── README.md
```

## Data Cleaning

The Excel audit records the following cleaning work:

- Removed 54 exact duplicate rows.
- Reviewed 78 possible duplicates: removed 10 and retained 68 flagged rows.
- Removed 14 rows with missing profit.
- Labelled blank customer names as `Unknown` (20 rows).
- Standardised and validated dates, numbers and text.
- Removed 78 rows overall, leaving 51,246 cleaned rows.

## Key Business Insights

| Finding | Result |
|---|---|
| Sales growth | Sales increased 90% from $2.26M in 2011 to $4.29M in 2014 |
| Profit growth | Profit increased 102% between 2011 and 2014 |
| Leading markets | APAC ($3.58M), EU ($2.94M) and US ($2.30M) |
| Most profitable category | Technology, with approximately $663K profit |
| Category to investigate | Furniture has the lowest category margin (7.0%) and highest average discount (16.8%) |
| Loss-making sub-category | Tables, with an approximate $64K net loss |
| Seasonality | Sales peak in November and December |

## Recommendations

1. Review discount levels and their relationship with profit, particularly in Furniture and Tables.
2. Reassess Tables pricing, discounts and low-performing products.
3. Investigate EMEA's relatively low profit margin.
4. Prioritise Technology products, especially Copiers and Phones.
5. Plan inventory and campaigns ahead of the November–December sales peak.
6. Evaluate Canada's growth potential carefully given its small sales base.

## How to Explore

1. Open `excel/Excel_Analysis.xlsx` to review the cleaning audit and Excel analysis.
2. Run `sql/import_orders.sql` in MySQL to create the `sales_db` database and load the `orders` table.
3. Run `sql/SQL_Queries.sql` to explore the business questions.
4. Open `powerbi/PowerBI_Dashboard.pbix` in Power BI Desktop. If prompted, point the data source to `data/Cleaned_Dataset.csv`.
5. View `dashboard/Dashboard.pdf` or the dashboard screenshots for a static preview.
6. Read `report/Final_Business_Insights_Report.pdf` for the detailed findings and recommendations.

## Author

**Mohit Chaudhary**  
Data Analytics | Excel | SQL | Power BI
