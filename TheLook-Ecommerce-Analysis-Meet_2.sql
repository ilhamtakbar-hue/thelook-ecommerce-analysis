-- 1. Berapa jumlah order yang ada ?
SELECT COUNT (order_id) 
FROM `bigquery-public-data.thelook_ecommerce.orders`;

-- 2. Berapa jumlah order yang sudah selesai ?
SELECT COUNT (order_id) 
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status='Complete';

-- 3. Berapa jumlah order yang sudah selesai ? dan pembelinya perempuan?
SELECT COUNT (order_id) 
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status='Complete' AND gender='F';

-- 4. Cara mencari data tanpa bingung huruf besar kecil.
SELECT COUNT (order_id) 
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE UPPER(status)='COMPLETE';

-- 5. Berapa harga dari barang ?
SELECT retail_price
FROM `bigquery-public-data.thelook_ecommerce.products`;

-- 6. Berapa harga dari barang ? bulatkan harga 2 angka dibelakang koma!
SELECT 
 ROUND(retail_price,2)
FROM `bigquery-public-data.thelook_ecommerce.products`;

-- 7. Berapa harga dari barang  yang termahal dan yang termurah ?
SELECT
 MIN(retail_price) AS harga_terendah,
 MAX(retail_price) AS harga_termahal
FROM `bigquery-public-data.thelook_ecommerce.products`;

-- 8. Berapa harga rata rata dari barang ? bulatkan harga 2 angka dibelakang koma!
SELECT 
 ROUND(AVG(retail_price),2) AS harga_rata_rata
FROM `bigquery-public-data.thelook_ecommerce.products`;

-- 9. Berapa beban biaya yang dibutuhkan untuk setiap produk ? total dan rata ratanya ! di bagian perempuan lalu bulatkan!
SELECT
 ROUND(SUM(cost),0) AS total_biaya,
 ROUND(AVG(cost),0) AS rata_rata_biaya
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE department='Women';

-- 10. Berapa jumlah pelanggan yang memesan ? (data unique pakai distinct)
SELECT
 COUNT(DISTINCT user_id)
 FROM `bigquery-public-data.thelook_ecommerce.orders`;

-- 11. Berapa jumlah rata rata item per order yang dibatalkan atau dikembalikan?
SELECT 
 ROUND(AVG(num_of_item),0)
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status='Cancelled'OR status='Returned';

-- 12. Tampilkan jumlah order untuk setiap status, dan urutkan dari yang terbanyak
SELECT 
 gender, -- dimension
 status,-- dimension
 COUNT(order_id) AS jumlah_order -- measure
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY gender,status
ORDER BY jumlah_order DESC;

--- bisa juga
SELECT 
 gender, -- urutan 1
 status,-- urutan 2
 COUNT(order_id) AS jumlah_order -- urutan 3
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY 1,2
ORDER BY 3 DESC;

-- 13. Tampilkan 5 kategori produk dengan rata rata harga retail tertinggi
SELECT
 category,
 AVG(retail_price) AS rata_rata_harga
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;

-- PR SOAL LATIHAN 1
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
 ROUND(AVG(retail_price),2) AS harga_retail
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE category='Jeans';

-- Soal 3. Berapa jumlah pengguna yang datang dari traffic source Search dan berumur di bawah 25 tahun? (Tabel: users)

SELECT 
  COUNT(DISTINCT id) AS jumlah_pengguna
FROM `bigquery-public-data.thelook_ecommerce.users`
WHERE traffic_source='Search' AND age <= 25;

-- Soal 4. Untuk setiap gender, tampilkan jumlah order dan total item yang dibeli. (Tabel: orders)
SELECT gender,
  COUNT(order_id) AS jumlah_order,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY gender;

-- Soal 5. Tampilkan 5 brand di department Men dengan rata-rata harga retail tertinggi. (Tabel: products)
SELECT  brand,
  ROUND(AVG(retail_price),2) AS rata_rata_harga_tertinggi
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY brand
ORDER BY rata_rata_harga_tertinggi DESC
LIMIT 5;


-- SOAL LATIHAN PPT sesi 2
-- soal 1. tampilkan 10 data order terbaru berdasarkan tanggal pemesanan !
SELECT order_id, created_at, gender,
FROM `bigquery-public-data.thelook_ecommerce.orders` 
ORDER BY 2 DESC
LIMIT 10;

-- soal 2, tampilkan order dengan status "complete" dan jumlah item lebih dari 1 !
SELECT order_id,status,num_of_item,
FROM `bigquery-public-data.thelook_ecommerce.orders` 
WHERE LOWER (status) = 'complete' AND num_of_item > 1;

-- soal 3. tampilkan daftar status order unik "tanpa duplikasi" !
SELECT DISTINCT status,
  COUNT(order_id) AS total_order
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY status;

-- soal 4. tampilkan 10 order dengan jumlah item terbanyak !
SELECT order_id,
  MAX(num_of_item) AS jumlah_item
FROM `bigquery-public-data.thelook_ecommerce.orders` 
GROUP BY 1
ORDER BY 2 DESC
LIMIT 10;
