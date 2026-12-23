# Case Study: Learning Management System (LMS)

Implementasi database MySQL untuk studi kasus Learning Management System (`db_lms`), mencakup ERD, DDL, DML, query SQL (fundamentals, aggregate, conditional, join), dan optimasi query menggunakan index dan `EXPLAIN`.

Selain 3 entitas wajib (`users`, `course_categories`, `courses`), skema ini dikembangkan dengan 3 tabel tambahan (`enrollments`, `attendances`, `assignments`) untuk merepresentasikan alur pembelajaran bootcamp secara lebih lengkap.

## Tech Stack

- **Database**: MySQL Server 8.0 (`InnoDB`, `utf8mb4`)
- **SQL Client**: DBeaver
- **ERD Tool**: Draw.io

---

## Entity Relationship Diagram (ERD)

File sumber diagram tersedia di [`erd/erd-lms.drawio`](erd/erd-lms.drawio).

![ERD Learning Management System](erd/erd-lms.png)

### Penjelasan Tabel, Primary Key, dan Foreign Key

| Tabel | Primary Key | Foreign Key | Keterangan |
|---|---|---|---|
| `course_categories` | `category_id` | - | Menyimpan daftar kategori course (`category_name` UNIQUE). |
| `users` | `user_id` | - | Menyimpan data pengguna dengan peran `student`, `instructor`, atau `admin` (`email` UNIQUE). |
| `courses` | `course_id` | `category_id` -> `course_categories.category_id`, `instructor_id` -> `users.user_id` | Menyimpan data course beserta harga (`DECIMAL(12,2)`), kuota, dan instructor pembuatnya. |
| `enrollments` | `enrollment_id` | `user_id` -> `users.user_id`, `course_id` -> `courses.course_id` | Junction table untuk pendaftaran student ke course dengan constraint `UNIQUE (user_id, course_id)`. |
| `attendances` | `attendance_id` | `user_id` -> `users.user_id`, `course_id` -> `courses.course_id` | Mencatat kehadiran student (`check_in_at`, `check_out_at`, dan status `present`/`late`/`absent`). |
| `assignments` | `assignment_id` | `course_id` -> `courses.course_id` | Menyimpan tugas/evaluasi pada setiap course (`hands_on`, `assignment`, `pre_test`) beserta deadline. |

### Relationship dan Cardinality

Notasi yang digunakan pada ERD adalah **Crow's Foot** (`||` berarti tepat satu, `o<` berarti nol atau banyak):

- `course_categories` **1 : N** `courses` — Satu kategori dapat memiliki 0 atau banyak course; satu course wajib termasuk dalam tepat 1 kategori.
- `users` **1 : N** `courses` (melalui `instructor_id`) — Satu user berperan sebagai instructor dapat membuat 0 atau banyak course; satu course dibuat oleh tepat 1 instructor.
- `courses` **1 : N** `assignments` — Satu course dapat memiliki 0 atau banyak assignment; satu assignment dimiliki oleh tepat 1 course.
- `users` **1 : N** `enrollments` dan `courses` **1 : N** `enrollments` — Membentuk relasi logis **Many-to-Many (M : N)** antara student dan course.
- `users` **1 : N** `attendances` dan `courses` **1 : N** `attendances` — Mencatat riwayat kehadiran student pada course yang diikuti.

---

## Setup & Jalankan

1. Buka **DBeaver** dan pilih koneksi **MySQL 8.0** (`localhost:3306`).
2. Buka dan jalankan file di folder `sql/` secara berurutan menggunakan **Execute SQL Script** (`Alt + X`):

| Urutan | File | Deskripsi |
|---:|---|---|
| 1 | [`sql/01_ddl_skema.sql`](sql/01_ddl_skema.sql) | Membuat database `db_lms` dan 6 tabel beserta constraint PK, FK, `UNIQUE`, `CHECK`, `ON UPDATE`, dan `ON DELETE`. |
| 2 | [`sql/02_dml_data.sql`](sql/02_dml_data.sql) | Mengisi data awal sebanyak 84 baris total: `course_categories` (10), `users` (14), `courses` (15), `enrollments` (15), `attendances` (15), `assignments` (15). |
| 3 | [`sql/03_querries.sql`](sql/03_querries.sql) | Menjalankan seluruh query SQL Fundamentals, Aggregate & Conditional Logic, dan Join Statements. |
| 4 | [`sql/04_optimization.sql`](sql/04_optimization.sql) | Mengecek `EXPLAIN` sebelum index, membuat 3 index, menjalankan `ANALYZE TABLE`, mengecek `EXPLAIN` sesudah index, dan menampilkan daftar index. |

Catatan: File `04_optimization.sql` sebaiknya dijalankan satu kali saja karena perintah `CREATE INDEX` akan menghasilkan error duplikasi jika dijalankan ulang pada database yang sama.

---

## Ringkasan Query (`sql/03_querries.sql`)

### 1. SQL Fundamentals
- Menampilkan seluruh data dari tabel `courses`.
- Menampilkan kolom `course_name` dan `price` saja.
- Menampilkan course dengan harga antara `50000` sampai `200000` (`BETWEEN`).
- Menampilkan course dengan `quota = 0` atau `price > 500000` (`OR`).
- Menampilkan 5 course dengan harga tertinggi (`ORDER BY price DESC LIMIT 5`).
- Pencarian course berdasarkan kata kunci judul menggunakan `LIKE '%SQL%'`.

### 2. Aggregate & Conditional Logic
- Menghitung total user yang terdaftar (`COUNT(*)`).
- Menghitung total course yang tersedia (`COUNT(*)`).
- Menghitung jumlah course per kategori (`LEFT JOIN` + `GROUP BY`).
- Menghitung rata-rata harga course per kategori (`AVG` + `ROUND` + `GROUP BY`).
- Menampilkan kategori yang memiliki lebih dari 3 course (`HAVING COUNT(c.course_id) > 3`).
- Pengelompokan label harga course (`Murah`, `Menengah`, `Premium`) menggunakan `CASE WHEN`.

### 3. Join Statements
- Daftar course beserta nama kategorinya (`INNER JOIN`).
- Semua kategori meskipun belum memiliki course (`LEFT JOIN`).
- Semua kategori dari sisi tabel kanan meskipun belum memiliki course (`RIGHT JOIN`).
- Semua user meskipun belum pernah mengupload course (`LEFT JOIN`).
- Daftar course beserta nama instructor yang membuatnya (`INNER JOIN`).
- Jumlah course yang dibuat oleh masing-masing instructor (`LEFT JOIN` + `GROUP BY`).
- Query tambahan untuk tabel pengembangan: daftar pendaftaran (`enrollments`), daftar tugas (`assignments`), dan riwayat kehadiran (`attendances`).

---

## Optimasi Query (`sql/04_optimization.sql`)

### Index yang Ditambahkan

| Nama Index | Tabel | Kolom | Tujuan |
|---|---|---|---|
| `idx_courses_price` | `courses` | `(price)` | Mempercepat filter rentang harga (`WHERE price BETWEEN ...`). |
| `idx_courses_quota_price` | `courses` | `(quota, price)` | Mendukung pencarian berdasarkan kondisi `quota` dan `price`. |
| `idx_assignments_deadline` | `assignments` | `(deadline)` | Mempercepat filter dan pengurutan jadwal deadline (`ORDER BY deadline`). |

### Interpretasi Hasil `EXPLAIN`

- **Sebelum penambahan index (`Results 1`)**: Pada query `WHERE price BETWEEN 50000 AND 200000`, kolom `type` bernilai `ALL` (full table scan), `possible_keys` bernilai `NULL`, dan `key` bernilai `NULL` karena belum ada index pada kolom `price`.
- **Sesudah penambahan index (`Results 1 (6)`)**: Pada query yang sama, kolom `type` berubah dari `ALL` menjadi `range` dan `possible_keys` menampilkan `idx_courses_price`. Perubahan ini menunjukkan MySQL optimizer langsung memanfaatkan B-Tree index untuk membatasi rentang baris yang dibaca tanpa memindai seluruh tabel.
- **Dampak pada skala besar**: Pada tabel berisi ribuan hingga jutaan baris, pengurangan scan dari `ALL` ke `range` memangkas jumlah baris yang dipindai (`rows`) dan waktu eksekusi secara signifikan, termasuk membantu query pengurutan agar terhindar dari proses `Using filesort`.

---

## Bukti Screenshot

### 1. DDL - Daftar 6 Tabel (`db_lms`)
![DDL Tables](screenshots/01_ddl_tables.jpg)

### 2. DML - Data Tabel `users` (14 Baris)
![DML Users](screenshots/02_dml_users.jpg)

### 3. Basic Query - `BETWEEN 50000 AND 200000`
![Query BETWEEN](screenshots/03_query_between.jpg)

### 4. Basic Query - `LIKE '%SQL%'`
![Query LIKE](screenshots/04_query_like.jpg)

### 5. Conditional Logic - `CASE WHEN`
![Query CASE WHEN](screenshots/05_query_case_when.png)

### 6. Optimization - `EXPLAIN` Sebelum Index (`type: ALL`, `possible_keys: NULL`)
![EXPLAIN Before Index](screenshots/06_explain_before.png)

### 7. Optimization - `EXPLAIN` Sesudah Index (`type: range`, `possible_keys: idx_courses_price`)
![EXPLAIN After Index](screenshots/07_explain_after.png)

---

## Struktur Folder LMS

```
02-lms/
  erd/
    erd-lms.drawio
    erd-lms.png
  screenshots/
    01_ddl_tables.jpg
    02_dml_users.jpg
    03_query_between.jpg
    04_query_like.jpg
    05_query_case_when.png
    06_explain_before.png
    07_explain_after.png
  sql/
    01_ddl_skema.sql
    02_dml_data.sql
    03_querries.sql
    04_optimization.sql
  README.md
```
