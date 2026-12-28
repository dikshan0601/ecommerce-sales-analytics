# 🛒 E-commerce Sales Analytics

An end-to-end data analytics project that cleans a messy order export and analyzes sales, customers, returns and operations using Python and SQL.

![Python](https://img.shields.io/badge/Python-3.10+-blue) ![Pandas](https://img.shields.io/badge/Pandas-2.0+-green) ![SQL](https://img.shields.io/badge/SQL-SQLite-orange)

## 📑 Table of Contents
- [Project Structure](#-project-structure)
- [Tools & Technologies](#-tools--technologies)
- [Project Overview](#-project-overview)
- [Key Business Insights](#-key-business-insights)
- [Visualizations](#-visualizations)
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

**Summary:** Monthly revenue ranged from about NPR 275k (January 2025) to 387k (May 2025). Returned value stayed far below completed revenue.

### Revenue by category
![Revenue by category](images/revenue_by_category.png)

**Summary:** Kitchen & Home leads with 27% of revenue, followed by Fashion. Groceries & Essentials is the smallest category.

### Top 10 products
![Top products](images/top_products.png)

**Summary:** Pressure Cooker 5L is the top product at about NPR 434k, followed by Power Bank 10000mAh and Women's Kurta Set.

### Revenue by region
![Revenue by region](images/revenue_by_region.png)

**Summary:** Bagmati brings 39% of revenue. Madhesh is the weakest region at 8%.

### Payment methods
![Payment methods](images/payment_methods.png)

**Summary:** Cash on Delivery is the most used method (38.9%), followed by eSewa (25.9%) and Khalti (19.8%).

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

## 📄 Business Report
[PDF](reports/business_report.pdf) · [HTML](reports/business_report.html)

## 👤 Author
**Dikshan Limbu**

GitHub: [@dikshan0601](https://github.com/dikshan0601)

Email: [limbudikshan123@gmail.com](mailto:limbudikshan123@gmail.com)
