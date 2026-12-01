WITH per_address AS (
 SELECT LOWER(liquidatee) AS address, COUNT(*) AS events
 FROM liquidations
 WHERE date BETWEEN '2026-05-08' AND '2026-07-02'
 AND liquidatee IS NOT NULL AND TRIM(liquidatee) <> ''
 GROUP BY 1
), ranked AS (
 SELECT *, NTILE(10) OVER (ORDER BY events DESC, address) AS decile
 FROM per_address
)
SELECT decile, COUNT(*) AS addresses, SUM(events) AS events
FROM ranked GROUP BY decile ORDER BY decile;
