USE db_lms;

EXPLAIN SELECT course_id, course_name, price, quota
FROM courses
WHERE price BETWEEN 50000 AND 200000;

EXPLAIN SELECT course_id, course_name, price
FROM courses
WHERE quota = 0 OR price > 500000;

EXPLAIN SELECT assignment_id, title, type, deadline
FROM assignments
WHERE deadline >= '2026-12-25 00:00:00'
ORDER BY deadline ASC;

CREATE INDEX idx_courses_price ON courses (price);
CREATE INDEX idx_courses_quota_price ON courses (quota, price);
CREATE INDEX idx_assignments_deadline ON assignments (deadline);

ANALYZE TABLE courses;
ANALYZE TABLE assignments;

EXPLAIN SELECT course_id, course_name, price, quota
FROM courses
WHERE price BETWEEN 50000 AND 200000;

EXPLAIN SELECT course_id, course_name, price
FROM courses
WHERE quota = 0 OR price > 500000;

EXPLAIN SELECT assignment_id, title, type, deadline
FROM assignments
WHERE deadline >= '2026-12-25 00:00:00'
ORDER BY deadline ASC;

SHOW INDEX FROM courses;
SHOW INDEX FROM assignments;