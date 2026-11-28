-- Write your query below
SELECT 
    e.left_operand AS left_operand,
    e.operator AS operator,
    e.right_operand AS right_operand,
    CASE
        WHEN e.operator = '<' AND v1.value < v2.value THEN 'true'
        WHEN e.operator = '>' AND v1.value > v2.value THEN 'true'
        WHEN e.operator = '=' AND v1.value = v2.value THEN 'true'
        ELSE 'false'
    END AS value
FROM expressions e
INNER JOIN variables v1 on v1.name = e.left_operand
INNER JOIN variables v2 on v2.name = e.right_operand;