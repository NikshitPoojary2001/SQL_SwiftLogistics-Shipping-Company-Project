-- 8. Monthly Revenue by Shipping Method: Calculate the total revenue (total_cost) for each 
--    month and each shipping_method ('Standard','Express','Overnight'). Display the results
--    in a pivot table format where columns are months and rows are shipping methods.

SELECT
  shipping_method,
  SUM(CASE WHEN MONTH(shipment_date) = 1 THEN total_cost ELSE 0 END) AS Jan,
  SUM(CASE WHEN MONTH(shipment_date) = 2 THEN total_cost ELSE 0 END) AS Feb,
  SUM(CASE WHEN MONTH(shipment_date) = 3 THEN total_cost ELSE 0 END) AS Mar,
  SUM(CASE WHEN MONTH(shipment_date) = 4 THEN total_cost ELSE 0 END) AS Apr,
  SUM(CASE WHEN MONTH(shipment_date) = 5 THEN total_cost ELSE 0 END) AS May,
  SUM(CASE WHEN MONTH(shipment_date) = 6 THEN total_cost ELSE 0 END) AS Jun,
  SUM(CASE WHEN MONTH(shipment_date) = 7 THEN total_cost ELSE 0 END) AS Jul,
  SUM(CASE WHEN MONTH(shipment_date) = 8 THEN total_cost ELSE 0 END) AS Aug,
  SUM(CASE WHEN MONTH(shipment_date) = 9 THEN total_cost ELSE 0 END) AS Sep,
  SUM(CASE WHEN MONTH(shipment_date) = 10 THEN total_cost ELSE 0 END) AS Oct,
  SUM(CASE WHEN MONTH(shipment_date) = 11 THEN total_cost ELSE 0 END) AS Nov,
  SUM(CASE WHEN MONTH(shipment_date) = 12 THEN total_cost ELSE 0 END) AS Dec_
FROM shipments
GROUP BY shipping_method;

