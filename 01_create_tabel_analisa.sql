-- =====================================================
-- Tabel Analisa Kimia Farma 2020-2023
-- Dibuat dari: kf_final_transaction, kf_kantor_cabang,
--              kf_product, kf_inventory
-- =====================================================
CREATE OR REPLACE TABLE `kimia_farma.tabel_analisa` AS

WITH inventory_agg AS (
  -- Inventory diringkas dulu per cabang + produk
  -- supaya join tidak menggandakan baris transaksi
  SELECT
    branch_id,
    product_id,
    SUM(opname_stock) AS opname_stock
  FROM `kimia_farma.kf_inventory`
  GROUP BY branch_id, product_id
),

base AS (
  SELECT
    t.transaction_id,
    t.date,                              -- kalau STRING: SAFE.PARSE_DATE('%Y-%m-%d', t.date)
    t.branch_id,
    c.branch_name,
    c.kota,
    c.provinsi,
    c.rating AS rating_cabang,
    t.customer_name,
    t.product_id,
    p.product_name,
    p.product_category,
    t.price AS actual_price,
    t.discount_percentage,               -- kalau nilainya persen (15), bagi 100 di rumus bawah
    t.rating AS rating_transaksi,
    i.opname_stock
  FROM `kimia_farma.kf_final_transaction` t
  LEFT JOIN `kimia_farma.kf_kantor_cabang` c
    ON t.branch_id = c.branch_id
  LEFT JOIN `kimia_farma.kf_product` p
    ON t.product_id = p.product_id
  LEFT JOIN inventory_agg i
    ON t.branch_id = i.branch_id
   AND t.product_id = i.product_id
),

laba AS (
  SELECT
    *,
    -- Persentase gross laba berdasarkan harga obat
    CASE
      WHEN actual_price <= 50000  THEN 0.10
      WHEN actual_price <= 100000 THEN 0.15
      WHEN actual_price <= 300000 THEN 0.20
      WHEN actual_price <= 500000 THEN 0.25
      ELSE 0.30
    END AS persentase_gross_laba
  FROM base
)

SELECT
  transaction_id,
  date,
  branch_id,
  branch_name,
  kota,
  provinsi,
  rating_cabang,
  customer_name,
  product_id,
  product_name,
  product_category,
  actual_price,
  discount_percentage,
  persentase_gross_laba,
  -- nett_sales = harga setelah diskon
  actual_price * (1 - discount_percentage) AS nett_sales,
  -- nett_profit = nett_sales x persentase laba
  actual_price * (1 - discount_percentage) * persentase_gross_laba AS nett_profit,
  rating_transaksi,
  opname_stock
FROM laba;