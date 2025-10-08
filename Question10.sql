-- 10. Warehouse Manager with Highest Salary: For each warehouse_name, find the name of the 
--     'Manager' (from the employees table) with the highest salary. Your query should handle
--     cases where there might be multiple employees with the 'Manager' job title at a single
--     warehouse.

SELECT
  w.warehouse_name,
  e.first_name,
  e.last_name,
  e.salary
FROM employees e
JOIN warehouses w ON e.warehouse_id = w.warehouse_id
WHERE e.job_title LIKE '%Manager'
  AND e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.job_title LIKE '%Manager'
      AND e2.warehouse_id = e.warehouse_id
  );
