# Mini Project Full-stack Web Development - SQL Database

Proyek implementasi database relasional menggunakan MySQL 8.0 ini mencakup pembuatan Entity Relationship Diagram (ERD), DDL, DML, query SQL (fundamentals, aggregate, conditional logic, dan join), serta optimasi query dengan indexing dan `EXPLAIN`. Proyek ini memodelkan kebutuhan data pada aplikasi web secara terstruktur sebagai dokumentasi pembelajaran sekaligus portofolio dasar database SQL.

---

## Cakupan Assignment

Berdasarkan panduan Mini Project Full-stack Web Development - SQL:

1. **ERD & Database Design**: Perancangan skema database, penentuan Primary Key, Foreign Key, Relationship, dan Cardinality menggunakan notasi Crow's Foot.
2. **DDL & DML**: Pembuatan database dan tabel dengan constraint (`PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`), serta pengisian 10 sampai 15 data per tabel menggunakan `INSERT INTO`.
3. **SQL Fundamentals**: Query dasar menggunakan `SELECT`, `WHERE`, `BETWEEN`, `OR`, `ORDER BY`, `LIMIT`, dan `LIKE`.
4. **Aggregate & Conditional Logic**: Query agregasi dan logika kondisional menggunakan `COUNT`, `AVG`, `GROUP BY`, `HAVING`, dan `CASE WHEN`.
5. **Join Operations**: Penggabungan tabel menggunakan `INNER JOIN`, `LEFT JOIN`, dan `RIGHT JOIN`.
6. **Optimization**: Pembuatan index (`CREATE INDEX`), pembaruan statistik (`ANALYZE TABLE`), pengecekan rencana eksekusi (`EXPLAIN`), dan interpretasi hasil.

---

## Pernyataan Penggunaan AI

Dalam pengerjaan proyek ini, AI digunakan secara terbatas sebagai sarana diskusi dan meminta pendapat secara bertahap (step-by-step), memperoleh saran perbaikan penulisan kode agar lebih bersih dan optimal, serta membantu mengoreksi kesalahan apabila ditemukan error. Perancangan konsep secara menyeluruh, pengambilan keputusan desain, penulisan serta pengujian file SQL, dan penyusunan isi tugas dikerjakan secara mandiri oleh penulis. Penulis bertanggung jawab penuh dan memahami seluruh isi proyek ini.

---

## Tech Stack

- **Database**: MySQL Server 8.0 (`InnoDB`, `utf8mb4`)
- **SQL Client**: DBeaver
- **ERD Tool**: Draw.io (app.diagrams.net)
- **Version Control**: Git & GitHub

---

## Ringkasan Database

Database `db_lms` untuk studi kasus Learning Management System terdiri dari 6 tabel (3 tabel inti dan 3 tabel pengembangan) dengan engine `InnoDB`, charset `utf8mb4`, dan total 84 baris data awal:

- `course_categories`: 10 baris
- `users`: 14 baris
- `courses`: 15 baris
- `enrollments`: 15 baris
- `attendances`: 15 baris
- `assignments`: 15 baris

---

## Daftar Case Study

| No | Case Study | Database | Dokumentasi |
|---:|---|---|---|
| 1 | Learning Management System (LMS) | `db_lms` | [02-lms/README.md](02-lms/README.md) |
| 2 | Marketplace Digital Product | `db_marketplace_digital` | [01-marketplace-digital/README.md](01-marketplace-digital/README.md) |

---

## Struktur Proyek

```
.gitignore
README.md
01-marketplace-digital/
  erd/
  screenshots/
  sql/
  README.md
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

---

## Primary Key dan Foreign Key

Rincian Primary Key dan Foreign Key pada database `db_lms`:

| Tabel | Primary Key | Foreign Key | Fungsi |
|---|---|---|---|
| `course_categories` | `category_id` | - | Master kategori course (`category_name` UNIQUE). |
| `users` | `user_id` | - | Data pengguna: `student`, `instructor`, dan `admin` (`email` UNIQUE). |
| `courses` | `course_id` | `category_id`, `instructor_id` | Daftar course, harga (`DECIMAL(12,2)`), kuota, dan relasi ke kategori serta instructor. |
| `enrollments` | `enrollment_id` | `user_id`, `course_id` | Junction table pendaftaran student ke course (`UNIQUE (user_id, course_id)`). |
| `attendances` | `attendance_id` | `user_id`, `course_id` | Pencatatan check-in, check-out, dan status kehadiran student. |
| `assignments` | `assignment_id` | `course_id` | Daftar tugas (`hands_on`, `assignment`, `pre_test`) dan deadline per course. |

---

## Relationship & Cardinality

Notasi yang digunakan pada ERD ([`02-lms/erd/erd-lms.png`](02-lms/erd/erd-lms.png)) adalah **Crow's Foot** (`||` = tepat satu, `o<` = nol atau banyak):

| Relasi | Jenis | Cardinality | Penjelasan |
|---|---|---|---|
| `course_categories` -> `courses` | One-to-Many (1:N) | `1 : 0..N` | Satu kategori memiliki 0 atau banyak course; satu course masuk tepat 1 kategori. |
| `users` -> `courses` (`instructor_id`) | One-to-Many (1:N) | `1 : 0..N` | Satu instructor dapat membuat 0 atau banyak course; satu course dibuat 1 instructor. |
| `courses` -> `assignments` | One-to-Many (1:N) | `1 : 0..N` | Satu course memiliki 0 atau banyak tugas; satu tugas milik 1 course. |
| `users` <-> `courses` (via `enrollments`) | Many-to-Many (M:N) | `1 : 0..N` di kedua sisi | Dipecah melalui junction table `enrollments` (`users` 1:N `enrollments` dan `courses` 1:N `enrollments`). |
| `users` -> `attendances` | One-to-Many (1:N) | `1 : 0..N` | Satu student dapat memiliki 0 atau banyak catatan kehadiran. |
| `courses` -> `attendances` | One-to-Many (1:N) | `1 : 0..N` | Satu course dapat memiliki 0 atau banyak catatan kehadiran student. |

---

## Cara Menjalankan

1. Pastikan **MySQL Server 8.0** sedang berjalan di lokal (`localhost:3306`).
2. Buka **DBeaver** dan hubungkan ke koneksi MySQL lokal.
3. Jalankan file SQL di folder `02-lms/sql/` secara berurutan menggunakan **Execute SQL Script** (`Alt + X`):
   - `01_ddl_skema.sql` untuk membuat database `db_lms` dan 6 tabel.
   - `02_dml_data.sql` untuk mengisi data awal (10 kategori, 14 user, dan 15 baris pada 4 tabel lainnya; total 84 baris).
   - `03_querries.sql` untuk menjalankan seluruh query dasar, agregasi, kondisional, dan join.
   - `04_optimization.sql` untuk membandingkan output `EXPLAIN` sebelum dan sesudah penambahan index (jalankan satu kali saja agar tidak terjadi duplikasi index).

---

## Screenshot

- **ERD LMS (`db_lms`)**:

![ERD Learning Management System](02-lms/erd/erd-lms.png)

- **Bukti Eksekusi Query & Optimization (`db_lms`)**:
  - [DDL - Daftar 6 Tabel](02-lms/screenshots/01_ddl_tables.jpg)
  - [DML - Data Tabel `users`](02-lms/screenshots/02_dml_users.jpg)
  - [Query `BETWEEN`](02-lms/screenshots/03_query_between.jpg)
  - [Query `LIKE`](02-lms/screenshots/04_query_like.jpg)
  - [Query `CASE WHEN`](02-lms/screenshots/05_query_case_when.png)
  - [`EXPLAIN` Sebelum Index](02-lms/screenshots/06_explain_before.png)
  - [`EXPLAIN` Sesudah Index](02-lms/screenshots/07_explain_after.png)
