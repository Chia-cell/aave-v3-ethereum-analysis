SELECT date, COUNT(*) AS events FROM liquidations
WHERE date BETWEEN '2026-05-08' AND '2026-07-02'
GROUP BY date ORDER BY date;
