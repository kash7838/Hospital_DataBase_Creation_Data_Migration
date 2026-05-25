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













