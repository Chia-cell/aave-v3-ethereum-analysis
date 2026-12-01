SELECT strftime('%Y-%m', date) AS month,
       COUNT(*) AS observed_days,
       CAST(strftime('%d', date(date, 'start of month', '+1 month', '-1 day')) AS INTEGER) AS expected_days,
       AVG(tvl_usd) / 1e9 AS tvl_billion,
       AVG(borrowed_usd) / 1e9 AS borrowed_billion,
       AVG(1.0 * borrowed_usd / NULLIF(tvl_usd, 0)) * 100 AS borrowed_tvl_ratio_pct
FROM daily_tvl
WHERE tvl_usd > 0 AND borrowed_usd IS NOT NULL
  AND date >= date((SELECT MAX(date) FROM daily_tvl), 'start of month', '-12 months')
  AND date < date((SELECT MAX(date) FROM daily_tvl), 'start of month')
GROUP BY 1 ORDER BY 1;
