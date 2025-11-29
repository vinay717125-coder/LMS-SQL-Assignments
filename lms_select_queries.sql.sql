USE LMS;
-- Q1: List All Courses with Their Category Names 
select c.course_id, c.course_name, Cat.category_name FROM courses AS c JOIN categories AS cat ON c.category_id = cat.category_id;

-- Q2: Count number of courses in each category
SELECT c.category_name, COUNT(cr.course_id) AS course_count FROM categories AS c LEFT JOIN courses AS cr ON cr.category_id = c.category_id GROUP BY c.category_id, c.category_name;

-- Q3: List all students’ full names and email addresses
SELECT CONCAT(first_name, ' ', last_name) AS full_name, email FROM `user` WHERE role = 'student';

-- Q4: All modules for a specific course (e.g., course_id = 1)
SELECT module_id, module_name, module_order FROM modules WHERE course_id = 1 ORDER BY module_order;

-- Q5: List all content items for a specific module (e.g., module_id = 2)
SELECT content_id, title, content_type, url FROM content WHERE module_id = 2;

-- Q6: Average score for a specific assessment (e.g., assessment_id = 1)
SELECT assessment_id, AVG(score) AS average_score FROM assessment_submission WHERE assessment_id = 1;

-- Q7: List all enrollments with student name, course name, and enrollment date
SELECT CONCAT(u.first_name, ' ', u.last_name) AS student_name, c.course_name, e.enrolled_at FROM enrollments AS e JOIN `user` AS u   ON e.user_id = u.user_id JOIN courses AS c  ON e.course_id = c.course_id;

-- Q8: List all instructors’ full names and email addresses
SELECT CONCAT(first_name, ' ', last_name) AS full_name, email FROM `user` WHERE role = 'instructor';

-- Q9: Count number of submissions per assessment
SELECT assessment_id, COUNT(submission_id) AS submission_count FROM assessment_submission GROUP BY assessment_id;

-- Q10: Top scoring submission for each assessment
SELECT s.assessment_id, s.submission_id, s.user_id, s.score, s.submitted_at FROM assessment_submission AS s JOIN (SELECT assessment_id, MAX(score) AS max_score FROM assessment_submission GROUP BY assessment_id) AS mx ON s.assessment_id = mx.assessment_id AND s.score = mx.max_score;

-- Q11: Courses created after 2023-04-01
SELECT course_id, course_name, created_at FROM courses WHERE created_at > '2023-04-01';

-- Q12: Students who have not submitted any assessments
SELECT u.user_id, CONCAT(u.first_name, ' ', u.last_name) AS student_name, u.email FROM `user` AS u LEFT JOIN assessment_submission AS s ON u.user_id = s.user_id WHERE u.role = 'student' AND s.submission_id IS NULL;

-- Q13: Content for courses in the 'Programming' category
SELECT cat.category_name, c.course_name, m.module_name, cnt.content_id, cnt.title, cnt.content_type, cnt.url FROM categories AS cat JOIN courses   AS c   ON c.category_id = cat.category_id JOIN modules   AS m   ON m.course_id   = c.course_id JOIN content   AS cnt ON cnt.module_id = m.module_id WHERE cat.category_name = 'Programming';

-- Q14: Modules that have no associated content
SELECT m.module_id, m.module_name, m.course_id FROM modules AS m LEFT JOIN content AS c ON c.module_id = m.module_id WHERE c.content_id IS NULL;

-- Q15: Courses with total number of enrollments
SELECT c.course_id, c.course_name, COUNT(e.enrollment_id) AS enrollment_count FROM courses AS c LEFT JOIN enrollments AS e ON e.course_id = c.course_id GROUP BY c.course_id, c.course_name;

-- Q16: Average submission score for each course
SELECT c.course_id, c.course_name, AVG(s.score) AS avg_score FROM courses AS c JOIN modules AS m ON m.course_id = c.course_id JOIN assessments AS a ON a.module_id = m.module_id JOIN assessment_submission AS s ON s.assessment_id = a.assessment_id GROUP BY c.course_id, c.course_name;

-- Q17: Users with their number of enrollments
SELECT u.user_id, CONCAT(u.first_name, ' ', u.last_name) AS full_name, COUNT(e.enrollment_id) AS enrollment_count FROM `user` AS u LEFT JOIN enrollments AS e ON e.user_id = u.user_id GROUP BY u.user_id, full_name;

-- Q18: Assessment with the highest average submission score
SELECT a.assessment_id, a.assessment_name, avg_scores.avg_score FROM (SELECT assessment_id, AVG(score) AS avg_score FROM assessment_submission GROUP BY assessment_id) AS avg_scores JOIN assessments AS a ON a.assessment_id = avg_scores.assessment_id ORDER BY avg_scores.avg_score DESC LIMIT 1;

-- Q19: Courses with their modules and content
SELECT c.course_id, c.course_name, m.module_id, m.module_name, m.module_order, cnt.content_id, cnt.title       AS content_title, cnt.content_type FROM courses AS c JOIN modules AS m ON m.course_id = c.course_id LEFT JOIN content AS cnt ON cnt.module_id = m.module_id ORDER BY c.course_id, m.module_order, cnt.content_id;

-- Q20: Total number of assessments per course
SELECT c.course_id, c.course_name, COUNT(a.assessment_id) AS assessment_count FROM courses AS c JOIN modules AS m ON m.course_id = c.course_id JOIN assessments AS a ON a.module_id = m.module_id GROUP BY c.course_id, c.course_name;

-- Q21: All enrollments from May 2023
SELECT enrollment_id, course_id, user_id, enrolled_at FROM enrollments WHERE enrolled_at >= '2023-05-01' AND enrolled_at <  '2023-06-01';

-- Q22: Submission details with course, student, and assessment info
SELECT s.submission_id, s.submitted_at, s.score, s.submission_data, a.assessment_name, c.course_name, CONCAT(u.first_name, ' ', u.last_name) AS student_name FROM assessment_submission AS s JOIN assessments AS a ON a.assessment_id = s.assessment_id JOIN modules AS m ON m.module_id = a.module_id JOIN courses AS c ON c.course_id = m.course_id JOIN `user` AS u ON u.user_id = s.user_id;

-- Q23: List all users with their roles
SELECT CONCAT(first_name, ' ', last_name) AS full_name, role FROM `user`;

-- Q24: Passing percentage (score >= 60) for each assessment
SELECT assessment_id, ROUND(100.0 * SUM(CASE WHEN score >= 60 THEN 1 ELSE 0 END)/COUNT(*),2) AS pass_percentage FROM assessment_submission GROUP BY assessment_id;

-- Q25: Courses that have no enrollments
SELECT c.course_id, c.course_name FROM courses AS c LEFT JOIN enrollments AS e ON e.course_id = c.course_id WHERE e.enrollment_id IS NULL;