SELECT
  residue,
  COUNT(*) AS batches,
  ROUND(100 * (1 - SUM(dry_weight_kg) / SUM(wet_weight_kg)), 1) AS moisture_pct
FROM harvest.readings
GROUP BY residue
ORDER BY moisture_pct DESC;
