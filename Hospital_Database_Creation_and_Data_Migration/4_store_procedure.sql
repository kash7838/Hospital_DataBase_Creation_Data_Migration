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








