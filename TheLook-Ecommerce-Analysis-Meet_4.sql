-- soal 1. tampilkan jumlah order dan jumlah item dengan status "Complete" dan "Shipped", dengan syarat hanya total order yang lebih dari 100 !
SELECT 
  status, 
  COUNT(order_id) AS total_order,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status IN ("Complete", "Shipped") --memakai IN menghemat hanya 1x komputasi, AND itu 2x komputasi
GROUP BY status
HAVING COUNT(order_id) > 100 -- membatasi hanya order diatas 100
ORDER BY total_item DESC;

-- soal 2. tampilkan jumlah order dan jumlah item dengan status selain "Complete" dan "Shipped" !
SELECT 
  status, 
  COUNT(order_id) AS total_order,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status NOT IN ("Complete", "Shipped") -- not in (selain)
GROUP BY status
ORDER BY total_item DESC;
-- *Note : penggunaan tanda kutip untuk data dalam fungsi IN/NOT IN itu tergantung jenis data dalam kolom tersebut. contoh untuk status itu dia berupa huruf atau disebutnya STRING, sementara jida di num of item itu dia angkat atau disebutnya INTEGER, data INTEGER itu tidak perlu memakai tanda kutip.

-- soal 3. tampilkan jumlah order setiap bulan sepanjang tahun 2024 !
SELECT
  DATE_TRUNC(DATE(created_at),MONTH) AS bulan, -- DATE : gunanaya merubah timestamp menjadi tanggal saja tanpa jam, DATE_TRUNCH : merubah bentuk tanggalnya misal jadi MONTH.
  COUNT(order_id) AS total_order
FROM `bigquery-public-data.thelook_ecommerce.orders`
-- WHERE created_at >= '2024-01-01' AND created_at <= '2024-12-31' -- cara 1
-- WHERE created_at >= '2024-01-01' AND created_at < '2025-01-01' -- cara 2
WHERE created_at BETWEEN'2024-01-01' AND '2025-01-01' -- cara 3
GROUP BY bulan;

-- soal 4. tampilkan list barang yang memiliki nama "Pants" !
SELECT
  DISTINCt category, 
  ROUND(AVG(retail_price),2) AS harga_barang
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE category LIKE '%Pants%'
GROUP BY category;
-- berguna jika data dalam kolom tersebut berupa nama seperni serial dari suatu produk, penjelasa dll. sangat susah jika mengetik dalam penuh. cukup cari untuk menemukan dalam suatu inisial.
