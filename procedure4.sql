create or replace PROCEDURE RECORDS_PROCESS_CUSTOMER (
C_ID IN CUSTOMER.CUSTOMER_ID%TYPE
)
AS

cursor c is SELECT CUSTOMER_ID, FIRST_NAME,LAST_NAME,MIDDLE_NAME,ADDRESS_LINE1,ADDRESS_LINE2,CITY,COUNTRY,DATE_ADDED,REGION 
FROM CUSTOMER WHERE CUSTOMER_ID = C_ID;-- declaration of cursor

c_rec c%rowtype;

BEGIN
open c; --opening of cursor

loop
fetch c into c_rec; --fetching of data
exit when c%notfound;

DBMS_OUTPUT.PUT_LINE('FIRST_NAME : '||c_rec.first_name);
DBMS_OUTPUT.PUT_LINE('LAST_NAME : '||c_rec.last_name);
DBMS_OUTPUT.PUT_LINE('MIDDLE_NAME : '||c_rec.middle_name);
DBMS_OUTPUT.PUT_LINE('ADDRESS_LINE1 : '||c_rec.ADDRESS_LINE1);
DBMS_OUTPUT.PUT_LINE('ADDRESS_LINE2 : '||c_rec.ADDRESS_LINE2);
DBMS_OUTPUT.PUT_LINE('CITY : '||c_rec.CITY);
DBMS_OUTPUT.PUT_LINE('COUNTRY : '||c_rec.COUNTRY);
DBMS_OUTPUT.PUT_LINE('DATE_ADDED : '||c_rec.DATE_ADDED);
DBMS_OUTPUT.PUT_LINE('REGION : '||c_rec.REGION);

end loop;
close c; --closing the cursor
END;

exec RECORDS_PROCESS_CUSTOMER(11);