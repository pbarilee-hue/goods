create database SQL_class;
use SQL_class;
create table STUDENTS(
student_ID int,
First_name varchar (40),
Last_name varchar (40),
Date_of_birth date,
email varchar (40),
phone_number varchar(11)
);
select * from students;
-- to populate the rows
insert into students
value(1,"Obi", "Joel", "2000-02-01", "obijoel@sb.com", 08123456789);
insert into students
value(2,"David", "Chinedu", "2000-03-02", "davidchinedu.com", 08123456789);

insert into students
value(3,"Bercy", "Anyanwu", "2002-04-03", "bercyanyawu@sb.com", 08123456789);
insert into students
value(4,"Worlu", "Roosevelt", "2003-05-04", "worluroosevelt@sb.com", 08123456789);
insert into students
value(5,"Barilee", "Tuamene", "2004-06-05", "barileetuamene@sb.com", 08123456789);
insert into students
value(6,"Tijani", "Abdulkadiri", "2005-07-06", "tijaniabdulkadiri@sb.com", 08123456789);
insert into students
value(7,"Sonia", "Okoro", "2006-08-07", "soniaokoro@sb.com", 08123456789);
insert into students
value(8,"Ide", "Ariwelo", "2007-09-08", "ideariwelo@sb.com", 08123456789);
insert into students
value(9,"Blessing", "Abubu", "2008-10-09", "blessingabudu@sb.com", 08123456789);
insert into students
value(10,"Yekini", "Adenike", "2009-11-10", "yekiniadenike@sb.com", 08123456789);
insert into students
value(11,"Augustus", "Maduka", "2010-12-11", "augustusmaduka@sb.com", 08123456789);
insert into students
value(12,"Linda", "Enema", "2011-01-12", "lindaenema@sb.com", 08123456789);
select * from students