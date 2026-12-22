# Analisis Kinerja Bisnis Kimia Farma 2020-2023

Project-Based Internship (Rakamin Academy x Kimia Farma) - Big Data Analytics

## Tujuan
Mengevaluasi kinerja bisnis Kimia Farma tahun 2020-2023 menggunakan
Google BigQuery dan Google Looker Studio.

## Tools
- Google BigQuery (SQL)
- Google Looker Studio

## Dataset
| Tabel | Isi |
|---|---|
| kf_final_transaction | Data transaksi |
| kf_inventory | Stok produk per cabang |
| kf_kantor_cabang | Data cabang (kota, provinsi, rating) |
| kf_product | Data produk dan kategori |

## Tabel Analisa
Dibuat dengan menggabungkan (join) 4 tabel di atas.

Kolom utama: transaction_id, date, branch_id, branch_name, kota, provinsi,
rating_cabang, customer_name, product_id, product_name, actual_price,
discount_percentage, persentase_gross_laba, nett_sales, nett_profit,
rating_transaksi.

### Rumus
- nett_sales = actual_price x (1 - discount_percentage)
- nett_profit = nett_sales x persentase_gross_laba

### Persentase Gross Laba
| Harga Obat | Laba |
|---|---|
| <= Rp 50.000 | 10% |
| > Rp 50.000 - 100.000 | 15% |
| > Rp 100.000 - 300.000 | 20% |
| > Rp 300.000 - 500.000 | 25% |
| > Rp 500.000 | 30% |

## Struktur Repository
- `sql/` : query BigQuery
- `screenshots/` : tangkapan layar hasil

## Dashboard
Link: (ISI link Looker Studio kamu)

## Hasil Utama
1. (ISI insight 1, contoh: Nett sales tertinggi terjadi pada tahun ...)
2. (ISI insight 2, contoh: Provinsi dengan profit terbesar adalah ...)
3. (ISI insight 3, contoh: Cabang dengan rating tinggi tetapi rating transaksi rendah adalah ...)

## Rekomendasi
1. (ISI rekomendasi 1)
2. (ISI rekomendasi 2)

## Preview Dashboard
![Dashboard](screenshots/03_dashboard.png)

## Author
(ISI Nama Lengkap)
LinkedIn: (ISI link LinkedIn)
