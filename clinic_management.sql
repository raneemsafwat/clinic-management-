-- ==========================================
-- 1. DDL: CREATE TABLES
-- ==========================================

CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL
);

CREATE TABLE Patient_Phone (
    patient_id INT,
    phone_number VARCHAR(20),
    PRIMARY KEY (patient_id, phone_number),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id) ON DELETE CASCADE
);

CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL
);

CREATE TABLE Doctor_Phone (
    doctor_id INT,
    phone_number VARCHAR(20),
    PRIMARY KEY (doctor_id, phone_number),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id) ON DELETE CASCADE
);

CREATE TABLE Nurse (
    nurse_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE Nurse_Phone (
    nurse_id INT,
    phone_number VARCHAR(20),
    PRIMARY KEY (nurse_id, phone_number),
    FOREIGN KEY (nurse_id) REFERENCES Nurse(nurse_id) ON DELETE CASCADE
);

CREATE TABLE Appointment (
    appointment_id INT PRIMARY KEY,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);

CREATE TABLE Assist (
    doctor_id INT,
    nurse_id INT,
    PRIMARY KEY (doctor_id, nurse_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id),
    FOREIGN KEY (nurse_id) REFERENCES Nurse(nurse_id)
);

CREATE TABLE Prescription (
    prescription_id INT PRIMARY KEY,
    prescription_date DATE NOT NULL,
    notes TEXT,
    doctor_id INT NOT NULL,
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);

-- ==========================================
-- 2. DML: SAMPLE INSERT DATA
-- ==========================================

INSERT INTO Patient (patient_id, name, date_of_birth) VALUES
(1, 'Ahmed Mohamed', '1995-04-12'),
(2, 'Sara Mahmoud', '1988-09-25'),
(3, 'Omar Khaled', '2001-01-15');

INSERT INTO Patient_Phone (patient_id, phone_number) VALUES
(1, '01011112222'),
(1, '01122223333'),
(2, '01233334444'),
(3, '01544445555');

INSERT INTO Doctor (doctor_id, name, specialization) VALUES
(101, 'Dr. Mona Tarek', 'Cardiology'),
(102, 'Dr. Youssef Adel', 'Dermatology'),
(104, 'Dr. Ali Hassan', 'Neurology');

INSERT INTO Doctor_Phone (doctor_id, phone_number) VALUES
(101, '01099998888'),
(102, '01188887777'),
(104, '01277776666');

INSERT INTO Nurse (nurse_id, name) VALUES
(201, 'Nourhan Samir'),
(202, 'Heba Mostafa');

INSERT INTO Nurse_Phone (nurse_id, phone_number) VALUES
(201, '01055556666'),
(202, '01166667777');

INSERT INTO Appointment (appointment_id, appointment_date, appointment_time, patient_id, doctor_id) VALUES
(301, '2026-12-15', '10:00:00', 1, 101),
(302, '2026-12-15', '11:30:00', 2, 102),
(303, '2026-12-16', '01:00:00', 3, 104);

INSERT INTO Assist (doctor_id, nurse_id) VALUES
(101, 201),
(102, 202),
(104, 201);

INSERT INTO Prescription (prescription_id, prescription_date, notes, doctor_id) VALUES
(401, '2026-12-15', 'Take blood pressure medication daily', 101),
(402, '2026-12-15', 'Apply cream twice a day', 102),
(403, '2026-12-16', 'Rest and follow up in 2 weeks', 104);

-- ==========================================
-- 3. QUERIES (SELECT, UPDATE, DELETE, JOINS)
-- ==========================================

-- Display all doctors
SELECT * FROM Doctor;

-- Search for a doctor by ID
SELECT * FROM Doctor WHERE doctor_id = 101;

-- Update doctor specialization
UPDATE Doctor
SET specialization = 'Neurology'
WHERE doctor_id = 101;

-- Delete a record
DELETE FROM Doctor
WHERE doctor_id = 104;

-- JOIN 1: Show each patient's name with their appointment date and time
SELECT
    Patient.name AS patient_name,
    Appointment.appointment_date,
    Appointment.appointment_time
FROM Patient
JOIN Appointment
ON Patient.patient_id = Appointment.patient_id;

-- JOIN 2: Doctors and their appointments
SELECT Doctor.name, Appointment.appointment_date, Appointment.appointment_time
FROM Doctor
JOIN Appointment
ON Doctor.doctor_id = Appointment.doctor_id;

-- JOIN 3: Doctors and their nurses
SELECT Doctor.name AS doctor_name, Nurse.name AS nurse_name
FROM Assist
JOIN Doctor ON Assist.doctor_id = Doctor.doctor_id
JOIN Nurse ON Assist.nurse_id = Nurse.nurse_id;

-- JOIN 4: Doctors and their prescriptions
SELECT Doctor.name, Prescription.notes, Prescription.prescription_date
FROM Doctor
JOIN Prescription
ON Doctor.doctor_id = Prescription.doctor_id;

-- JOIN 5: Three-table query (Patient + Appointment + Doctor)
SELECT
    Patient.name AS patient_name,
    Doctor.name AS doctor_name,
    Appointment.appointment_date,
    Appointment.appointment_time
FROM Appointment
JOIN Patient ON Appointment.patient_id = Patient.patient_id
JOIN Doctor ON Appointment.doctor_id = Doctor.doctor_id;
