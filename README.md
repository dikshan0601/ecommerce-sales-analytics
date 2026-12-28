# E-commerce Sales Analytics

An end-to-end project that cleans a messy order export and answers sales, customer, returns and operations questions, using Python, SQL and Tableau.

## Project overview
3,492 raw rows became **3,200 clean orders** from 654 customers (25 products, 5 categories, 5 regions), October 2024 to September 2025.

## Project structure
```
data/raw/        original Excel export
data/cleaned/    orders, refund links, removed duplicates, customer segments
notebooks/       01 structure check → 02 cleaning → 03 NumPy stats → 04 EDA → 05 business questions
sql/             star-schema model, ranking/CTE/window queries, loader
tableau/         dashboard build guide
reports/         business report (HTML, PDF)
images/          charts
```

## Tools
Python · Pandas · NumPy · Matplotlib · Seaborn · SQL (SQLite) · Tableau · Jupyter

## Key insights
| # | Insight |
|---|---|
| 1 | Revenue is **NPR 4.16M** from 2,777 completed orders |
| 2 | **Kitchen & Home** is the top category (27%) |
| 3 | **Pressure Cooker 5L** is the top product (NPR 434k) |
| 4 | **Bagmati** brings 39% of revenue, Madhesh 8% |
| 5 | **68.4%** of buyers purchased more than once |
| 6 | The top 25% of buyers bring **68%** of revenue |
| 7 | Return rate is **10.3%** (NPR 491k returned) |
| 8 | No product's return rate or order size stands out beyond chance |

## Getting started
```bash
python -m venv venv
venv\Scripts\activate          # Windows (macOS/Linux: source venv/bin/activate)
pip install -r requirements.txt
jupyter notebook               # run notebooks 01 to 05 in order
python sql/load_sqlite.py      # run from the project root
```

## Tableau dashboards
Follow [the dashboard guide](tableau/DASHBOARD_GUIDE.md).

## Business report
[PDF](reports/business_report.pdf) · [HTML](reports/business_report.html)

## Author
Your Name
Dikshan limbu
