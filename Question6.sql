-- 6. Top 3 Busiest Warehouses: Identify the top 3 warehouses (by warehouse_name) that have 
--    handled the most outbound shipments.

SELECT w.warehouse_name, COUNT(s.shipment_id) AS outbound_shipments
FROM shipments s
JOIN warehouses w ON s.origin_warehouse_id = w.warehouse_id
GROUP BY w.warehouse_name
ORDER BY outbound_shipments DESC
LIMIT 3;
