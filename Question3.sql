-- 3. Shipments from 'USA': List the shipment_id and total_cost for all shipments originating 
--    from a warehouse in the 'USA'.

SELECT s.shipment_id, s.total_cost
FROM shipments s
JOIN warehouses w ON s.origin_warehouse_id = w.warehouse_id
JOIN addresses a ON w.address_id = a.address_id
WHERE a.country_name = 'United States';


