CREATE OR REPLACE VIEW `kimia_farma.top5_rating_cabang` AS
SELECT
  branch_id,
  branch_name,
  provinsi,
  MAX(rating_cabang)      AS rating_cabang,
  ROUND(AVG(rating_transaksi), 2) AS avg_rating_transaksi
FROM `kimia_farma.tabel_analisa`
GROUP BY branch_id, branch_name, provinsi
ORDER BY rating_cabang DESC, avg_rating_transaksi ASC
LIMIT 5;