Create database employee_department_analysis;
CREATE TABLE EMP (
    Empno INT PRIMARY KEY,
    Ename CHAR(50) NOT NULL,
    Job CHAR(20) DEFAULT 'CLERK',
    Mgr INT,
    Hiredate DATE,
    Sal decimal(10,2) CHECK (Sal > 0),
    Comm decimal(10,2),
    Deptno INT,
    FOREIGN KEY (Deptno) REFERENCES DEPT(Deptno)
);
Insert into emp values(7369,"SMITH","CLERK",7902,"1890-12-17",800,NULL,20);
Insert into emp values(7499,"ALLEN","SALESMAN",7698,"1981-02-20",1600,300,30);
Insert into emp values(7521,"WARD","SALESMAN",7698,"1981-02-22",1250,500,30);
Insert into emp values(7566,"JONES","MANAGER",7839,"1981-02-04",2975,NULL,20);
Insert into emp values(7654,"MARTIN","SALESMAN",7698,"1981-09-28",1250,1400,30);
Insert into emp values(7698,"BLAKE","MANAGER",7839,"1981-01-05",2850,NULL,30);
Insert into emp values(7782,"CLARK","MANAGER",7839,"1981-06-09",2450,NULL,10);
Insert into emp values(7788,"SCOTT","ANALYST",7566,"1987-04-19",3000,NULL,20);
Insert into emp values(7839,"KING","PRESIDENT",NULL,"1981-11-17",5000,NULL,10);
Insert into emp values(7844,"TURNER","SALESMAN",7698,"1981-09-08",1500,0,30);
Insert into emp values(7876,"ADAMS","CLERK",7788,"1987-05-23",1100,NULL,20);
Insert into emp values(7900,"JAMES","CLERK",7698,"1981-03-12",950,NULL,30);
Insert into emp values(7902,"FORD","ANALYST",7566,"1981-12-03",3000,NULL,20);
Insert into emp values(7934,"MILLER","CLERK",7782,"1982-01-23",1300,NULL,10);
select *from emp;
 -- Answer 2
CREATE TABLE DEPT (
    Deptno INT PRIMARY KEY,
    Dname CHAR(50),
    Loc CHAR(50)
);
Insert into dept values (10, "OPERATIONS", "BOSTON");
Insert into dept values (20, "RESEARCH", "DALLAS");
Insert into dept values (30,"SALES", "CHICAGO");
Insert into dept values (40,"ACCOUNTING", "NEWYORK");
select * from dept;
-- Answer 3
SELECT ename, sal
FROM emp
WHERE sal > 1000;
-- Answer 4
SELECT *
FROM emp
WHERE Hiredate < DATE("1981-09-30'");
-- Answer 5
SELECT ename
FROM emp
WHERE ename LIKE '_I%';
-- Answer 6
SELECT 
    Ename AS Employee,
    Sal AS Salary,
    Sal * 0.4 AS Allowances,
    Sal * 0.1 AS PF,
    (Sal+ (Sal * 0.4) - (Sal * 0.1)) AS Net_Salary
FROM emp;
-- Answer 7
SELECT Ename, Job
FROM emp
WHERE Mgr IS NULL;
-- Answer 8
SELECT Empno, Ename, Sal
FROM emp
ORDER BY Sal ASC;
-- Answer 9
SELECT COUNT(DISTINCT Job) AS Job_Count
FROM emp;
-- Answer 10
SELECT SUM(Sal) AS Total_Salesman_Salary
FROM emp
WHERE Job = 'SALESMAN';
-- Answer 11
SELECT Deptno, Job, AVG(Sal) AS Avg_Salary
FROM emp
GROUP BY Deptno, Job;
-- Answer 12
SELECT E.Ename, E.Sal, D.Dname
FROM EMP E
JOIN DEPT D ON E.Deptno = D.Deptno;
-- Answer 13
CREATE TABLE JOBGRADES (
    Grade CHAR,
    Losalary int,
    Hisalary int
);
Select *from jobgrades;
Insert into jobgrades values ("A",0,999);
Insert into jobgrades values ("B",1000,1999);
insert into jobgrades values ("C",2000,2999);
insert into jobgrades values ("D",3000,3999);
insert into jobgrades values ("E",4000,5000);

-- Answer 14
SELECT Ename, Sal, G.Grade
FROM EMP E
JOIN JOBGRADES G 
  ON E.Sal BETWEEN G.Losal AND G.Hisal;
  -- Answer 15
SELECT CONCAT(E.Ename, ' reports to ', M.Ename) AS `Emp Report to Mgr`
FROM EMP E
JOIN EMP M ON E.Mgr = M.Empno;
-- Answer 16
SELECT Ename, (Sal + IFNULL(Comm,0)) AS Total_Sal
FROM EMP;
-- Answer 17
SELECT Ename, Sal
FROM EMP
WHERE MOD(Empno,2) = 1;
-- Answer 18
SELECT 
    Ename,
    Sal,
    RANK() OVER (ORDER BY Sal DESC) AS Org_Rank,
    RANK() OVER (PARTITION BY Deptno ORDER BY Sal DESC) AS Dept_Rank
FROM EMP;
-- Answer 19
SELECT Ename, Sal
FROM (
    SELECT Ename, Sal, RANK() OVER (ORDER BY Sal DESC) AS Rnk
    FROM EMP
) AS t
WHERE Rnk <= 3;
-- Answer 20
SELECT Ename, Deptno, Sal
FROM EMP
WHERE Sal = (
    SELECT MAX(Sal) 
    FROM EMP e2 
    WHERE e2.Deptno = EMP.Deptno
);