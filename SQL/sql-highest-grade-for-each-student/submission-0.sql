-- Write your query below
WITH max_score AS (
    SELECT student_id, max(score) AS score
    FROM exam_results
    GROUP BY student_id
)

SELECT m.student_id as student_id, min(e.exam_id) as exam_id, m.score as score
FROM max_score m LEFT JOIN exam_results e 
ON m.student_id = e.student_id AND m.score = e.score
GROUP BY m.student_id, m.score
ORDER BY m.student_id ASC;