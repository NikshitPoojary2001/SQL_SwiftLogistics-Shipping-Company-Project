-- Q4:
-- For the below query, find and explain the logical or syntax error, then provide the corrected query. The tables and columns are the same as in Q2.For the below query, find and explain thelogical or syntax error, then provide the corrected query. The tables and columns are the same as in Q2.

SELECT
  c.first_name,
  c.last_name,
  dest.country_name,
  COUNT(p.parcel_id) AS total_unshipped_parcels
FROM parcels p
JOIN shipments s ON p.shipment_id = s.shipment_id
JOIN customers c ON s.customer_id = c.customer_id
JOIN addresses dest ON s.destination_address_id = dest.address_id
WHERE s.shipment_status = 'Unshipped'
GROUP BY c.customer_id, dest.country_name;
