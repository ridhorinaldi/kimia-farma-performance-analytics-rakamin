-- 1. Jumlah baris harus sama dengan tabel transaksi
SELECT COUNT(*) FROM `kimia_farma.tabel_analisa`;
SELECT COUNT(*) FROM `kimia_farma.kf_final_transaction`;

-- 2. Cek data kosong hasil join
SELECT COUNT(*) FROM `kimia_farma.tabel_analisa`
WHERE branch_name IS NULL OR product_name IS NULL;

-- 3. Cek sample hasil
SELECT * FROM `kimia_farma.tabel_analisa` LIMIT 20;