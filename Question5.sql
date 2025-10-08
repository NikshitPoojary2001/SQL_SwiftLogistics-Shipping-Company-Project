-- 5. Average Cost per KG: Find the average cost per kilogram (total_cost / weight_kg) for all
--    shipments that have been delivered.

SELECT
  ROUND(SUM(s.total_cost) / SUM(p.weight_kg), 2) AS avg_cost_per_kg
FROM shipments s
JOIN parcels p ON s.shipment_id = p.shipment_id
WHERE s.shipment_status = 'Delivered';
