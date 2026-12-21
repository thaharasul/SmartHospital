DROP DATABASE IF EXISTS SmartHospitalDB;
CREATE DATABASE SmartHospitalDB;
USE SmartHospitalDB;

CREATE TABLE Clinic (
  ClinicID INT AUTO_INCREMENT PRIMARY KEY,
  ClinicName VARCHAR(100), City VARCHAR(50), ContactNumber VARCHAR(20));

CREATE TABLE Patient (
  PatientID INT AUTO_INCREMENT PRIMARY KEY,
  FirstName VARCHAR(50) NOT NULL, LastName VARCHAR(50) NOT NULL, DateOfBirth DATE NOT NULL,
  Gender VARCHAR(10), Phone VARCHAR(20), Email VARCHAR(100) UNIQUE, BloodGroup VARCHAR(5),
  RegisteredDate DATE);

CREATE TABLE Doctor (
  DoctorID INT AUTO_INCREMENT PRIMARY KEY,
  FirstName VARCHAR(50) NOT NULL, LastName VARCHAR(50) NOT NULL, Specialization VARCHAR(80),
  ClinicID INT, ConsultationFee DECIMAL(10,2) CHECK (ConsultationFee >= 0), YearsOfExperience INT,
  FOREIGN KEY (ClinicID) REFERENCES Clinic(ClinicID));

CREATE TABLE Appointment (
  AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
  PatientID INT, DoctorID INT, AppointmentDate DATETIME NOT NULL,
  Status VARCHAR(20) DEFAULT 'Scheduled', Reason VARCHAR(200),
  -- NULL for cancelled rows, so a cancelled slot can be booked again
  ActiveSlot DATETIME GENERATED ALWAYS AS (IF(Status = 'Cancelled', NULL, AppointmentDate)) STORED,
  UNIQUE KEY uq_doctor_slot (DoctorID, ActiveSlot),
  FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
  FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID));

CREATE TABLE Prescription (
  PrescriptionID INT AUTO_INCREMENT PRIMARY KEY,
  AppointmentID INT, MedicineName VARCHAR(100), Dosage VARCHAR(50),
  DurationDays INT CHECK (DurationDays > 0),
  FOREIGN KEY (AppointmentID) REFERENCES Appointment(AppointmentID));

CREATE TABLE Billing (
  BillID INT AUTO_INCREMENT PRIMARY KEY,
  AppointmentID INT, Amount DECIMAL(10,2) CHECK (Amount >= 0), PaymentStatus VARCHAR(20), BillDate DATE,
  FOREIGN KEY (AppointmentID) REFERENCES Appointment(AppointmentID));
