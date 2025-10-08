-- 7. Customers with Multiple Shipments: List the first_name and last_name of customers who 
--    have made more than 5 shipments.

SELECT c.first_name, c.last_name, COUNT(s.shipment_id) AS shipment_count
FROM customers c
JOIN shipments s ON c.customer_id = s.customer_id
GROUP BY c.customer_id
HAVING COUNT(s.shipment_id) > 5;
