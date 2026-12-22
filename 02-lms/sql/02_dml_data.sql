USE db_lms;

INSERT INTO course_categories (category_name, description) VALUES
('Backend Development', 'Pengembangan server, API, dan arsitektur aplikasi sisi backend'),
('Database & SQL', 'Perancangan ERD, query SQL, indexing, dan optimasi database'),
('Frontend Development', 'Antarmuka web modern dengan HTML, CSS, JavaScript, dan framework'),
('DevOps & Cloud', 'Deployment, CI/CD, containerization, dan infrastruktur cloud'),
('UI/UX Design', 'Riset pengguna, wireframing, prototyping, dan desain produk digital'),
('Data Science', 'Analisis data, statistik, visualisasi, dan dasar machine learning'),
('Mobile Development', 'Pembuatan aplikasi Android dan iOS lintas platform'),
('Cybersecurity', 'Dasar keamanan jaringan, web security, dan ethical hacking'),
('Game Development', 'Pembuatan game 2D dan 3D beserta mekanika gameplay'),
('Blockchain', 'Dasar smart contract, kriptografi, dan aplikasi terdesentralisasi');

INSERT INTO users (name, email, password_hash, role) VALUES
('Budi Santoso', 'budi.instructor@lms.test', 'hash_budi_001', 'instructor'),
('Siti Rahmawati', 'siti.instructor@lms.test', 'hash_siti_002', 'instructor'),
('Andi Wijaya', 'andi.instructor@lms.test', 'hash_andi_003', 'instructor'),
('Dewi Lestari', 'dewi.instructor@lms.test', 'hash_dewi_004', 'instructor'),
('Rizky Pratama', 'rizky.student@lms.test', 'hash_rizky_005', 'student'),
('Nadia Putri', 'nadia.student@lms.test', 'hash_nadia_006', 'student'),
('Fajar Nugroho', 'fajar.student@lms.test', 'hash_fajar_007', 'student'),
('Aulia Rahman', 'aulia.student@lms.test', 'hash_aulia_008', 'student'),
('Dimas Saputra', 'dimas.student@lms.test', 'hash_dimas_009', 'student'),
('Intan Permata', 'intan.student@lms.test', 'hash_intan_010', 'student'),
('Bagas Kurniawan', 'bagas.student@lms.test', 'hash_bagas_011', 'student'),
('Citra Maharani', 'citra.student@lms.test', 'hash_citra_012', 'student'),
('Rafi Hidayat', 'rafi.student@lms.test', 'hash_rafi_013', 'student'),
('Tiara Kusuma', 'tiara.student@lms.test', 'hash_tiara_014', 'student'),
('Hendra Gunawan', 'hendra.admin@lms.test', 'hash_hendra_015', 'admin');

INSERT INTO courses (category_id, instructor_id, course_name, description, price, quota) VALUES
(1, 1, 'Node.js & Express Fundamental', 'Belajar membangun REST API dari nol dengan Express', 150000.00, 30),
(1, 1, 'Laravel Routing dan Controller Dasar', 'Memahami routing, controller, dan MVC di Laravel', 180000.00, 25),
(1, 2, 'Backend Architecture Clean Code', 'Pola arsitektur layered, service, dan repository', 650000.00, 20),
(1, 3, 'REST API Authentication dengan JWT', 'Implementasi login, refresh token, dan middleware', 320000.00, 0),
(2, 2, 'SQL Fundamentals untuk Pemula', 'Belajar SELECT, WHERE, ORDER BY, dan filter data', 99000.00, 40),
(2, 2, 'Database Design & ERD Mastery', 'Merancang skema database relasional yang efisien', 125000.00, 35),
(2, 1, 'SQL Join, Aggregate & Subquery', 'Menggabungkan banyak tabel dan laporan analitik', 200000.00, 30),
(2, 3, 'MySQL Performance & Indexing', 'Optimasi query lambat menggunakan index dan EXPLAIN', 750000.00, 15),
(3, 3, 'HTML CSS Responsive Layout', 'Membangun layout web adaptif dengan Flexbox dan Grid', 50000.00, 0),
(3, 1, 'React JS Modern Hooks', 'Manajemen state dan komponen interaktif dengan React', 550000.00, 25),
(4, 2, 'Docker Container untuk Developer', 'Membungkus aplikasi dan database ke dalam container', 450000.00, 20),
(4, 3, 'Cloud Deployment & CI/CD Pipeline', 'Otomasi build dan deploy aplikasi ke server cloud', 850000.00, 10),
(5, 1, 'UI/UX Wireframing dengan Figma', 'Membuat alur pengguna dan prototype aplikasi web', 45000.00, 30),
(6, 2, 'Python Data Analysis Bootcamp', 'Olah dan visualisasi data dengan Pandas dan Matplotlib', 950000.00, 15),
(7, 1, 'Flutter Mobile App Starter', 'Membuat aplikasi mobile sederhana dengan Flutter', 350000.00, 20);

INSERT INTO enrollments (user_id, course_id, status) VALUES
(5, 1, 'active'),
(5, 5, 'completed'),
(6, 2, 'active'),
(6, 6, 'completed'),
(7, 5, 'active'),
(7, 7, 'active'),
(8, 8, 'active'),
(9, 1, 'dropped'),
(10, 10, 'active'),
(11, 11, 'completed'),
(12, 12, 'active'),
(13, 13, 'completed'),
(14, 14, 'active'),
(8, 2, 'active'),
(9, 5, 'active');

INSERT INTO attendances (user_id, course_id, check_in_at, check_out_at, status) VALUES
(5, 1, '2026-12-20 19:00:00', '2026-12-20 21:30:00', 'present'),
(5, 5, '2026-12-21 19:02:00', '2026-12-21 21:30:00', 'present'),
(6, 2, '2026-12-22 19:15:00', '2026-12-22 21:30:00', 'late'),
(6, 6, '2026-12-19 19:00:00', '2026-12-19 21:30:00', 'present'),
(7, 5, '2026-12-21 19:00:00', '2026-12-21 21:25:00', 'present'),
(7, 7, NULL, NULL, 'absent'),
(8, 8, '2026-12-22 19:20:00', '2026-12-22 21:30:00', 'late'),
(9, 1, NULL, NULL, 'absent'),
(10, 10, '2026-12-18 19:01:00', '2026-12-18 21:30:00', 'present'),
(11, 11, '2026-12-17 19:00:00', '2026-12-17 21:30:00', 'present'),
(12, 12, '2026-12-22 19:05:00', '2026-12-22 21:30:00', 'present'),
(13, 13, '2026-12-16 19:18:00', '2026-12-16 21:30:00', 'late'),
(14, 14, '2026-12-22 19:00:00', '2026-12-22 21:30:00', 'present'),
(8, 2, '2026-12-22 19:00:00', '2026-12-22 21:30:00', 'present'),
(9, 5, NULL, NULL, 'absent');

INSERT INTO assignments (course_id, title, type, description, deadline) VALUES
(1, '[HANDS-ON] Setup Server Express', 'hands_on', 'Buat 3 endpoint REST API sederhana dengan Express', '2026-12-23 23:30:00'),
(2, '[HANDS-ON] Day 29 - Routing dan Controller Dasar', 'hands_on', 'Implementasikan route dan controller dasar di Laravel', '2026-12-25 23:30:00'),
(2, 'Pre Test Routing Laravel', 'pre_test', 'Evaluasi pemahaman awal tentang routing web', '2026-12-22 19:00:00'),
(3, '[ASSIGNMENT] Refactor Service Layer', 'assignment', 'Pisahkan business logic dari controller ke service', '2026-12-26 23:30:00'),
(4, '[ASSIGNMENT] Endpoint Login JWT', 'assignment', 'Tambahkan autentikasi Bearer Token pada API', '2026-12-27 23:30:00'),
(5, 'Pre Test SQL Dasar', 'pre_test', 'Kuis dasar SELECT, WHERE, dan ORDER BY', '2026-12-21 19:00:00'),
(6, '[ASSIGNMENT] Mini Project ERD & DDL', 'assignment', 'Buat ERD di Draw.io lalu konversikan ke MySQL DDL', '2026-12-22 23:30:00'),
(7, '[HANDS-ON] Laporan Aggregate & Join', 'hands_on', 'Buat 5 query laporan memakai GROUP BY dan LEFT JOIN', '2026-12-24 23:30:00'),
(8, '[ASSIGNMENT] Optimasi Query dengan EXPLAIN', 'assignment', 'Tambahkan index dan bandingkan output EXPLAIN', '2026-12-28 23:30:00'),
(9, '[HANDS-ON] Landing Page Responsif', 'hands_on', 'Buat halaman responsif mobile dan desktop', '2026-12-24 23:30:00'),
(10, '[ASSIGNMENT] Todo App React Hooks', 'assignment', 'Gunakan useState dan useEffect untuk kelola data', '2026-12-29 23:30:00'),
(11, '[HANDS-ON] Dockerfile & Compose', 'hands_on', 'Jalankan app dan MySQL memakai docker-compose', '2026-12-26 23:30:00'),
(12, '[ASSIGNMENT] Setup Pipeline CI/CD', 'assignment', 'Konfigurasi workflow otomatis deploy ke cloud', '2026-12-30 23:30:00'),
(13, '[HANDS-ON] Wireframe Dashboard', 'hands_on', 'Susun wireframe low-fidelity halaman dashboard', '2026-12-25 23:30:00'),
(14, '[ASSIGNMENT] Exploratory Data Analysis', 'assignment', 'Buat ringkasan statistik dan grafik distribusi data', '2026-12-31 23:30:00');