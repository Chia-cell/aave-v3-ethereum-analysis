SELECT LOWER(liquidatee) AS address, COUNT(*) AS events
FROM liquidations
WHERE date BETWEEN '2026-05-08' AND '2026-07-02'
  AND liquidatee IS NOT NULL AND TRIM(liquidatee) <> ''
GROUP BY 1 ORDER BY events DESC, address;
