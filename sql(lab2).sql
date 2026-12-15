use RegionalAirline;
go
/* A_1 */
insert into Employee(EmpID, FName, LName, BDate, [Address], Sex, Salary, SuperEmpID, DeptID)
values(200100, N'Mariam', N'Maher', '2004-03-25', N'Elminya', 'F', 20000, 100714, 30);

select * from Employee
where EmpID = 200100;

/* A_2 */
alter table Employee
alter column Salary decimal (10,2) NULL;

insert into Employee
(EmpID, FName, LName, BDate, [Address], Sex, DeptID)
values(200200, N'Sara', N'Fathy', '2002-11-06', N'Mallawy', 'F', 30);

select * from Employee
where EmpID = 200200;

/* A_3 */
insert into Department(DeptID, DeptName, MgrEmpID, MgrStartDate)
values(40, N'Ground Handling', 100305, '2026-11-01');

select * from Department
where DeptID = 40;

/* A_4 */
insert into Department(DeptID, DeptName, MgrEmpID, MgrStartDate)
values(100, N'Billing', 200200, '2016-12-31');

update Employee
set DeptID = 100
where EmpID = 200200;

select * from Department
where DeptID = 100;

select * from Employee
where EmpID = 200200;

/* A_5 */
update Department
set MgrEmpID = 200100
where DeptID = 10;

select * from Department
where DeptID = 10;

/* A_6 */
update Employee
set DeptID = 10
where EmpID = 200100;

update Department
set MgrStartDate = '2026-12-15'
where DeptID = 10;

select EmpID, FName, LName, DeptID from Employee
where EmpID = 200100;

select * from Department
where DeptID = 10;

/* A_7 */
update Employee
set SuperEmpID = 200100
where EmpID = 200200;

select EmpID, FName, LName, SuperEmpID from Employee
where EmpID = 200200;

/* A_8 */
select * from CrewFamilyMember
where EmpID = 100305;

select * from Department
where MgrEmpID = 100305;

select * from Employee
where SuperEmpID = 100305;

select * from FlightAssignment
where EmpID = 100305;

update Department
set MgrEmpID = 200100
where DeptID = 40;

update Department
set MgrEmpID = 200100
where DeptID = 10;

update Employee
set SuperEmpID = 200100
where EmpID = 100420;

delete from FlightAssignment
where EmpID = 100305;

delete from  CrewFamilyMember
where EmpID = 100305;

delete from Employee
where EmpID = 100305;

/* A_9 */
update Employee
set Salary = Salary * 1.15
where EmpID = 200100;

select EmpID, FName, LName, Salary from Employee
where EmpID = 200100;

/* B_10 */
select * from Employee;

/* B_11 */
select FName, LName, Salary, DeptID
from Employee;

/* B_12 */
select
    Flight.FlightName,
    Flight.Origin,
    Flight.Destination,
    Department.DeptName
from Flight, Department
where Flight.DeptID = Department.DeptID;

/* B_13 */
select
    FName + ' ' + LName as FullName,
    Salary * 12 * 0.08 as ANNUAL_BONUS
from Employee;

/* B_14 */
select EmpID, FName, LName from Employee
where Salary > 1500;

/* B_15 */
select EmpID, FName, LName from Employee
where Salary * 12 > 18000;

/* B_16 */
select EmpID, FName, LName, Salary from Employee
where Sex = 'F';

/* B_17 */
select DeptID, DeptName from Department
where MgrEmpID = 100714;

/* B_18 */
select FlightNo, FlightName, Destination from Flight
where DeptID = 10;

/* C_1 */
select FlightName, Origin from Flight
where Destination = 'Aswan';

/* C_2 */
select FName, LName, [Address], Salary from Employee
where Salary > 2000;

/* D_1 */
select DeptName, MgrStartDate from Department
where MgrStartDate >= '2016-01-01'and MgrStartDate < '2017-01-01';