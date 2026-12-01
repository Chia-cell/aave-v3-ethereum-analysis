SELECT COALESCE(collateral_asset, 'Unknown') AS asset, COUNT(*) AS events
FROM liquidations WHERE date BETWEEN '2026-05-08' AND '2026-07-02'
GROUP BY 1 ORDER BY events DESC, asset;
