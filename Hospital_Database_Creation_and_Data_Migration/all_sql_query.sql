-- ALL IN ONE SQL QUERY FOR THIS PROJECT
-- Create Database for the Hospital
create database om_hospital;

-- Use Database
use om_hospital;

-- Create Table DEPARTMENT
-- Schema Design -> departmentID & name
create table departments
(
	departmentID int auto_increment primary key,
	name varchar(50) not null
);

-- Create Table DOCTORS
-- Schema Design -> doctorID, name, specialization, role, departmentID
create table doctors
(
	doctorID int auto_increment primary key,
	name varchar(50),
	specialization varchar(100),
	role varchar(50),
	departmentID int, foreign key(departmentID) references departments(departmentID)
);

-- Create Table PATIENT
-- Schema Design -> patientID, name, DateOfBirth, Gender, PhoneNo
create table patients
(
patientID int auto_increment primary key,
name varchar(50),
DateOfBirth date,
Gender varchar(1),
PhoneNo int,
check (gender in('m','f','o'))
);

-- Create Table APPOINTMENT
-- Schema Design -> appointmentID, patientID, doctorID, appointmenttime, status
create table appointments
(
appointmentID int auto_increment primary key,
patientID int, 
doctorID int,
appointmenttime datetime,
Status varchar(50),
foreign key (patientID) references	patients(patientID),
foreign key (doctorID) references doctors(doctorID),
check (status in('Scheduled', 'Completed', 'Cancelled'))
);

-- Create Table PRESCRIPTIONS
-- Schema Design -> prescriptionID, appointmentID, medication, dosage
create table prescriptions
(
prescriptionID int auto_increment primary key, 
appointmentID int,
medication varchar(200),
dosage varchar(200),
foreign key (appointmentID) references appointments(appointmentID)
);

-- Create Table BILLS
-- Schema Design -> billID, appointmentID, amount, paid, billDate
create table bills
(
billID int auto_increment primary key,
appointmentID int,
amount decimal(10,2),
paid tinyint(1),
billDate datetime default current_timestamp,
foreign key (appointmentID) references appointments(appointmentID)
);

-- Create Table LABREPORTS
-- Schema Design -> reportID, appointmentID, reportData, createDate
create table labreports
(
reportID int auto_increment primary key,
appointmentID int,
reportData text,
createDate datetime default current_timestamp,
foreign key (appointmentID) references appointments(appointmentID)
);

-- -----------------------------------------------------------------------------------------------------------------------------------------------------------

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

-- -----------------------------------------------------------------------------------------------------------------------------------------------------------

-- Trigger on Insert. Triggers are the commands which executes when condition is fulfill.
-- It will trigger when we give back data or doctor gets another appointment on same time.

delimiter $$
create trigger check_new_appointment
before insert on appointments
for each row
begin
	if new.appointmenttime < now() then 
		signal sqlstate '45000'
		set message_text = 'Error: Appointment date can not be yesterday or older date';
    end if;
    
    if exists
    (
		select * from appointments
        where doctorID = new.doctorID and
        appointmenttime = new.appointmenttime
        and status in ('Scheduled')
	)	then
	signal sqlstate '45000'
	set message_text = 'Error: Doctor already has an appointment at this time';
    end if;
end$$
delimiter ;

-- Drop trigger check_new_appointment (Use to see how to drop created trigger)

-- Check trigger created above -> check_new_appointment

-- This one will be added
insert into appointments(appointmentID, patientID, doctorID, appointmenttime, Status)
values(101010,1,2,'2026-06-26 21:13:45','Scheduled');

-- This one won't be added because of the same time appointment and you'll get an error which which we created in trigger
insert into appointments(appointmentID, patientID, doctorID, appointmenttime, Status)
values(101011,1,2,'2026-06-26 21:13:45','Scheduled');

-- This one won't be added because of older date/past date appointment and you'll get an error which which we created in trigger
insert into appointments(appointmentID, patientID, doctorID, appointmenttime, Status)
values(101011,1,2,'2026-03-26 21:13:45','Scheduled');

-- -----------------------------------------------------------------------------------------------------------------------------------------------------------

-- Import doctor_credentials table same as hospital_dataset
-- Make sure to keep all field type as 'text'

select * from doctor_credentials;

-- Create Store Procedure
delimiter $$
create procedure view_doctor_data(in input_username varchar(100), in input_password varchar(100))
begin
	declare doc_role varchar(100);
    declare doc_dept int;
	declare doc_id int;

	-- check credentials of the doctor
		select doctor_id into doc_id
		from doctor_credentials
		where user_name = input_username and password = input_password;
	
    -- get role and department and doctors table
		select role, departmentID
        into doc_role, doc_dept
        from doctors where doctorID = doc_id;
        
	-- show appointments patients data
		if doc_role = 'senior' then 
			select d.doctorID, p.patientID, p.name 'patient name', p.Gender, a.appointmenttime, pr.medication, l.reportData
			from patients p inner join appointments a 
			on a.patientID = p.patientID
            join doctors d on d.doctorID = a.doctorID
			left join prescriptions pr on a.appointmentID = pr.appointmentID
			left join labreports l on a.appointmentID = l.appointmentID
            where d.departmentID = doc_dept;
		else
			select a.doctorID, p.patientID, p.name 'patient name', p.Gender, a.appointmenttime, pr.medication, l.reportData
			from patients p inner join appointments a 
			on a.patientID = p.patientID
            join doctors d on d.doctorID = a.doctorID
			left join prescriptions pr on a.appointmentID = pr.appointmentID
			left join labreports l on a.appointmentID = l.appointmentID
            where a.doctorID = doc_id;
		end if;
        
end$$
delimiter ;

-- check the store procedure created above
-- First select the doctor who is 'Senior' and anyone else
select * from doctors where role = 'Consultant'; -- I'll take doctorID -> 11 & 21

-- to get selected doctors credentials 
select * from doctor_credentials;

-- Now let's check
call view_doctor_data('doctor11','ocm45qvL'); -- -> Senior
call view_doctor_data('doctor21','Kvbhg7aM'); -- -> Consultant

-- -----------------------------------------------------------------------------------------------------------------------------------------------------------

-- Generate monthly revenue reports for each department.
-- create another store procedure

delimiter //
create procedure generate_monthly_revenue_report(in p_year int, in p_month int)
begin
	select de.name 'department', sum(b.amount) total_revenue from bills b
	inner join appointments a on a.appointmentID = b.appointmentID
	inner join doctors d on a.doctorID = d.doctorID
	inner join departments de on de.departmentID = d.doctorID
    where month(b.billDate)=p_month and year(b.billDate)=p_year
    group by de.name;
end//
delimiter ;

-- Check the store procedure created above
call generate_monthly_revenue_report(2025,5)














































