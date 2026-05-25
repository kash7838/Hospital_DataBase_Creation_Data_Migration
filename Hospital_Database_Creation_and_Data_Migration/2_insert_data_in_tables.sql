-- Import dataset
-- 1. Right click your database -> Table Data Import Wizard
-- 2. Browse your file(Select) -> Next ->  Rename(if you want)alter -> Next
-- 3. Make sure to change Field Type to 'text' for every column -> Next
-- 4. Click on Next and wait for import -> Finish (4000 records imported)

-- Check Table
select * from hospital_dataset;

-- Insertion of data in newly created tables
select concat('select ', group_concat(concat('`',column_name,'`')),' from hospital_dataset')
from information_schema.columns -- getting columns names from heere
where table_schema = 'om_hospital' -- Database
and table_name = 'hospital_dataset'  -- Imported Table
and column_name like 'labreports%'; -- change it, as per the table created
-- [departments, doctors, patients, appointments, prescriptions, bills]
-- We'll run the above query and copy paste the output below insert command as show below

-- 1. Schema Design -> departmentID, name
insert into departments(departmentID, name)
select `Departments.DepartmentID`,`Departments.Name` from hospital_dataset
where `Departments.DepartmentID`<> '';
 -- without where condition it will go through all dataset but ther's only 10 values to fill.

-- 2. Schema Design -> departmentID, doctorID, name, role, specialization
insert into doctors(departmentID, doctorID, name, role, specialization)
select `Doctors.DepartmentID`,`Doctors.DoctorID`,`Doctors.Name`,`Doctors.Role`,`Doctors.Specialization` from hospital_dataset
where `Doctors.DepartmentID` <> '';
 -- Make sure to arrage it in same sequence if first is `departmentID` then select statement first should be `Doctors.DepartmentID`
 
-- 3. Schema Design -> DateOfBirth, Gender, name, patientID, PhoneNo (patientID, name, DateOfBirth, Gender, PhoneNo)
insert into patients(patientID, name, DateOfBirth, Gender, PhoneNo)
select `Patients.PatientID`,`Patients.Name`,str_to_date(`Patients.DateOfBirth`,'%d-%m-%Y'),`Patients.Gender`,
`Patients.Phone` from hospital_dataset where `Patients.PatientID` <> '';

-- 4. Schema Design -> appointmentID, patientID, doctorID, appointmenttime, status
insert into appointments(appointmentID, patientID, doctorID, appointmenttime, status)
select `Appointments.AppointmentID`,`Appointments.PatientID`,`Appointments.DoctorID`,
str_to_date(`Appointments.AppointmentTime`,'%d-%m-%Y %H:%i'),`Appointments.Status` from hospital_dataset;

-- 5. Schema Design -> prescriptionID, appointmentID, medication, dosage
insert into prescriptions(prescriptionID, appointmentID, medication, dosage)
select `Prescriptions.PrescriptionID`,`Prescriptions.AppointmentID`,`Prescriptions.Medication`,`Prescriptions.Dosage`
from hospital_dataset where `Prescriptions.PrescriptionID` <> '';

-- 6. Schema Design -> billID, appointmentID, amount, paid, billDate
insert into bills(billID, appointmentID, amount, paid, billDate)
select `Bills.BillID`,`Bills.AppointmentID`,`Bills.Amount`,`Bills.Paid`,`Bills.BillDate` from hospital_dataset
where `Bills.BillID` <> '';

-- 7. Schema Design -> reportID, appointmentID, reportData, createDate
insert into labreports(reportID, appointmentID, reportData, createDate)
select `LabReports.ReportID`,`LabReports.AppointmentID`,`LabReports.ReportData`,`LabReports.CreatedAt` from hospital_dataset
where `LabReports.ReportID` <> '';


-- CHECK TABLES
select * from departments;
select * from doctors;
select * from patients;
select * from appointments;
select * from prescriptions;
select * from bills;
select * from labreports;


























