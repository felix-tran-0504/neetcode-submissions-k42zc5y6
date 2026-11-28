-- Write your query below
WITH ab_customers AS(
    SELECT customers.customer_id, customer_name
    FROM customers JOIN orders ON customers.customer_id = orders.customer_id
    WHERE product_name = 'A' 
    INTERSECT
    SELECT customers.customer_id, customer_name
    FROM customers JOIN orders ON customers.customer_id = orders.customer_id
    WHERE product_name = 'B' 
),

c_customers AS(
    SELECT customer_id, customer_name FROM customers
    EXCEPT 
    SELECT DISTINCT customers.customer_id, customer_name
    FROM customers JOIN orders ON customers.customer_id = orders.customer_id
    WHERE product_name = 'C'
)

SELECT a.customer_id, a.customer_name
FROM ab_customers a INNER JOIN c_customers c
ON a.customer_id = c.customer_id
ORDER BY customer_name;