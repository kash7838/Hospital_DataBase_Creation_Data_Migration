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
check (gender in('m','f','0'))
);

-- Create Table APPOINTMENT
-- Schema Design -> appointmentID, patientID, doctorID, appointmenttime, status
create table appointments
(
appointmentID int auto_increment primary key,
patientID int, 
doctorID int,
appointmenttime datetime,
status varchar(50),
foreign key (patientID) references	patients(patientID),
foreign key (doctorID) references doctors(doctorID),
check (status in('schedule', 'completed', 'cancelled'))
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















