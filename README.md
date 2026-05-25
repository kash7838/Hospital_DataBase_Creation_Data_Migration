# 🏥 Hospital DataBase Creation Data Migration 

## Statement
The Hospital was keeping all its records using `Excel` File. Operations have scaled and this method has become inefficient, error-prone, difficult to manage.
Now we are moving RDBMS(Relational Database Management System) to improve `data integerity`, `scalability` and `performance`.

We are lookig to build a robust & well structured RDBMS that captures all core functionalities of our hospital. The data from our current Excel-based
system guides what tables to develop and this data should also be migrated into this new database ensuring data integrity and consistency.

Database should also support business rules that govern how appointments are managed, how doctors can access patient_data, and how department-wise revenuce
reports can be generated.

### Problems you need to solve with your DataBase Design.
- -------------------------------------------------------
1. Lack of Unique Identifiers.
2. Disconnected Relationships.
3. Invalid or Ambiguous Data Entries.
4. Unregulated Scheduling.
5. Open Access to sensitive patient information.
6. Disconnected Reporting.

### Schema Design: We will create tables from the main dataset.
- -------------------------------------------------------------
1. Department
2. Doctors
3. Patient
4. Appointments
5. Prescription
6. Bill
7. LabReports
