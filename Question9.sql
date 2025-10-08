-- 9. Shipments with No Status Updates: Find the shipment_id and customer_id for shipments that
--    have a shipment_status of 'In Transit' but have had no status updates recorded in the
--    status_history table for more than 7 days.

SELECT s.shipment_id, s.customer_id
FROM shipments s
LEFT JOIN (
    SELECT shipment_id, MAX(status_change_date) AS last_status_date
    FROM status_history
    GROUP BY shipment_id
) sh ON s.shipment_id = sh.shipment_id
WHERE s.shipment_status = 'In Transit'
  AND (
    sh.last_status_date IS NULL
    OR DATEDIFF(NOW(), sh.last_status_date) > 7
  );
