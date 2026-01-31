select * from tab;

purge RECYCLEBIN;

drop view v5;

select * from vname;

create or replace view v1 as Select empno,ename,sal,deptno from emp;

select * from xyz;

create or replace view v2 as Select empno,ename,sal,deptno from xyz;

insert into xyz (empno,ename,sal,deptno) values (5568,'ARJUN',1500,40);

insert into v2 (empno,ename,sal,deptno) values (5566,'AJAY',3000,20);

select * from v2;

create or replace view v3 as Select empno,ename,sal,deptno from xyz with read only;

select * from v3;

delete xyz where empno=2121;

create or Replace view v4 as select empno,ename,sal,deptno from xyz where deptno=20 with check option;

select * from v4;

select * from xyz;

delete v4 where empno=5566;

insert into v4 (empno,ename,sal,deptno) values (5566,'AJAY',3000,20);

insert into emp (empno,ename,sal,deptno) values (6655,'KAPIL',3000,30);

select  dbms_metadata.get_ddl('VIEW','V2','XYZ') from dual;

select dbms_metadata.get_ddl('VIEW','V2', 'RAJ') from dual;

select * from all_views where view_name='V2';

SELECT * FROM ALL_CONS_COLUMNS WHERE CONSTRAINT_NAME='PK_ENO'

SELECT * FROM ALL_CONSTRAINTS WHERE TABLE_NAME='NEW1' AND CONSTRAINT_TYPE='P'

select constraint_name,constraint_type,table_name from user_constraints where table_name='EMP';




