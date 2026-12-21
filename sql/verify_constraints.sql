-- Run after data.sql. Statements marked FAIL must be rejected (use: mysql --force, or run one by one).
USE SmartHospitalDB;
START TRANSACTION;
INSERT INTO Patient (FirstName,LastName,DateOfBirth,Email) VALUES ('Ok','Row','2000-01-01','ok@x.com');   -- PASS
INSERT INTO Patient (FirstName,LastName,DateOfBirth,Email) VALUES ('Dup','Row','2000-01-01','ok@x.com');  -- FAIL unique
INSERT INTO Doctor (FirstName,LastName,ClinicID,ConsultationFee) VALUES ('A','B',1,100);                  -- PASS
INSERT INTO Doctor (FirstName,LastName,ClinicID,ConsultationFee) VALUES ('A','B',1,-1);                   -- FAIL check
INSERT INTO Doctor (FirstName,LastName,ClinicID) VALUES ('A','B',9999);                                   -- FAIL foreign key
INSERT INTO Appointment (PatientID,DoctorID,AppointmentDate) VALUES (1,1,'2030-01-01 10:00');             -- PASS default
INSERT INTO Appointment (PatientID,DoctorID,AppointmentDate) VALUES (2,1,'2030-01-01 10:00');             -- FAIL double booking
INSERT INTO Appointment (PatientID,DoctorID,AppointmentDate) VALUES (9999,1,'2030-01-02 10:00');          -- FAIL foreign key
INSERT INTO Prescription (AppointmentID,DurationDays) VALUES (1,5);                                       -- PASS
INSERT INTO Prescription (AppointmentID,DurationDays) VALUES (1,0);                                       -- FAIL check
INSERT INTO Billing (AppointmentID,Amount) VALUES (1,10);                                                 -- PASS
INSERT INTO Billing (AppointmentID,Amount) VALUES (1,-10);                                                -- FAIL check
SELECT Status FROM Appointment WHERE AppointmentDate='2030-01-01 10:00';
INSERT INTO Appointment (PatientID,DoctorID,AppointmentDate) VALUES (1,9999,'2030-01-03 10:00');
INSERT INTO Prescription (AppointmentID,DurationDays) VALUES (9999,5);
INSERT INTO Billing (AppointmentID,Amount) VALUES (9999,10);
ROLLBACK;
