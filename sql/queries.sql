-- 1. Total patients handled by each doctor
SELECT d.name, COUNT(a.appointment_id) AS total_patients
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.name;

-- 2. Peak appointment hours
SELECT HOUR(appointment_time) AS hour, COUNT(*) AS appointments
FROM appointments
GROUP BY hour
ORDER BY appointments DESC;

-- 3. Most prescribed medicines
SELECT m.name, SUM(p.quantity) AS total_used
FROM prescriptions p
JOIN medicines m ON p.medicine_id = m.medicine_id
GROUP BY m.name
ORDER BY total_used DESC;

-- 4. Revenue generated
SELECT SUM(m.price * p.quantity) AS total_revenue
FROM prescriptions p
JOIN medicines m ON p.medicine_id = m.medicine_id;

-- 5. Revenue by different medicines
SELECT m.name, SUM(p.quantity * m.price) AS revenue
FROM prescriptions p
JOIN medicines m ON p.medicine_id = m.medicine_id
GROUP BY m.name;

-- 6. Low stock medicines
SELECT name, stock
FROM medicines
WHERE stock < 50;

-- 7. No-show rate
SELECT 
    no_show,
    COUNT(*) AS total,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM appointments), 2) AS percentage
FROM appointments
GROUP BY no_show;

-- 8. No-show by time
SELECT 
    HOUR(appointment_time) AS hour,
    no_show,
    COUNT(*) AS total
FROM appointments
GROUP BY hour, no_show;

-- 9. Age vs no-show
SELECT 
    p.age,
    a.no_show,
    COUNT(*) AS total
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
GROUP BY p.age, a.no_show;

-- 10. Medicines per appointment
SELECT 
    appointment_id,
    COUNT(*) AS medicines_count
FROM prescriptions
GROUP BY appointment_id
ORDER BY medicines_count DESC;



-- test queries

SELECT * FROM patients LIMIT 20; 
SELECT * FROM appointments LIMIT 20;
SELECT * FROM medicines;
SELECT * FROM prescriptions LIMIT 20;
DESCRIBE prescriptions;