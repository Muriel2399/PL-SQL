create or replace PROCEDURE PROCESS_CUSTOMER_5 (
C_ID IN CUSTOMER.CUSTOMER_ID%TYPE
)
AS
type customer_rec is record(
first_name varchar2(50),
last_name varchar2(50)
);
c_rec customer_rec;
total_rows number;
BEGIN
SELECT first_name , last_name INTO c_rec FROM CUSTOMER WHERE CUSTOMER_ID = C_ID;
if sql%found then
total_rows := sql%rowcount;
DBMS_OUTPUT.PUT_LINE(total_rows ||' customer selected');
end if;
DBMS_OUTPUT.PUT_LINE('FIRST_NAME '||c_rec.first_name);
DBMS_OUTPUT.PUT_LINE('LAST_NAME '||c_rec.last_name);
END;

exec PROCESS_CUSTOMER_5(12);