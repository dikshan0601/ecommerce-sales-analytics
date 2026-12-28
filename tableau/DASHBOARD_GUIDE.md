# Tableau dashboard build guide

**Data source:** connect to `data/cleaned/ecommerce_orders.csv` (Text file). Set `order_date` to Date.

## Calculated fields
| Name | Formula |
|---|---|
| Revenue | `IF [status]="Completed" THEN [order_value] END` |
| Returned Value | `IF [status]="Returned" THEN [order_value] END` |
| Return Rate | `SUM(IF [status]="Returned" THEN 1 ELSE 0 END) / SUM(IF [status]<>"Cancelled" THEN 1 ELSE 0 END)` |
| Completed Orders | `COUNTD(IF [status]="Completed" THEN [order_id] END)` |
| Avg Order Value | `SUM([Revenue]) / [Completed Orders]` |
| Customer Revenue | `{ FIXED [customer_id] : SUM([Revenue]) }` |

## Dashboard 1: Sales Overview
- KPI tiles: Revenue, Completed Orders, Avg Order Value, Return Rate
- Line: MONTH(order_date) by SUM(Revenue) (exclude Null dates)
- Bars: Revenue by region, then by city; payment method by order count

## Dashboard 2: Product View
- Bars: Revenue by category and product_name, sorted
- Bars: Return Rate by product_name (tooltip: order count)
- Line: Returned Value by month

## Dashboard 3: Customer View
- Top 10 customer_id by Revenue
- Histogram of orders per customer
- Segments: add `data/cleaned/customer_segments.csv`, relate on `customer_id`, then show customers and revenue by `segment`

**Filters on every dashboard:** order_date, region, category, payment_method.

## Check your numbers (no filters)
Revenue 4,162,620 · Completed Orders 2,777 · Avg Order Value 1,499 · Return Rate 10.3%
