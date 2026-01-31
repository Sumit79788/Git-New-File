select round(145.78,1),trunc(145.78,1) from dual;

select round(145.78,-2),trunc(145.78,-2) from dual;

select round(145.78,0),trunc(145.78,0) from dual;

select round (145.78,-1),trunc(145.78,-1) from dual;

select round (155.78,-1),trunc(155.78,-1) from dual;

 select round(145.78,1),trunc(145.78,1) from dual;

select round(145.78,-2),trunc(145.78,-2) from dual;

select round(145.78,0),trunc(145.78,0) from dual;

select round (145.78,-1),trunc(145.78,-1) from dual;

select round (155.78,-1),trunc(155.78,-1) from dual;

select floor(14.7),ceil(14.7),round(14.7) from dual;

select floor(14.1),ceil(14.1),round(14.1) from dual;


select floor(14.1),ceil(14.1),round(14.1) from dual;




select * from tab;

drop table Rohit purge;


drop table gill purge;


create table Gill
(
empno number,
ename varchar2(20),
sal number
);

alter table gill add constraint  pk_empno Primary key(empno);

alter table gill add constraint uk1_ename unique (ename);


insert into gill (empno,ename,sal) values (2222,'AJ',3000);

SELECT * FROM ALL_CONSTRAINTS WHERE TABLE_NAME='GILL' 

AND CONSTRAINT_TYPE='P'

SELECT * FROM ALL_CONS_COLUMNS WHERE CONSTRAINT_NAME='PK_EMPNO'

SELECT * FROM ALL_CONS_COLUMNS 
WHERE CONSTRAINT_NAME IN (SELECT CONSTRAINT_NAME FROM ALL_CONSTRAINTS WHERE TABLE_NAME='GILL' AND CONSTRAINT_TYPE='P')
















