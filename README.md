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
Dibuat dengan menggabungkan 4 tabel di atas.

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
1. **Tren pendapatan:** Nett sales [naik/turun] dari Rp [angka tahun 2020] pada 2020
   menjadi Rp [angka tahun 2023] pada 2023. Tahun tertinggi adalah [tahun] sebesar Rp [angka].
2. **Wilayah terbaik:** Provinsi [provinsi 1], [provinsi 2], dan [provinsi 3] memiliki
   total profit terbesar. [Provinsi 1] unggul dengan profit Rp [angka].
3. **Kualitas layanan:** Cabang [nama cabang 1] dan [nama cabang 2] memiliki rating cabang
   tinggi ([angka]) tetapi rating transaksi rendah ([angka]), artinya ada selisih antara
   citra cabang dan pengalaman transaksi.
4. **Produk:** Kategori [nama kategori] memberi profit terbesar, yaitu Rp [angka].

## Rekomendasi
1. Evaluasi proses layanan transaksi (antrean, ketersediaan stok, kecepatan kasir) di cabang
   dengan rating cabang tinggi tetapi rating transaksi rendah, seperti [nama cabang].
2. Perkuat promosi dan ketersediaan stok di provinsi dengan profit rendah, sementara
   provinsi unggulan seperti [provinsi 1] dipertahankan.
3. Prioritaskan stok dan promosi pada kategori [nama kategori] yang margin dan profitnya tinggi.
4. Tinjau kebijakan diskon agar tidak menggerus profit, terutama pada produk dengan margin rendah.

## Preview Dashboard
![Dashboard](screenshots/03_dashboard.png)

## Author
(ISI Nama Lengkap)
LinkedIn: (ISI link LinkedIn)
