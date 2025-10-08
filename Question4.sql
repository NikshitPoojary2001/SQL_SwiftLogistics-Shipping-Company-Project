-- 4. On-Time Delivery Rate: Calculate the percentage of shipments that were delivered on or
--   before their estimated_delivery_date. The shipment_status for these should be 'Delivered'.

SELECT
  ROUND(
    100.0 * SUM(CASE WHEN actual_delivery_date <= estimated_delivery_date THEN 1 ELSE 0 END) / COUNT(*),
    2
  ) AS on_time_delivery_rate_percent
FROM shipments
WHERE shipment_status = 'Delivered'
  AND actual_delivery_date IS NOT NULL;
