--  enabling file loading
SET GLOBAL local_infile = 1;


-- loading CSV
LOAD DATA LOCAL INFILE 'C:/Users/bhave/OneDrive/Desktop/DispensaryBuddy/cleaned_appointments.csv'
INTO TABLE appointments_new
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@PatientId, @AppointmentID, @Gender, @ScheduledDay, @AppointmentDay,
 @Age, @Neighbourhood, @Scholarship, @Hipertension, @Diabetes,
 @Alcoholism, @Handcap, @SMS_received, @No_show)
SET
PatientId = @PatientId,
AppointmentID = @AppointmentID,
Gender = @Gender,

ScheduledDay = STR_TO_DATE(
    REPLACE(REPLACE(@ScheduledDay,'T',' '),'Z',''),
    '%Y-%m-%d %H:%i:%s'
),

AppointmentDay = STR_TO_DATE(
    REPLACE(REPLACE(@AppointmentDay,'T',' '),'Z',''),
    '%Y-%m-%d %H:%i:%s'
),

Age = @Age,
Neighbourhood = @Neighbourhood,
Scholarship = @Scholarship,
Hipertension = @Hipertension,
Diabetes = @Diabetes,
Alcoholism = @Alcoholism,
Handcap = @Handcap,
SMS_received = @SMS_received,
No_show = @No_show;







-- populating tables
INSERT INTO appointments (appointment_id, patient_id, doctor_id, appointment_date, appointment_time)
SELECT
    AppointmentID,
    PatientId,
    1,  -- placeholder doctor_id (you can improve later)
    DATE(AppointmentDay),
    TIME(AppointmentDay)
FROM appointments_new;




INSERT INTO doctors VALUES (1, 'Dr. Ramesh Rathod', 'MBBS', 'Morning'), (2, 'Dr. Priyanka Rathod', 'Ayurveda', 'Evening');
SELECT * FROM doctors;




INSERT INTO patients (patient_id)
SELECT DISTINCT PatientId
FROM appointments_new
WHERE PatientId IS NOT NULL;

UPDATE patients
SET 
    name = CONCAT(
        ELT(FLOOR(1 + (RAND()*5)), 'Arnav', 'Roshan', 'Pooja', 'Noori', 'Vedant'),
        '_',
        patient_id
    ),
    age = FLOOR(18 + (RAND() * 60)),
    gender = CASE 
        WHEN RAND() < 0.5 THEN 'Male'
        ELSE 'Female'
    END
WHERE patient_id IS NOT NULL;




INSERT INTO medicines (medicine_id, name, price, stock) VALUES
(1, 'Paracetamol', 20.5, 500),
(2, 'Ibuprofen', 35.0, 300),
(3, 'Amoxicillin', 80.0, 200),
(4, 'Cough Syrup', 60.0, 150),
(5, 'Vitamin D', 120.0, 250),
(6, 'Insulin', 500.0, 100),
(7, 'Aspirin', 25.0, 400),
(8, 'Metformin', 90.0, 180),
(9, 'Antacid', 45.0, 220),
(10, 'Azithromycin', 150.0, 130);

UPDATE medicines SET stock = 30 WHERE medicine_id = 9;
UPDATE medicines SET stock = 45 WHERE medicine_id = 6;




INSERT INTO prescriptions (appointment_id, medicine_id, quantity)
SELECT 
    a.appointment_id,
    (
        SELECT medicine_id 
        FROM medicines 
        ORDER BY RAND() 
        LIMIT 1
    ) AS medicine_id,
    FLOOR(1 + (RAND() * 3)) AS quantity
FROM appointments a
WHERE RAND() < 0.7;

INSERT INTO prescriptions (appointment_id, medicine_id, quantity)
SELECT 
    a.appointment_id,
    (
        SELECT medicine_id 
        FROM medicines 
        ORDER BY RAND() 
        LIMIT 1
    ),
    FLOOR(1 + (RAND() * 2))
FROM appointments a
WHERE RAND() < 0.4;

INSERT INTO prescriptions (appointment_id, medicine_id, quantity)
SELECT 
    a.appointment_id,
    (
        SELECT medicine_id 
        FROM medicines 
        ORDER BY RAND() 
        LIMIT 1
    ),
    FLOOR(1 + (RAND() * 2))
FROM appointments a
WHERE RAND() < 0.2;





-- populating appointments from appointments_new
INSERT INTO appointments 
(appointment_id, patient_id, doctor_id, appointment_date, appointment_time, no_show)

SELECT DISTINCT
    AppointmentID,
    PatientId,

    CASE 
        WHEN HOUR(ScheduledDay) BETWEEN 11 AND 14 THEN 1
        WHEN HOUR(ScheduledDay) BETWEEN 19 AND 21 THEN 2
    END AS doctor_id,

    DATE(AppointmentDay),
    TIME(ScheduledDay),

    No_show

FROM appointments_new
WHERE AppointmentID IS NOT NULL
AND PatientId IS NOT NULL
AND (
    HOUR(ScheduledDay) BETWEEN 11 AND 14
    OR HOUR(ScheduledDay) BETWEEN 19 AND 21
);


