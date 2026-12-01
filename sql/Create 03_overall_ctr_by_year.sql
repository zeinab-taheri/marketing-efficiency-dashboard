-- Overall CTR, all platforms combined, 2022 and 2023 (prism_star)
SELECT d.year,
       SAFE_DIVIDE(SUM(a.clicks), SUM(a.impressions)) AS overall_ctr
FROM `prism-acquire.prism_star.fact_ad_spend_daily` AS a
JOIN `prism-acquire.prism_star.dim_date` AS d ON a.date = d.date
WHERE d.year IN (2022, 2023)
GROUP BY d.year
ORDER BY d.year;
