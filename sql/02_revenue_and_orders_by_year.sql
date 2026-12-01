-- Revenue and orders by year, 2022 and 2023 (prism_star)
SELECT d.year,
       SUM(s.line_revenue) AS revenue,
       COUNT(DISTINCT s.transaction_id) AS orders
FROM `prism-acquire.prism_star.fact_sales` AS s
JOIN `prism-acquire.prism_star.dim_date` AS d ON s.date = d.date
WHERE d.year IN (2022, 2023)
GROUP BY d.year
ORDER BY d.year;
