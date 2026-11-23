# ---ZADANIE 1---
create table CLIENT as select * from company_2025.CLIENT;
create table `ORDER` as select * from company_2025.ORDER;
create table EMPLOYEE as select * from company_2025.EMPLOYEE;

select * from CLIENT;
select * from `ORDER`;
select * from EMPLOYEE;

select * from `ORDER` where ORDER_STATUS = 5;

select ORDER_ID,ORDER_STATUS from `ORDER` where CLIENT_ID = 1 or CLIENT_ID = 3 or CLIENT_ID = 5;

# ---ZADANIE 2---
select * from EMPLOYEE;

select * from EMPLOYEE where FIRST_NAME = "Agnieszka" and pensja = 3900;

select * from EMPLOYEE where pensja > 5000 and pensja < 7000;

select * from CLIENT where SHORT_NAME like "%eco%" and IS_COMPANY = 1;

#--- ZADANIE 3 ---
select * from `ORDER` where ORDER_DATE between '2025-06-01' and '2025-07-31';

select * from CLIENT where TAX_IDENTIFIER like "%" order by SHORT_NAME;

select * from EMPLOYEE order by BIRTH_DATE limit 5;

#--- ZADANIE 4---
select * from EMPLOYEE;

select distinct FIRST_NAME from EMPLOYEE;

select concat(FIRST_NAME, " - " ,LAST_NAME) from EMPLOYEE where LAST_NAME like "Ko%";

select LAST_NAME, pensja from EMPLOYEE where year(DATE_OF_EMPLOYMENT) between "2010" and "2014";

#--- ZADANIE 5---
select * from EMPLOYEE;

select pensja as pensja_brutto, pensja * 0,75 as pensja_netto, pensja * 0,25 as podatek from EMPLOYEE;

select * from CLIENT;

select * from CLIENT where TAX_IDENTIFIER is null;

select SHORT_NAME from CLIENT where SHORT_NAME like "K%" or SHORT_NAME like "%ski" order by SHORT_NAME desc; 