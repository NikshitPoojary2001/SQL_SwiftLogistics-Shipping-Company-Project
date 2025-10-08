-- 2. Parcels per Shipment: For the shipment with shipment_id '1', how many individual
--    parcels does it contain?

SELECT COUNT(*) AS parcel_count
FROM parcels
WHERE shipment_id = 1;
