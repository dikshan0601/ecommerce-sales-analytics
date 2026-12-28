# 🛒 E-commerce Sales Analytics

An end-to-end data analytics project that cleans a messy order export and analyzes sales, customers, returns and operations using Python, SQL and Tableau.

![Python](https://img.shields.io/badge/Python-3.10+-blue) ![Pandas](https://img.shields.io/badge/Pandas-2.0+-green) ![SQL](https://img.shields.io/badge/SQL-SQLite-orange) ![Tableau](https://img.shields.io/badge/Tableau-Dashboard-red)

## 📑 Table of Contents
- [Project Structure](#-project-structure)
- [Tools & Technologies](#-tools--technologies)
- [Project Overview](#-project-overview)
- [Key Business Insights](#-key-business-insights)
- [Dashboards](#-dashboards)
- [Getting Started](#-getting-started)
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
├── tableau/          # Dashboard previews and build guide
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

## 📉 Dashboards
Three dashboards covering sales, products and returns, and customers. These previews are drawn with Python; the [build guide](tableau/DASHBOARD_GUIDE.md) shows how to recreate them in Tableau.

### Dashboard 1 — Sales Overview
**KPIs:** Revenue · Completed Orders · Avg Order Value · Return Rate

**Summary:** Revenue is NPR 4.16M from 2,777 completed orders. Bagmati leads the regions, and Cash on Delivery is the most used payment method.

![Sales Overview](tableau/Dashboard-1.png)

### Dashboard 2 — Product & Returns
**KPIs:** Products · Categories · Returned Orders · Returned Value

**Summary:** Kitchen & Home is the top category and Pressure Cooker 5L the top product. Returned orders are worth NPR 491k, with no product clearly worse than chance.

![Product and Returns](tableau/Dashboard-2.png)

### Dashboard 3 — Customer Analytics
**KPIs:** Customers · Buyers · Repeat Rate · Revenue per Buyer

**Summary:** 68.4% of buyers purchased more than once. Champions bring most of the revenue, while the At risk group is the one to win back.

![Customer Analytics](tableau/Dashboard-3.png)



## 📄 Business Report
[PDF](reports/business_report.pdf) · [HTML](reports/business_report.html)

## 👤 Author

**Dikshan Limbu**

GitHub: [@dikshan0601](https://github.com/dikshan0601)

Email: [limbudikshan123@gmail.com](mailto:limbudikshan123@gmail.com)
