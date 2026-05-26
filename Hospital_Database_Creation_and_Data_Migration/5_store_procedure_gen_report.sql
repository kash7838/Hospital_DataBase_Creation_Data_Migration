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