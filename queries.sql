-- REPORT: 1. Revenue by category
SELECT c.category_name,
       SUM(s.quantity) AS units_sold,
       SUM(s.quantity * s.unit_price) AS revenue_rupees
FROM sales s
JOIN products p ON p.product_id = s.product_id
JOIN categories c ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY revenue_rupees DESC;

-- REPORT: 2. Revenue by region (missing region shown as Unknown)
SELECT COALESCE(NULLIF(TRIM(region), ''), 'Unknown') AS region,
       COUNT(*) AS number_of_sales,
       SUM(quantity) AS units_sold,
       SUM(quantity * unit_price) AS revenue_rupees
FROM sales
GROUP BY COALESCE(NULLIF(TRIM(region), ''), 'Unknown')
ORDER BY revenue_rupees DESC;

-- REPORT: 3. Product performance (includes unsold products)
SELECT p.product_name,
       c.category_name,
       COALESCE(SUM(s.quantity), 0) AS units_sold,
       COALESCE(SUM(s.quantity * s.unit_price), 0) AS revenue_rupees,
       CASE WHEN COUNT(s.sale_id) = 0 THEN 'Unsold' ELSE 'Sold' END AS sales_status
FROM products p
JOIN categories c ON c.category_id = p.category_id
LEFT JOIN sales s ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY revenue_rupees DESC, p.product_name;

-- REPORT: 4. Daily sales
SELECT sale_date,
       COUNT(*) AS number_of_sales,
       SUM(quantity) AS units_sold,
       SUM(quantity * unit_price) AS revenue_rupees
FROM sales
GROUP BY sale_date
ORDER BY sale_date;

-- REPORT: 5. Overall summary and reconciliation check
SELECT
    (SELECT COUNT(*) FROM sales) AS total_sales_records,
    (SELECT SUM(quantity) FROM sales) AS total_units_sold,
    (SELECT SUM(quantity * unit_price) FROM sales) AS total_revenue_rupees,
    (SELECT SUM(category_revenue) FROM (
        SELECT SUM(s.quantity * s.unit_price) AS category_revenue
        FROM sales s
        JOIN products p ON p.product_id = s.product_id
        GROUP BY p.category_id
    )) AS revenue_from_category_report,
    CASE
      WHEN (SELECT SUM(quantity * unit_price) FROM sales) =
           (SELECT SUM(category_revenue) FROM (
               SELECT SUM(s.quantity * s.unit_price) AS category_revenue
               FROM sales s
               JOIN products p ON p.product_id = s.product_id
               GROUP BY p.category_id
           ))
      THEN 'PASS' ELSE 'FAIL'
    END AS revenue_reconciliation;
