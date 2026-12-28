# 🛒 E-commerce Sales Analytics

An end-to-end data analytics project that cleans a messy order export and analyzes sales, customers, returns and operations using Python, SQL and Tableau.

![Python](https://img.shields.io/badge/Python-3.10+-blue) ![Pandas](https://img.shields.io/badge/Pandas-2.0+-green) ![SQL](https://img.shields.io/badge/SQL-SQLite-orange) ![Tableau](https://img.shields.io/badge/Tableau-Dashboard-red)

## 📑 Table of Contents
- [Project Overview](#-project-overview)
- [Key Business Insights](#-key-business-insights)
- [Visualizations](#-visualizations)
- [Project Structure](#-project-structure)
- [Tools & Technologies](#-tools--technologies)
- [Getting Started](#-getting-started)
- [Tableau Dashboards](#-tableau-dashboards)
- [Business Report](#-business-report)
- [Author](#-author)

## 📁 Project Structure
```
ecommerce-sales-analytics/
├── data/
│   ├── raw/          # Original Excel export
│   └── cleaned/      # Cleaned CSV files
├── notebooks/        # 01 to 05, run in order
├── sql/              # Model, queries, loader
├── tableau/          # Dashboard build guide
├── reports/          # Business report (HTML, PDF)
├── images/           # Charts
├── README.md
└── requirements.txt
```

## 🛠 Tools & Technologies
| Category | Tools |
|---|---|
| Programming | Python |
| Data manipulation | Pandas, NumPy |
| Visualization | Matplotlib, Seaborn |
| Database | SQL (SQLite) |
| BI tool | Tableau |
| Environment | Jupyter Notebook, VS Code |


## 📌 Project Overview
3,492 raw rows became **3,200 clean orders** from 654 customers (25 products, 5 categories, 5 regions), October 2024 to September 2025.

## 📊 Key Business Insights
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

## 📈 Visualizations
### Monthly revenue and returns
![Monthly trend](images/monthly_trend.png)

### Revenue by category
![Revenue by category](images/revenue_by_category.png)

### Top 10 products
![Top products](images/top_products.png)

### Revenue by region
![Revenue by region](images/revenue_by_region.png)

### Payment methods
![Payment methods](images/payment_methods.png)


## 🚀 Getting Started
```bash
git clone https://github.com/dikshan0601/ecommerce-sales-analytics.git
cd ecommerce-sales-analytics
python -m venv venv
venv\Scripts\activate          # macOS/Linux: source venv/bin/activate
pip install -r requirements.txt
jupyter notebook               # run notebooks 01 to 05 in order
python sql/load_sqlite.py      # run from the project root
```

## 📉 Tableau Dashboards
See the [dashboard build guide](tableau/DASHBOARD_GUIDE.md).

## 📄 Business Report
[PDF](reports/business_report.pdf) · [HTML](reports/business_report.html)

## 👤 Author

**Dikshan Limbu**

GitHub: [@dikshan0601](https://github.com/dikshan0601)

Email: [limbudikshan123@gmail.com](mailto:limbudikshan123@gmail.com)