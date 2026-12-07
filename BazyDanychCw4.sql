# --- ZADANIE 1 ---
show tables;
select * from EMPLOYEE;
select avg(pensja) from EMPLOYEE;
select job_position_id, avg(pensja) as "Srednia pensja", count(EMPLOYEE_NAME) as "Liczba_Pracownikow" from EMPLOYEE group by job_position_id;
select avg(year(curdate()) - year(BIRTH_DATE)), department_id from EMPLOYEE group by department_id;

# --- ZADANIE 2 ---
select department_id, sum(pensja) as laczna_pensja from EMPLOYEE group by department_id order by laczna_pensja desc;

select job_position_id, avg(pensja) as srednia_pensja, count(employee_name) as liczba_pracownikow from EMPLOYEE group by job_position_id  having liczba_pracownikow > 3 and srednia_pensja > 3000;
select count(distinct pensja), department_id from EMPLOYEE group by department_id having count(EMPLOYEE_NAME) > 4;

# --- ZADANIE 3 ---
create table DEPARTMENT as select * from company_2025.DEPARTMENT;
create table JOB_POSITION as select * from company_2025.JOB_POSITION;

select d.DEPARTMENT_NAME, count(e.EMPLOYEE_NAME) as liczba_pracownikow, d.DEPARTMENT_ID from DEPARTMENT d join EMPLOYEE e on d.DEPARTMENT_ID = e.EMPLOYEE_NAME group by d.DEPARTMENT_ID, d.DEPARTMENT_NAME;
select * from DEPARTMENT;
select * from EMPLOYEE;
select
DEPARTMENT.DEPARTMENT_NAME, 
GROUP_CONCAT(CONCAT(EMPLOYEE.FIRST_NAME, ' ', EMPLOYEE.LAST_NAME) SEPARATOR ', ') AS PRACOWNICY
from DEPARTMENT
JOIN EMPLOYEE ON DEPARTMENT.DEPARTMENT_ID = EMPLOYEE.DEPARTMENT_ID
GROUP BY DEPARTMENT.DEPARTMENT_NAME;

# --- ZADANIE 4 ---
select * from CLIENT;
select * from EMPLOYEE;

select EMPLOYEE.LAST_NAME, JOB_POSITION.POSITION_NAME
from EMPLOYEE
NATURAL JOIN JOB_POSITION
WHERE EMPLOYEE.BIRTH_DATE BETWEEN '1990-01-01' AND '1999-12-31';
select EMPLOYEE.FIRST_NAME, EMPLOYEE.LAST_NAME
from EMPLOYEE
JOIN JOB_POSITION ON EMPLOYEE.JOB_POSITION_ID = JOB_POSITION.JOB_POSITION_ID
WHERE JOB_POSITION.POSITION_NAME = 'Magazynier'
ORDER BY EMPLOYEE.BIRTH_DATE DESC
LIMIT 5;
select c1.SHORT_NAME AS KLIENT_1, c2.SHORT_NAME AS KLIENT_2
from CLIENT c1
JOIN CLIENT c2 ON c2.CLIENT_ID = c1.CLIENT_ID + 5;

# --- ZADANIE 5 ---
SELECT 
jp.POSITION_NAME, 
AVG(e.pensja) AS SREDNIE_ZAROBKI
FROM EMPLOYEE e
JOIN JOB_POSITION jp ON e.JOB_POSITION_ID = jp.JOB_POSITION_ID
JOIN DEPARTMENT d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID
WHERE d.DEPARTMENT_NAME NOT IN ('IT', 'HR')
GROUP BY jp.POSITION_NAME
HAVING COUNT(*) > 3;

SELECT 
jp.POSITION_NAME,
e.FIRST_NAME,
e.LAST_NAME,
e.BIRTH_DATE,
d.DEPARTMENT_NAME
FROM EMPLOYEE e
JOIN JOB_POSITION jp ON e.JOB_POSITION_ID = jp.JOB_POSITION_ID
JOIN DEPARTMENT d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID
WHERE e.BIRTH_DATE = (
SELECT MIN(e2.BIRTH_DATE)
FROM EMPLOYEE e2
WHERE e2.JOB_POSITION_ID = e.JOB_POSITION_ID
) OR e.BIRTH_DATE = (
SELECT MAX(e2.BIRTH_DATE)
FROM EMPLOYEE e2
WHERE e2.JOB_POSITION_ID = e.JOB_POSITION_ID )
ORDER BY jp.POSITION_NAME, e.BIRTH_DATE;




