create or replace function get_names
(
custid in number
)
return sys_refcursor
Is
l_return sys_refcursor;
begin
open l_return for
select first_name , last_name  from customer where customer_id=custid;
return l_return;
end get_names;

create or replace procedure display_names
is 
c_rec sys_refcursor;
f_name varchar2(5);
l_name varchar2(50);
begin
c_rec := get_names(10);
loop
fetch c_rec into f_name, l_name;
exit when c_rec%notfound;
dbms_output.put_line('First name : '||f_name);
dbms_output.put_line('Last name : '||l_name);
end loop;
close c_rec;
end;

exec display_names();