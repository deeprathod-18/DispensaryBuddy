CREATE DATABASE dispensary_db;
USE dispensary_db;


CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10)
);

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100),
    shift VARCHAR(20)  
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_time TIME,
    no_show VARCHAR(10),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE medicines (
    medicine_id INT PRIMARY KEY,
    name VARCHAR(100),
    price FLOAT,
    stock INT
);

CREATE TABLE prescriptions (
    prescription_id INT PRIMARY KEY,
    appointment_id BIGINT,
    medicine_id INT,
    quantity INT,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id),
    FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id)
);

CREATE TABLE appointments_new (
    PatientId BIGINT,
    AppointmentID INT,
    Gender VARCHAR(10),
    ScheduledDay DATETIME,
    AppointmentDay DATETIME,
    Age INT,
    Neighbourhood VARCHAR(50),
    Scholarship INT,
    Hipertension INT,
    Diabetes INT,
    Alcoholism INT,
    Handcap INT,
    SMS_received INT,
    No_show VARCHAR(5)
);




ALTER TABLE appointments MODIFY appointment_id BIGINT;
ALTER TABLE appointments MODIFY no_show VARCHAR(5);

SHOW CREATE TABLE appointments;
ALTER TABLE appointments DROP FOREIGN KEY appointments_ibfk_1;
ALTER TABLE patients MODIFY patient_id BIGINT;
ALTER TABLE appointments MODIFY patient_id BIGINT;
ALTER TABLE appointments ADD CONSTRAINT fk_patient FOREIGN KEY (patient_id) REFERENCES patients(patient_id);

ALTER TABLE appointments_new CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

ALTER TABLE prescriptions MODIFY prescription_id INT AUTO_INCREMENT;