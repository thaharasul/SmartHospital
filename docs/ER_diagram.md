# SmartHospitalDB ER diagram

```mermaid
erDiagram
    Clinic ||--o{ Doctor : has
    Patient ||--o{ Appointment : books
    Doctor ||--o{ Appointment : attends
    Appointment ||--o{ Prescription : has
    Appointment ||--o{ Billing : has
    Clinic { int ClinicID PK
        string ClinicName
        string City
        string ContactNumber }
    Patient { int PatientID PK
        string FirstName
        string LastName
        date DateOfBirth
        string Gender
        string Phone
        string Email UK
        string BloodGroup
        date RegisteredDate }
    Doctor { int DoctorID PK
        int ClinicID FK
        string FirstName
        string LastName
        string Specialization
        decimal ConsultationFee
        int YearsOfExperience }
    Appointment { int AppointmentID PK
        int PatientID FK
        int DoctorID FK
        datetime AppointmentDate
        string Status
        string Reason }
    Prescription { int PrescriptionID PK
        int AppointmentID FK
        string MedicineName
        string Dosage
        int DurationDays }
    Billing { int BillID PK
        int AppointmentID FK
        decimal Amount
        string PaymentStatus
        date BillDate }
```
