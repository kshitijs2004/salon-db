-- Read-only sanity checks for the salon database.
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'services', COUNT(*) FROM services
UNION ALL
SELECT 'appointments', COUNT(*) FROM appointments
ORDER BY table_name;

-- These queries should return zero rows when all appointment references resolve.
SELECT a.appointment_id, a.customer_id, a.service_id
FROM appointments AS a
LEFT JOIN customers AS c ON c.customer_id = a.customer_id
LEFT JOIN services AS s ON s.service_id = a.service_id
WHERE c.customer_id IS NULL OR s.service_id IS NULL;

SELECT service_id, name
FROM services
ORDER BY service_id;
