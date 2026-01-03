create table EmployeeDetailTable(employeeId int,firstname varchar(30),lastnmame varchar (23),salary bigint,JoiningDate datetime,Department varchar(23),gender nvarchar(23))
insert into EmployeeDetailTable values(1,'Vikas','Kumar',60000,15-02-2013,'IT','Male')
insert into EmployeeDetailTable values(2,'Amit','Singh',30000,01-04-2012,'IT','Male')
insert into EmployeeDetailTable values(3,'Anmol','Rawat',25000,15-07-2013,'IT','Female')
insert into EmployeeDetailTable values(4,'Neha','Mehra',40000,05-05-2013,'IT','Female')
insert into EmployeeDetailTable values(5,'Panjak','Giri',12000,13-02-2013,'IT','Male')
insert into EmployeeDetailTable values(6,'Nishu','Singh',45000,19-02-2013,'IT','female')
insert into EmployeeDetailTable values(7,'Piya','Bisht',30000,18-03-2013,'IT','female')
insert into EmployeeDetailTable values(8,'Khusho','Negi',10000,05-09-2013,'IT','Female')
insert into EmployeeDetailTable values(9,'anshu','Negi',40000,05-09-2013,'IT','male')

select * from [EmployeeDetailTable]
select firstname from[EmployeeDetailTable]
select upper(firstname) as [firstname] from [EmployeeDetailTable]
select lower(firstname) as [firstname] from [EmployeeDetailTable]

--Write a query for combine firstname and lastname and display it as
--'Name'=(also include white space between first name 6 last name)
select firstname +''+ lastnmame as[name] from [EmployeeDetailTable]

--select emplooyee detail whose name is 'Amit'
select *from EmployeeDetailTable where firstname='Amit'

-- get all employee details from EmployeeDetailTable where 'firstname' start with letter 'a'
select *from EmployeeDetailTable where firstname like 'a%'

-- get all employee details from EmployeeDetailTable where 'firstname' contains 'k'
select *from EmployeeDetailTable where firstname like '%k%'

--get all employee details from EmployeeDetailTable table where 'first name' ends with a
select *from EmployeeDetailTable where firstname like '%a'

--get all employee details from EmployeeDetailTable 
--whose 'firstname' start with any single character between"a-p"
select *from EmployeeDetailTable where firstname like'[a-p]%'

--get all employee details from EmployeeDetailTable 
--whose 'firstname'not start with any single character between"a-p"
select *from EmployeeDetailTable where firstname like'[^a-p]%'

--get all employee details from EmployeeDetailTable  whose gender end with'le' and contain 4 letter
select *from EmployeeDetailTable where gender like '__le'

--get all employee details from EmployeeDetailTable whose 'firstname' start with 'a' and contain 5letter
select *from EmployeeDetailTable where firstname like 'A__'

--get all employee details from EmployeeDetailTable whose 'firstname' start with 'a' and contain '%' .ex="am%it"
select *from EmployeeDetailTable where firstname like '%[%]%'

select distinct(department) from EmployeeDetailTable

select max(salary) from  EmployeeDetailTable
select min(salary) from  EmployeeDetailTable

--show "joininng date" in "dd mm yyyy" format
select convert(varchar(30),JoiningDate,106) from EmployeeDetailTable

--show joinindate in yyyy/mm/dd format
select convert(varchar(20),JoiningDate,111)from[EmployeeDetailTable]

--show only time part of the "JoiningDate"
select convert(varchar(20),JoiningDate,108)from[EmployeeDetailTable]

--get only year part of "JoiningDate"
select datepart(month,JoiningDate)from [EmployeeDetailTable]

--get system date
select getdate()

--get UTC date
select GETUTCDATE()

SELECT GETDATE() AS [Current Date]

--get the first name ,current date,joiningdate and diff between current date and joining date in months.
select firstname,GETDATE() AS [Current Date],JoiningDate,DATEDIFF(MM,JoiningDate,GETDATE())AS[Total Months]FROM [EmployeeDetailTable]

--Get the first name,current date,joiningdate and diff between current date and joining date in days.
select firstname,getdate()[Current date],JoiningDate,DATEDIFF(DD,JoiningDate,GETDATE())AS[Total Months]FROM [EmployeeDetailTable]

--get all employee details from employeeDateail table whose joining years is 1894
select *from[EmployeeDetailTable]where DATEPART(YYYY,JoiningDate)='1894'

--get all employee details from employeeDetail table whose joining months is jan(1)
select *from[EmployeeDetailTable]where DATEPART(MM,JoiningDate)='6'

--get all employee details from employeedetails table whose joining date between "---"and "---"
select *from[EmployeeDetailTable]where JoiningDate between '1894-06-24' and '1894-07-11'

--get how many employee exist in"EmployeeDetailTable"
select count(*)from [EmployeeDetailTable]

--select only one/top 1 record from "EmployeeDetailTable"
select top 1* from[EmployeeDetailTable]

--select all employee detail with first name "vikas","ashish" and "Anmol"
select *from [EmployeeDetailTable] where firstname in('vikas','Amit' ,'Anmol')

--select all employee detail with first name not "vikas","ashish" and "Anmol"
select *from [EmployeeDetailTable] where firstname not in('vikas','Amit' ,'Anmol')

--select first name from "EmployeeDetailTable" table after removing white spaces from right side
select RTRIM(firstname)as[firstname]from[EmployeeDetailTable]

--select first name from "EmployeeDetailTable" table after removing white spaces from left side
select LTRIM(firstname)as[firstname]from[EmployeeDetailTable]

--display first name and Gender as M/F(if male then M,if female then F)
select firstname,CASE WHEN Gender='Male' Then 'M'
WHEN Gender='Female' then'F'
end as[Gender]
from [EmployeeDetailTable]

--select first name from [EmployeeDetailTable] table prifixed with "Hello"
select 'Hello'+firstname from [EmployeeDetailTable]

-- get employee details from [EmployeeDetailTable] table whose salary greater than 600000
select *from [EmployeeDetailTable] where Salary>45000

--get employee details from EmployeeDetailTable whose salary less than 700000
select *from [EmployeeDetailTable] where Salary<45000

--get employee details from  [EmployeeDetailTable] whose salary between 500000than60000
select *from [EmployeeDetailTable] where Salary between 25000 and 40000

--select second higest salary from"EmployeeDetailTable" 
select top 1 Salary from(select top 2 salary from [EmployeeDetailTable] order by Salary DESC ) T ORDER BY Salary ASC

*/INTERVIEW QUERIES*/

--Write the quesry to get the department and department wise total(sum) salary from "EmployeeDetailTable"
select Department , sum(Salary) AS[Total Salary] from [EmployeeDetailTable] group by department

--get the department and department wise total(sum) salary,display it in ascending order according to salary.
select department, sum(Salary) AS[Total Salary] from [EmployeeDetailTable] group by department order by sum(salary) ASC

--write the query to get the department and department wise total(sum) salary, display it in decending order according to salary
select department,sum(Salary) as [Total Salary] from [EmployeeDetailTable] group by  department order by sum(Salary) DESC

--45 write the query to get the department,total no. of departments, total(sum) salary with respect to department from "EmployeeDetailTable"select department, count(*) as dept
select department ,count(*) as [Dept Counts], sum(Salary) as [Total Salary] from [EmployeeDetailTable]
--46
select Department,AVG(Salary) as[Average Salary] from [EmployeeDetailTable] group by Department order by AVG(Salary) ASC
--47

select Department,MAX(Salary) As[Average Salary] from[EmployeeDetailTable]   group by Department order by MAX(Salary)ASC
--48
Select Department,MIN(Salary) as [Average Salary] from[EmployeeDetailTable] group by Department order by MIN(Salary) ASC


create table ProjectDetail(ProjectDetailD int,EmployeeDetailD int,ProjectName nvarchar(30))
insert into ProjectDetail values(1,1,'Task Track')
insert into ProjectDetail values(2,1,'CLP')
insert into ProjectDetail values(3,3,'Servey Management')
insert into ProjectDetail values(4,2,'HR Management')
insert into ProjectDetail values(5,3,'Task Track')
insert into ProjectDetail values(6,3,'GRS')
insert into ProjectDetail values(7,3,'DDS')
insert into ProjectDetail values(8,4,'HR management')
insert into ProjectDetail values(9,6,'GL Management')
--USE OF HAVING
--49 write doown the query to fetch project name assign to more than one Employee
select ProjectName,count(*)[NootEmp] from [ProjectDetail] GROUP BY ProjectName HAVING COUNT(*)>1 
--at last you will be able to download all query in pdf format. So start from basic.

--SQL JOINS PRLATED INTERVIEW QUERIES
--Get employee name, project name order by firstname from"EmployeeDetail" and "ProjectDeail"
select firstname,ProjectName from[EmployeeDetailTable] A INNER JOIN[ProjectDetail] B
ON A.EmployeeID=B.EmployeeDetailD ORDER BY firstname

--52
select firstname,ProjectName from[EmployeeDetailTable] A LEFT OUTER JOIN [ProjectDetail] B
ON A.EmployeeID=B.EmployeeDetailD ORDER BY firstname

--53
SELECT firstname,ISNULL(ProjectName,'-No Project Assigned') FROM [EmployeeDetailTable] A LEFT OUTER JOIN [ProjectDetail] B
ON A.EmployeeID = B.EmployeeDetailD ORDER BY firstname

--54
select firstname,ProjectName from[EmployeeDetailTable] A RIGHT OUTER JOIN[ProjectDetail] B
ON A.EmployeeID=B.EmployeeDetailD ORDER BY firstname

--55
select firstname,ProjectName from[EmployeeDetailTable] A FULL OUTER JOIN [ProjectDetail]B
ON A.EmployeeID=B.EmployeeDetailD ORDER BY firstname

--56
SELECT firstname,ISNULL(ProjectName,'-No Project Assigned') AS [ProjectName] from [EmployeeDetailTable] A LEFT OUTER JOIN [ProjectDetail]
B
ON A.EmployeeID=B.EmployeeDetailD
WHERE ProjectName IS NULL

--57
SELECT ProjectName From[EmployeeDetailTable] A RIGHT OUTER JOIN[ProjectDetail]B
ON A.EmployeeID=B.EmployeeDetailD
WHERE firstname IS NULL

--58
SELECT EmployeeID,firstname,ProjectName from[EmployeeDetailTable] E INNER JOIN[ProjectDetail] P
ON E.EmployeeID= P.EmployeeDetailD
WHERE EmployeeID IN(SELECT EmployeeDetailD FROM [ProjectDetail] Group by EmployeeDetailD HAVING COUNT(*)>1)

--59
select P.Projectname,E.FirstName from ProjectDetail P INNER JOIN [EmployeeDetailTable] E
on P.EmployeeDetailD=EmployeeID where P.ProjectName in(select Projectname from ProjectDetail group by ProjectName having COUNT(1)>1)

--60
SELECT E.employeeId, P.ProjectName
FROM EmployeeDetailTable E
INNER JOIN ProjectDetail P ON E.employeeId = P.EmployeeDetailD

--61
SELECT T1.employeeId, T2.ProjectName FROM EmployeeDetailTable T1 INNER JOIN ProjectDetail T2 
ON T1.employeeId = T2.EmployeeDetailD

--62
SELECT T1.employeeId, T2.ProjectName FROM EmployeeDetailTable T1
LEFT OUTER JOIN ProjectDetail T2 ON T1.employeeId = T2.EmployeeDetailD;
--63
SELECT T1.ID, T2.ID FROM TBL_1 T1
RIGHT OUTER JOIN TBL_2 T2
ON T1.ID = T2.ID;

--78
create table EmployeeDetail[EmployeeID]int identity(1,1) NOT NULL


