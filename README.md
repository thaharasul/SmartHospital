[README.md](https://github.com/user-attachments/files/36638730/README.md)
# SmartHospital: Hospital Management System

Console application for Meridian Health Group (Python and MySQL).

## Setup
1. Install Python 3.13 and MySQL 8.
2. `pip install -r requirements.txt`
3. In MySQL Workbench open and run `sql/schema.sql`, then `sql/data.sql`.
   `schema.sql` drops and recreates `SmartHospitalDB`.
4. Put your MySQL password in `config.ini` (copy `config.example.ini` if it is missing).

## Run (from the project folder)
| Task | Command |
|---|---|
| Application | `python -m main.main_module` |
| Domain model demo (no database) | `python -m main.domain_demo` |
| Unit tests (no database) | `python -m pytest -v` |
| Constraint checks | run `sql/verify_constraints.sql` one statement at a time |

## Structure
| Folder | Contents |
|---|---|
| `entity` | Domain classes and business rules |
| `dao` | 6 interfaces, services, `DatabaseContext`, `ReportGenerator` |
| `exception` | 7 custom exceptions and their base class |
| `util` | `PropertyUtil`, `DBConnection` |
| `main` | Menu, concurrency scenarios, demo |
| `tests` | 20 test cases (TC01 to TC10 and extras) |
| `sql`, `docs` | Scripts and ER diagram |

## Design notes
- Double booking is blocked by a unique key in the database and by overlap checks in the service (30-minute slots, with row locks).
- Services contain no SQL; they use the `IRepository` interface. All queries are parameterised.
- `AppointmentService.book_appointment` raises `DoctorUnavailableError` with the next free slot.
- A full clinic raises `ClinicCapacityError`; menu 7, option 8 moves the booking to the next free day. Capacity is set in `config.ini`.

## Assumptions
- The schema has no stock data, so the "low-stock prescriptions" dashboard widget shows the most prescribed medicines.
- `MedicalRecord` has no table in the case study, so it is kept in memory.
- SMS sending is simulated. The interaction check uses a small demo list and is not medical advice.
- Patients with no visit at all are included in the "no recent visit" report.
- Monthly revenue means billed amount, paid and pending.

## Sample output
```
=== SmartHospital ===
1 Patient  2 Doctor  3 Clinic  4 Appointment  5 Prescription  6 Billing
7 Domain operations  8 Reports  9 Concurrency demo  0 Exit

Sequential reminders (9)   2.70s
Concurrent reminders       0.30s
Cancelled rate %: 9.05
```
