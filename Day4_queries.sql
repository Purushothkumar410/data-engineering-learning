-- creating database
create database company_db;
use company_db;

-- creating table department
create table Department(
	Department_ID int primary key,
	Department_Name varchar(50) not null,
    Location varchar(50) not null);
    
-- creating table employee
create table Employee(
	Employee_ID int primary key,
    Employee_Name varchar(30) not null,
    Email varchar(50) not null unique,
    PAN_Number varchar(10) not null unique,
    Gender varchar(10) check (Gender IN ('Male','Female','Other')),
    Salary decimal(10,2) check (salary>0),
    City varchar(50) not null,
    Joining_Date varchar(15) not null,
    Department_ID int,
    foreign key (Department_ID) references Department(Department_ID) /*already table department having a 
															column department_id so we using foreign key to link them*/
    );
    
-- creating table project
create table Project(
	Project_ID int primary key,
    Project_Name varchar(100) not null,
    Budget decimal(12,2) check (Budget>0)
    );
    
-- creating table employee project
create table Employee_Project (
    Employee_ID int,
    Project_ID int,
    Assigned_Date varchar(20) NOT NULL,
    primary key (Employee_ID, Project_ID),
    foreign key (Employee_ID) references Employee(Employee_ID),
    foreign key (Project_ID) references Project(Project_ID)
);

-- Inserting 5 Department Records
insert into Department (Department_ID, Department_Name, Location) values
(1,'IT', 'Bangalore'),
(2,'HR', 'Mumbai'),
(3,'Finance', 'Chennai'),
(4,'Sales', 'Hyderabad'),
(5,'Marketing', 'Delhi');

-- Inserting 20 Employee Records
insert into Employee (Employee_ID, Employee_Name, Email, PAN_Number, Gender, Salary, City, Joining_Date, Department_ID) values
(1,'Ravi Kumar', 'ravi1@company.com', 'ABCDE1111A', 'Male', 55000, 'Chennai', '2021-06-15', 1),
(2,'Priya Singh', 'priya2@company.com', 'ABCDE1112B', 'Female', 62000, 'Mumbai', '2020-03-10', 2),
(3,'Arjun Reddy', 'arjun3@company.com', 'ABCDE1113C', 'Male', 48000, 'Hyderabad', '2022-01-20', 1),
(4,'Divya Menon', 'divya4@company.com', 'ABCDE1114D', 'Female', 71000, 'Bangalore', '2019-11-05', 3),
(5,'Karthik Iyer', 'karthik5@company.com', 'ABCDE1115E', 'Male', 53000, 'Chennai', '2021-09-12', 2),
(6,'Sneha Rao', 'sneha6@company.com', 'ABCDE1116F', 'Female', 45000, 'Delhi', '2023-02-18', 4),
(7,'Vijay Anand', 'vijay7@company.com', 'ABCDE1117G', 'Male', 67000, 'Mumbai', '2018-07-22', 1),
(8,'Anitha Kumari', 'anitha8@company.com', 'ABCDE1118H', 'Female', 58000, 'Chennai', '2020-12-01', 5),
(9,'Suresh Babu', 'suresh9@company.com', 'ABCDE1119I', 'Male', 49000, 'Hyderabad', '2022-05-09', 2),
(10,'Meena Devi', 'meena10@company.com', 'ABCDE1120J', 'Female', 61000, 'Bangalore', '2019-08-14', 3),
(11,'Naveen Kumar', 'naveen11@company.com', 'ABCDE1121K', 'Male', 52000, 'Delhi', '2021-03-27', 4),
(12,'Lakshmi Priya', 'lakshmi12@company.com', 'ABCDE1122L', 'Female', 64000, 'Mumbai', '2020-10-05', 1),
(13,'Ramesh Chandra', 'ramesh13@company.com', 'ABCDE1123M', 'Male', 47000, 'Chennai', '2023-01-11', 5),
(14,'Deepa Nair', 'deepa14@company.com', 'ABCDE1124N', 'Female', 59000, 'Hyderabad', '2019-04-30', 2),
(15,'Manoj Verma', 'manoj15@company.com', 'ABCDE1125O', 'Male', 68000, 'Bangalore', '2018-09-19', 3),
(16,'Kavya Shree', 'kavya16@company.com', 'ABCDE1126P', 'Female', 46000, 'Delhi', '2022-06-25', 4),
(17,'Sanjay Gupta', 'sanjay17@company.com', 'ABCDE1127Q', 'Male', 57000, 'Mumbai', '2021-11-08', 1),
(18,'Pooja Malhotra', 'pooja18@company.com', 'ABCDE1128R', 'Female', 63000, 'Chennai', '2020-02-16', 5),
(19,'Ajay Pillai', 'ajay19@company.com', 'ABCDE1129S', 'Male', 51000, 'Hyderabad', '2023-03-03', 2),
(20,'Nisha Kapoor', 'nisha20@company.com', 'ABCDE1130T', 'Female', 66000, 'Bangalore', '2019-12-20', 3);



-- Inserting 5 Project Records
insert into Project (Project_ID, Project_Name, Budget) values
(1,'ERP Implementation', 500000),
(2,'Website Revamp', 200000),
(3,'Mobile App Development', 350000),
(4,'Cloud Migration', 700000),
(5,'Data Analytics Platform', 450000);

-- Inserting 20 Employee_Project Records
insert into Employee_Project (Employee_ID, Project_ID, Assigned_Date) values
(1, 1, '2023-01-10'), (2, 2, '2023-01-12'), (3, 3, '2023-02-01'),
(4, 4, '2023-02-15'), (5, 5, '2023-03-01'), (6, 1, '2023-03-10'),
(7, 2, '2023-03-20'), (8, 3, '2023-04-01'), (9, 4, '2023-04-15'),
(10, 5, '2023-05-01'), (11, 1, '2023-05-10'), (12, 2, '2023-05-20'),
(13, 3, '2023-06-01'), (14, 4, '2023-06-10'), (15, 5, '2023-06-20'),
(16, 1, '2023-07-01'), (17, 2, '2023-07-10'), (18, 3, '2023-07-20'),
(19, 4, '2023-08-01'), (20, 5, '2023-08-10');

-- inserting duplicate primary key(employee id=1)
insert into Employee (Employee_ID, Employee_Name, Email, PAN_Number, Gender, Salary, City, Joining_Date, Department_ID)
values (1, 'Test User', 'test@company.com', 'ZZZZZ9999Z', 'Male', 40000, 'Pune', '2024-01-01', 1);

-- inserting duplicate unique value(ravi@company.com)
insert into Employee (Employee_ID, Employee_Name, Email, PAN_Number, Gender, Salary, City, Joining_Date, Department_ID)
values (21,'Test User2', 'ravi1@company.com', 'ZZZZZ8888Y', 'Male', 40000, 'Pune', '2024-01-01', 1);

-- inserting null into not null column(employee name= null)
insert into Employee (Employee_Name, Email, PAN_Number, Gender, Salary, City, Joining_Date, Department_ID)
values(null, 'nulltest@company.com', 'ZZZZZ7777X', 'Male', 40000, 'Pune', '2024-01-01', 1);

-- inserting invalid foreign key(department_id=999)
insert into Employee (Employee_ID, Employee_Name, Email, PAN_Number, Gender, Salary, City, Joining_Date, Department_ID)
values (22,'FK Test', 'fktest@company.com', 'ZZZZZ6666W', 'Male', 40000, 'Pune', '2024-01-01', 999);

-- inserting invalid check values(gender=alien)
insert into Employee (Employee_ID, Employee_Name, Email, PAN_Number, Gender, Salary, City, Joining_Date, Department_ID)
values(23,'Check Test', 'checktest@company.com', 'ZZZZZ5555V', 'Alien', 40000, 'Pune', '2024-01-01', 1);

-- inserting record without default column
insert into Employee (Employee_ID, Employee_Name, Email, PAN_Number, Gender, City, Joining_Date, Department_ID)
values (24,'Default Test', 'defaulttest@company.com', 'ZZZZZ4444U', 'Male', 'Pune', '2024-01-01', 1);
