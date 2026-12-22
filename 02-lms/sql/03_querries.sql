USE db_lms;

SELECT * FROM courses;

SELECT course_name, price FROM courses;

SELECT course_id, course_name, price
FROM courses
WHERE price BETWEEN 50000 AND 200000
ORDER BY price ASC;

SELECT course_id, course_name, quota, price
FROM courses
WHERE quota = 0 OR price > 500000
ORDER BY price DESC;

SELECT course_id, course_name, price
FROM courses
ORDER BY price DESC
LIMIT 5;

SELECT course_id, course_name, price
FROM courses
WHERE course_name LIKE '%SQL%';

SELECT COUNT(*) AS total_user
FROM users;

SELECT COUNT(*) AS total_course
FROM courses;

SELECT
    cc.category_name,
    COUNT(c.course_id) AS jumlah_course
FROM course_categories cc
LEFT JOIN courses c ON c.category_id = cc.category_id
GROUP BY cc.category_id, cc.category_name
ORDER BY jumlah_course DESC;

SELECT
    cc.category_name,
    ROUND(AVG(c.price), 2) AS rata_rata_harga
FROM course_categories cc
INNER JOIN courses c ON c.category_id = cc.category_id
GROUP BY cc.category_id, cc.category_name
ORDER BY rata_rata_harga DESC;

SELECT
    cc.category_name,
    COUNT(c.course_id) AS jumlah_course
FROM course_categories cc
INNER JOIN courses c ON c.category_id = cc.category_id
GROUP BY cc.category_id, cc.category_name
HAVING COUNT(c.course_id) > 3;

SELECT
    course_name,
    price,
    CASE
        WHEN price < 100000 THEN 'Murah'
        WHEN price BETWEEN 100000 AND 500000 THEN 'Menengah'
        ELSE 'Premium'
    END AS kategori_harga
FROM courses
ORDER BY price ASC;

SELECT
    c.course_id,
    c.course_name,
    cc.category_name,
    c.price
FROM courses c
INNER JOIN course_categories cc ON cc.category_id = c.category_id
ORDER BY cc.category_name ASC, c.course_name ASC;

SELECT
    cc.category_id,
    cc.category_name,
    c.course_name
FROM course_categories cc
LEFT JOIN courses c ON c.category_id = cc.category_id
ORDER BY cc.category_id ASC;

SELECT
    c.course_name,
    cc.category_name
FROM courses c
RIGHT JOIN course_categories cc ON cc.category_id = c.category_id
ORDER BY cc.category_id ASC;

SELECT
    u.user_id,
    u.name,
    u.role,
    c.course_name
FROM users u
LEFT JOIN courses c ON c.instructor_id = u.user_id
ORDER BY u.user_id ASC;

SELECT
    c.course_id,
    c.course_name,
    u.name AS instructor_name,
    c.price
FROM courses c
INNER JOIN users u ON u.user_id = c.instructor_id
ORDER BY u.name ASC, c.course_name ASC;

SELECT
    u.user_id,
    u.name AS instructor_name,
    COUNT(c.course_id) AS jumlah_course
FROM users u
LEFT JOIN courses c ON c.instructor_id = u.user_id
WHERE u.role = 'instructor'
GROUP BY u.user_id, u.name
ORDER BY jumlah_course DESC;

SELECT
    u.name AS student_name,
    c.course_name,
    e.status AS enrollment_status,
    e.enrolled_at
FROM enrollments e
INNER JOIN users u ON u.user_id = e.user_id
INNER JOIN courses c ON c.course_id = e.course_id
ORDER BY u.name ASC;

SELECT
    c.course_name,
    a.title AS assignment_title,
    a.type,
    a.deadline
FROM assignments a
INNER JOIN courses c ON c.course_id = a.course_id
ORDER BY a.deadline ASC;

SELECT
    u.name AS student_name,
    c.course_name,
    at.status AS attendance_status,
    at.check_in_at,
    at.check_out_at
FROM attendances at
INNER JOIN users u ON u.user_id = at.user_id
INNER JOIN courses c ON c.course_id = at.course_id
ORDER BY at.attendance_id ASC;