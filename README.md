# Campus Stationery Sales Report (SQLite)

## 1. Project objective
Create a small local SQLite database for a campus stationery shop and prepare five manager-friendly sales reports.

## 2. Database grain and schema
- **Categories:** one row per product category.
- **Products:** one row per product; each product belongs to one category.
- **Sales:** one row per sale transaction.
- Each sale stores `sale_date` as ISO text (`YYYY-MM-DD`), quantity as an integer, and the unit selling price as an integer number of rupees.
- Revenue is calculated as `quantity * unit_price`.

## 3. Included sample data
- 3 categories, 6 products and 15 synthetic sales.
- Product `Watercolour Set` has no sales, so it tests the unsold-product case.
- One sale has a missing region (`NULL`); the region report displays it as `Unknown`.
- All records are fictional and contain no personal data.

## 4. Reports produced
Running the Python script creates `report.md` with five reports:
1. Revenue and units sold by category.
2. Revenue and sales count by region, including `Unknown`.
3. Product performance, including products with zero sales.
4. Daily sales totals.
5. Overall sales summary and a revenue reconciliation check.

The reconciliation compares total revenue from all sales with the sum of category revenue. It should display `PASS`.

## 5. Requirements
- Python 3.9 or later
- SQLite (included with Python; no separate installation is normally required)
- No third-party Python packages

## 6. Exact execution steps (Windows)
1. Extract the project ZIP or open the project folder.
2. Open the folder in VS Code.
3. Open **Terminal → New Terminal**.
4. Run:

   ```bash
   python run_queries.py
   ```

   If `python` is not recognized, try:

   ```bash
   py run_queries.py
   ```

5. Open `report.md` to view the generated reports.

The script recreates `stationery_sales.db` each time, then runs every query in `queries.sql` and writes the results to `report.md`.

## 7. Files
- `schema.sql` – table definitions and synthetic inserts.
- `queries.sql` – five report queries and reconciliation.
- `run_queries.py` – creates the database, executes the queries and writes the report.
- `README.md` – project documentation.
- `report.md` – generated manager report (created after running the script).
- `stationery_sales.db` – generated local SQLite database.

## 8. Limitations
This is a small synthetic teaching dataset, not real shop data. It does not model returns, discounts, tax, suppliers, inventory movements or multiple currencies. Dates are stored as ISO-formatted text and are not intended to represent a complete accounting system.
