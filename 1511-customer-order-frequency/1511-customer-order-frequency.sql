 /* Write your T-SQL query statement below */

SELECT c.customer_id, c.name
FROM Customers AS c
LEFT OUTER JOIN Orders AS o ON c.customer_id = o.customer_id
LEFT OUTER JOIN Product AS p ON o.product_id = p.product_id
WHERE YEAR(o.order_date) = 2020
GROUP BY c.customer_id, c.name
HAVING SUM(CASE WHEN MONTH(order_date) = 06 THEN quantity*price END) >= 100
    AND SUM(CASE WHEN MONTH(order_date) = 07 THEN quantity*price END) >= 100