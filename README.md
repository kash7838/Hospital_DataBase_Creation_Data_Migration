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
1. Lack of Unique Identifiers:
   - Create Primary Keys.
2. Disconnected Relationships:
   - Connect relevant tables to each other with Foreign and Primary Keys.
3. Invalid or Ambiguous Data Entries:
   - Add Data types by default constraints such as DateOfBirth -> date, appointmenttime -> datetime, etc.
   - Add Checks so selection shouldbe made out of limited options available.
4. Unregulated Scheduling:
   - Create trigger to notify back data or doctor gets another appointment on the same time.
5. Open Access to sensitive patient information:
   - Create Store Procedure where only senior doctor has access to all patients but other doctors have access to only their own patients.
7. Disconnected Reporting:
   - Create Store Procedure to generate monthly revenue reports for each department.
   
### Schema Design: We will create tables from the main dataset.
- -------------------------------------------------------------
1. Department ->       [departmentID, name]
2. Doctors ->          [doctorID, name, specialization, role, departmentID]
3. Patient ->          [patientID, name, DateOfBirth, Gender, PhoneNo]
4. Appointments ->     [appointmentID, patientID, doctorID, appointmenttime, status]
5. Prescription ->     [prescriptionID, appointmentID, medication, dosage]
6. Bill ->             [billID, appointmentID, amount, paid, billDate]
7. LabReports ->       [reportID, appointmentID, reportData, createDate]
