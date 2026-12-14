# Campus Stationery Sales – Manager Report

Generated from the synthetic SQLite sales database by `python run_queries.py`.

All prices and revenue values are whole Indian rupees (INR).

## 1. Revenue by category

| category_name | units_sold | revenue_rupees |
| --- | --- | --- |
| Notebooks | 30 | Rs. 1,575 |
| Art Supplies | 9 | Rs. 720 |
| Stationery | 83 | Rs. 565 |

## 2. Revenue by region (missing region shown as Unknown)

| region | number_of_sales | units_sold | revenue_rupees |
| --- | --- | --- | --- |
| North | 4 | 25 | Rs. 985 |
| East | 3 | 23 | Rs. 690 |
| South | 4 | 35 | Rs. 680 |
| West | 3 | 24 | Rs. 430 |
| Unknown | 1 | 15 | Rs. 75 |

## 3. Product performance (includes unsold products)

| product_name | category_name | units_sold | revenue_rupees | sales_status |
| --- | --- | --- | --- | --- |
| A4 Notebook | Notebooks | 15 | Rs. 900 | Sold |
| Colour Pencils | Art Supplies | 9 | Rs. 720 | Sold |
| Pocket Diary | Notebooks | 15 | Rs. 675 | Sold |
| Blue Pen | Stationery | 30 | Rs. 300 | Sold |
| Pencil | Stationery | 53 | Rs. 265 | Sold |
| Watercolour Set | Art Supplies | 0 | Rs. 0 | Unsold |

## 4. Daily sales

| sale_date | number_of_sales | units_sold | revenue_rupees |
| --- | --- | --- | --- |
| 2026-11-01 | 2 | 30 | Rs. 200 |
| 2026-11-02 | 2 | 9 | Rs. 480 |
| 2026-11-03 | 2 | 11 | Rs. 320 |
| 2026-11-04 | 2 | 22 | Rs. 495 |
| 2026-11-05 | 2 | 8 | Rs. 430 |
| 2026-11-06 | 2 | 15 | Rs. 300 |
| 2026-11-07 | 2 | 23 | Rs. 315 |
| 2026-11-08 | 1 | 4 | Rs. 320 |

## 5. Overall summary and reconciliation check

| total_sales_records | total_units_sold | total_revenue_rupees | revenue_from_category_report | revenue_reconciliation |
| --- | --- | --- | --- | --- |
| 15 | 122 | Rs. 2,860 | Rs. 2,860 | PASS |
