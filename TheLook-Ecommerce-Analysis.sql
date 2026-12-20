-- 1. Fungsi CASE WHEN sebagai pengkategory atau pengalias. contoh : "buat kolom terjemahan dari status order ke dalam bahasa indonesia"
SELECT
  order_id,
  status,
  CASE
    WHEN status = 'Complete' THEN 'Selesai' -- WHEN = ketika... THEN = maka ...
    WHEN status = 'Shipped' THEN 'Dikirim'
    WHEN status = 'Processing' THEN 'Diproses'
    WHEN status = 'Cancelled' THEN 'Dibatalkan'
    WHEN status = 'Returned' THEN 'Dikembalikan'
    ELSE 'Status Lain' -- ELSE = Kondisi lainnya yg tidak mau dikategorikan
  END AS status_category -- END AS = Berakhir sebagai kolom...
FROM `bigquery-public-data.thelook_ecommerce.orders`;

-- 2. Fungsi SUB QUERY dan ETC sebagai penambah sumber data yang berupa query yang sebelumnya sudah dibuat. contoh

-- buat dulu query sumber data nya, "kategorikan jumlah order menjadi kelompok sedikit, sedang"
SELECT
  order_id,
  num_of_item,
  CASE
    WHEN num_of_item <= 2 THEN 'Sedikit'
    WHEN num_of_item <= 4 THEN 'Sedang'
  END AS item_category
FROM `bigquery-public-data.thelook_ecommerce.orders`;

-- lanjut buat query yang menggunakan sumber data diatas contoh; "Berapa banyak order yang termasuk kategori sedikit dan sedang ?"
SELECT
  item_category,
  COUNT(DISTINCT order_id) AS total_order
FROM
(      -- kurung buka sebagai penanda awal sumber query
SELECT
  order_id,
  num_of_item,
  CASE
    WHEN num_of_item <= 2 THEN 'Sedikit'
    WHEN num_of_item <= 4 THEN 'Sedang'
  END AS item_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
)    -- kurung tutup sebagai penanda akhir sumber query
GROUP BY 1;
-- tapi jika memakai SUB QUERY maka query sumber data harus selalu ditulis ulang jika ingin dipanggil lagi karena sebagai FROM dalam query, sementara ada yang lebih simpel yaitu CTE, cte berarti menjadikan query sbg sumber data tapi dibuat sebagai tabel sementara dengan mengaliaskannya. Contoh: "Berapa banyak order yang termasuk kategori sedikit dan sedang ?". Fungsinya memakai code 'WITH'

WITH -- memunculkan dulu query data sumber sebagai sebua tabel
cek_category AS (
SELECT
  order_id,
  num_of_item,
  CASE
    WHEN num_of_item <= 2 THEN 'Sedikit'
    WHEN num_of_item <= 4 THEN 'Sedang'
  END AS item_category
FROM `bigquery-public-data.thelook_ecommerce.orders`  
)
SELECT
  item_category,
  COUNT(DISTINCT order_id) AS total_order
FROM cek_category
GROUP BY 1;
-- dengan menggunaan CTE maka query data sumber tidak perlu ditulis ulang tapi cukup panggil nama tabel aliasnya (cek_category).
-- * satu WHEN itu dianggap 1 baris syarat. penulisannya juga dibiasakan 1 baris. agar mudah tracking.

-- 3. Menggabungkan beberapa syarat sekaligus dalam satu baris WHEN menggunakan AND. "Kategorkan order yang statusnya Complete dengan jumlah order lebih dari 3 sebagai (Complete - Banyak), kurang dari 3 (Complete - Sedikit), buat dalam kolom (order_category)"
SELECT
  order_id,
  status,
  num_of_item,
  CASE
    WHEN status = 'Complete' AND num_of_item >= 3 THEN 'Complete - Banyak'
    WHEN status = 'Complete' THEN 'Complete - Sedikit'
    ELSE 'Status Lain' -- ELSE ketika banyak data di kolom tsb tapi kita tidak ingin mengkategorykannya, jadi cukup buat sebagai "lain-lainnya".
  END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`;

-- Bisa juga memakai OR,
SELECT
  order_id,
  status,
  CASE
    WHEN status = 'Complete' OR status = 'Shipped' THEN 'Order Selesai/Dikirim'
    WHEN status = 'Cancelled' OR status = 'Returned' THEN 'Order Bermasalah'
    ELSE 'Dalam Proses'
  END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`;

-- atau IN
SELECT
  order_id,
  status,
  CASE
    WHEN status IN ('Complete','Shipped') THEN 'Order Selesai/Dikirim'
    WHEN status IN ('Cancelled','Returned') THEN 'Order Bermasalah'
    ELSE 'Dalam Proses'
  END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`;

-- 4. Bisa juga memakai agregasi COUNT, SUM dll. "Hitung banyak order dengan masing masing status, lalu kategorykan pesanan diatas 20rb pcs = banyak, kurang = sedikit"
SELECT
  status,
  COUNT(DISTINCT order_id) AS total_order,
  CASE
    WHEN COUNT(DISTINCT order_id)>=20000 THEN 'Banyak'
    ELSE 'Sedikit'
  END AS category
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY 1;

-- 5. fungsi JOIN, untuk mengabungkan data dari 2 tabel.
-- INNER JOIN (menggabungkan semua data dari 2 tabel dgn 1 kolom serupa sebagai KEY JOIN)
-- "Buat tabel detail pesanan berupa status dan data pelanggan"
SELECT
  o.order_id,
  o.status,
  o.user_id,
  u.first_name,
  u.last_name
FROM `bigquery-public-data.thelook_ecommerce.orders` AS o
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` AS u
ON o.user_id = u.id
LIMIT 100;

-- "Buat tabel detail pesanan berupa status dan data pelanggan dan 1 kolom kategori alias dari status"
SELECT
  o.order_id,
  o.status,
  o.user_id,
  u.first_name,
  u.last_name,
  CASE
    WHEN o.status = 'Complete' THEN 'Selesai'
    WHEN o.status = 'Shipped' THEN 'Dikirim'
    WHEN o.status = 'Processing' THEN 'Diproses'
    WHEN o.status = 'Cancelled' THEN 'Dibatalkan'
    WHEN o.status = 'Returned' THEN 'Dikembalikan'
    ELSE 'Status Lain'
  END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders` AS o
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` AS u
ON o.user_id = u.id
LIMIT 100;
