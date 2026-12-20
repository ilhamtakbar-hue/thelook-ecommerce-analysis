-- Pembahasan tugas 1
-- Soal 1. Berapa jumlah order dengan status Shipped? (Tabel: orders)
SELECT  
  COUNt (order_id)
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE LOWER (status)='shipped';

-- Soal 2. Untuk produk kategori Jeans, berapa rata-rata biaya (cost) dan rata-rata harga retailnya? Bulatkan 2 angka di belakang koma. (Tabel: products)
SELECT 
  DISTINCT(category)
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE category='Jeans';

SELECT 
 ROUND(AVG(cost),2) AS rata_rata_biaya,
 ROUND(AVG(retail_price),2) AS rata_rata_harga_retail
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE category='Jeans';

-- Soal 3. Berapa jumlah pengguna yang datang dari traffic source "Search" dan berumur di bawah 25 tahun? (Tabel: users)

SELECT 
  COUNT(DISTINCT id) AS jumlah_pengguna
FROM `bigquery-public-data.thelook_ecommerce.users`
WHERE traffic_source ='Search' AND age <= 25;

-- Soal 4. Untuk setiap gender, tampilkan jumlah order dan total item yang dibeli. (Tabel: orders)
SELECT gender,
  COUNT(order_id) AS jumlah_order,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY gender;

-- Soal 5. Tampilkan 5 brand di department "Men" dengan rata-rata harga retail tertinggi. (Tabel: products)
SELECT  
  brand,
  department,
  id,
  ROUND(AVG(retail_price),2) AS rata_rata_harga_tertinggi,
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE department = 'Men'
GROUP BY brand, department,id
ORDER BY rata_rata_harga_tertinggi DESC
LIMIT 5;

-- Pembahasan di luar materi (bonus)
-- Fungsi UNION ALL, menggabungkan data serupa dari 2 tabel secara menyeluruh
-- Fungsi UNION DISTINCT, menggabungkan data serupa dari 2 tabel hanya yang unique.

--Contoh: 1.ada berapakah jumlah user id secara total" dari tabel users & tabel orders
-- UNION ALL
(SELECT
  id as user_id
FROM `bigquery-public-data.thelook_ecommerce.users`) -- ada 100rb id
UNION ALL -- dijumlah jadi total ada 225rb id.
(SELECT
  user_id
FROM `bigquery-public-data.thelook_ecommerce.orders`); -- ada 125rb id
-- *NOTES : 1 data tabel dibatasi oleh tanda kurung

-- UNION DISTINCT
(SELECT
  id as user_id
FROM `bigquery-public-data.thelook_ecommerce.users`) -- ada 100rb id
UNION DISTINCT -- dipilah yang unique saja jadi hanya ada 100rb unique id.
(SELECT
  user_id
FROM `bigquery-public-data.thelook_ecommerce.orders`); -- ada 125rb id

-- Contoh : 2. Buatkan daftar 3 produk termurah dan 3 produk termahal, nama dan harganya.
(SELECT
  name,
  ROUND(retail_price,2)
FROM `bigquery-public-data.thelook_ecommerce.products`
ORDER BY retail_price ASC -- termurah
LIMIT 3)
UNION ALL
(SELECT
  name,
  ROUND(retail_price,2)
FROM `bigquery-public-data.thelook_ecommerce.products`
ORDER BY retail_price DESC -- termahal
LIMIT 3);
-- query diatas sudah oke, tapi data yang dihasilkan bisa saja sulit dibaca karena tidak ada keterangan, untuk menambahkan kolom keterangan baru itu bisa memakai tanda "..." untuk menciptakan tabel dummy. contoh : "sertakan kolom keterangan (termurah) dan (termhala)"
(SELECT
  name, -- kolom 1
  ROUND(retail_price,2), -- kolom 2
  "Termurah" AS keterangan, -- kolom 3 dummy yg ditambahkan
FROM `bigquery-public-data.thelook_ecommerce.products`
ORDER BY retail_price ASC -- termurah
LIMIT 3)
UNION ALL
(SELECT
  name, -- kolom 1
  ROUND(retail_price,2), -- kolom 2
  "Termahal" AS keterangan, -- kolom 3 dummy yg ditambahkan
FROM `bigquery-public-data.thelook_ecommerce.products`
ORDER BY retail_price DESC -- termahal
LIMIT 3);
--- ketika menambahkan kolom dummy pada 1 tabel, maka tabel lainnya juga harus ditambahkan juga. karena fungsi UNION tidak akan berjalan jika jumlah kolomnya tidak sama dan urutan yang sama juga

--- LATIHAN
--  Gabungkan daftar gender dari tabel orders dan users, jalankan dengan "UNION ALL" dan "UNION DISTINCT" lalu bandingkan jumlah barisnya !
-- "UNION ALL" 
(SELECT
  gender
FROM `bigquery-public-data.thelook_ecommerce.users`) -- ada 100rb id
UNION ALL -- dijumlah jadi total ada 225rb id.
(SELECT
  gender
FROM `bigquery-public-data.thelook_ecommerce.orders`);-- ada 125rb id

-- "UNION DISTINCT"
(SELECT
  gender
FROM `bigquery-public-data.thelook_ecommerce.users`)
UNION DISTINCT
(SELECT
  gender
FROM `bigquery-public-data.thelook_ecommerce.orders`);

--- Fungsi DATE dan DATE_TRUNC
-- berfungsi untuk mengubah/mengatur format tanggal pada data. yang asalnya lengkap dari tahun sampai detik seperti tipe data timestamp yang dirubah jadi sederhana hanya tgl biasa, atau kebalikan dari tanggal sederhan jadi format waktu yang lengkap (kecuali jam,menit,detik).

-- 1. tampilkan jumlah order perbulan untuk periode sepanjang tahun 2024!
SELECT
  created_at,
  COUNT(*) AS total_order, -- * digunakan ketika yakin jk kolom data yang kita tarik itu unique.
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at >= '2024-01-01' AND created_at <= '2024-12-31'
GROUP BY 1;
-- query diatas sudah memunculkan data yang benar tapi tidak tepat karena data terlalu spesifik sampai unique per detik.

-- merubah format timestamp hanya menjadi format tanggal biasa
SELECT
  DATE(created_at), -- merubah jd format tanggal biasa = Thn-Bln-Hr
  COUNT(*) AS total_order,
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at >= '2024-01-01' AND created_at <= '2024-12-31'
GROUP BY 1;
-- tapi kalau hanya dirubah jadi Thn-Bln-Hr, data tetap kurang tepat karena tidak dikelompokan dalam bulan sepanjang tahun 2024. jadi data waktu yang masih berupa timestamp harus dirubah menjadi bulan.

-- merubah format tanggal menjadi kelompok bulan.
SELECT
  DATE_TRUNC(DATE(created_at),MONTH) AS bulan, -- merubah jd format bulan saja
  COUNT(*) AS total_order,
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at >= '2024-01-01' AND created_at <= '2024-12-31'
GROUP BY 1
ORDER By 1 ASC; -- mengurutkan dari bulan 01~12
-- selain menggunakan <=> untuk periode waktu bisa juga memakai BETWEEN
-- WHERE created_at BETWEEN'2024-01-01' AND '2024-12-31'
