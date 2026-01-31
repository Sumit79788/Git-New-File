select ename,reverse(ename) from smith

select ascii('b') from dual;

select chr(97) from dual

select mod(14,3) from dual

select ename,sal from emp where sal*12 >12000;

select 16/3 from dual

select sqrt(256) from dual

select round(67,2) from dual;

select round(145.78,1),trunc(145.78,1) from dual;

select round(145.78,-2),trunc(145.78,-2) from dual;

select round(145.78,0),trunc(145.78,0) from dual;

select round (145.78,-1),trunc(145.78,-1) from dual;

select round (155.78,-1),trunc(155.78,-1) from dual;

select floor(14.7),ceil(14.7),round(14.7) from dual;

select floor(14.1),ceil(14.1),round(14.1) from dual;

select * from xyz;

insert into xyz (empno,ename,hiredate,sal) values (8889,'SARA',to_date('2004/Jul/17','yyyy/Mon/DD'),8000) 

update xyz set hiredate=to_date('17-DEC-1980 14:30:00','DD-MON-YYYY HH24:MI:SS') where empno=7369;

alter session set nls_date_format='DD-MON-YYYY HH24:MI:SS';

select sysdate from dual;

select ename,hiredate,to_char(hiredate,'DAY') from emp;

select ename,hiredate,to_char(hiredate,'DAY-MONTH-YEAR') from emp;

select to_char(56) from dual;

select to_number('56') from dual;

select sysdate from dual;

select to_char(sysdate,'DAY') from dual;

select to_char(sysdate,'MM') from dual;

select to_char(sysdate,'MONTH') from dual;

select * from smith where nvl(comm,0) = 0;

select ename,nvl(sal,0)+nvl(comm,0) from smith;

select * from smith where nvl(sal,0)+nvl(comm,0)>0;

select * from emp where comm is not null and comm >0

select rtrim('   HELLO   ') from dual

select ltrim('   HELLO   ') from dual

select length(ltrim('   HELLO   ')) from dual

select length(rtrim('   HELLO   ')) from dual

select length(rtrim(ltrim('   HELLO   '))) from dual
 
select ename,trim('A' from ename) from emp;

as good as

select ename, Replace(ename,'A')from smith;

select  Replace('sumit Saurav',' ')from dual;

select ename , lpad(ename,10,'*') from smith;

select ename , rpad(ename,10,'*') from smith;

select empno,ename,sal,rownum from emp where rownum <=8
 
select empno,ename,sal,rownum from emp where rownum =1

select empno,ename,sal,rownum from emp where rownum <=7
minus
select empno,ename,sal,rownum from emp where rownum <=6


select * from (

select * from emp where deptno=20

)

select empno,ename,sal,rownum from (select empno,ename,sal from emp order by sal desc)

select empno,ename,sal,rownum from (select empno,ename,sal from emp order by sal desc) where rownum<=7
minus
select empno,ename,sal,rownum from (select empno,ename,sal from emp order by sal desc) where rownum<=6

 
--union,union all,minus,inresect
select empno,ename,sal,deptno from smith 
union
select empno,ename,sal,deptno from emp;

select empno,ename,sal,deptno from smith 
union all
select empno,ename,sal,deptno from emp;

select empno,ename,sal,deptno from smith 
minus
select empno,ename,sal,deptno from emp;

select empno,ename,sal,deptno from emp 
minus
select empno,ename,sal,deptno from smith;

select empno,ename,sal,deptno from emp 
intersect
select empno,ename,sal,deptno from smith;

select empno,ename,sal,deptno from smith 
intersect
select empno,ename,sal,deptno from emp;



select * from emp;

Select ename from emp where JOB='CLERK';

create table new 
(
Sl Number,
Studentname varchar2(20),
Game varchar2(20)
)

insert into new (Sl,Studentname,game) values (1118,'DHONI','Football');

select * from new;

select Studentname from new group by studentname having count(*)=1

select * from new where studentname in (select Studentname from new group by studentname having count(*)=1)
and game='Cricket'

Select * from new where Game='CRICKET' and studentname  not in (Select studentname from new where game !='CRICKET'

select * from smith;

create table new as select * from smith; 

select * from smith;
select * from new;
