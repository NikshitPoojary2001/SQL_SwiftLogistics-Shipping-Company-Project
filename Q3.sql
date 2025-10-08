SELECT
  c.first_name,
  c.last_name,
  dest.country_name AS destination_country,
  COUNT(p.parcel_id) AS total_unshipped_parcels
FROM parcels p
JOIN shipments s ON p.shipment_id = s.shipment_id
JOIN customers c ON s.customer_id = c.customer_id
JOIN addresses dest ON s.destination_address_id = dest.address_id
WHERE s.shipment_status = 'Unshipped'
GROUP BY c.customer_id, dest.country_name;
