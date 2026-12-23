-- student (name): Abdullatif Traisi --
-- student (id): 60316950 --

drop table if exists Payment;
drop table if exists Invoice_Reminder;
drop table if exists Invoice;
drop table if exists Lease;
drop table if exists Student;
drop table if exists Inspection;
drop table if exists Room;
drop table if exists Hall_Staff;
drop table if exists Advisor;
drop table if exists Student_Flat;
drop table if exists Hall_of_Residence;
drop table if exists Hostel_Staff;


create table Advisor(

Advisor_id INT not null auto_increment,
full_name VARCHAR(45) not null,
position VARCHAR(45) not null,
department_name VARCHAR(45) not null,
internal_telephone_number VARCHAR(45) not null,
room_number VARCHAR(45),

primary key(Advisor_id)
); -- p



create table Student(

Student_ID INT not null auto_increment,
Advisor_id INT not null,
first_name VARCHAR(45) not null,
last_name VARCHAR(45) not null,
street VARCHAR(45),
city VARCHAR(45),
postcode VARCHAR(10) not null,
gender CHAR(1) not null,
category VARCHAR(45) not null,
nationality VARCHAR(45) not null,
special_needs VARCHAR(45),
comments VARCHAR(45),
current_status VARCHAR(45) not null,
program VARCHAR(45) not null,

primary key(Student_ID),
foreign key(Advisor_id) references Advisor(Advisor_id)
); -- c

create table Hall_of_Residence(

Hall_ID INT not null,
name VARCHAR(25) not null,
category CHAR(1) not null,
address VARCHAR(40),
telephpne_number VARCHAR(20),

primary key(Hall_ID)
); -- p



create table Hostel_Staff(

staff_number INT not null auto_increment,
QID VARCHAR(11) not null,
first_name VARCHAR(45) not null,
last_name VARCHAR(45) not null,
street VARCHAR(75),
city VARCHAR(20),
postcode VARCHAR(10),
date_of_birth DATE not null,
gender CHAR(1) not null,
position VARCHAR(25) not null,

primary key(staff_number)
); -- p


CREATE TABLE Hall_Staff (
    Hall_ID INT NOT NULL,
    staff_number INT NOT NULL,
    PRIMARY KEY (Hall_ID, staff_number),
    FOREIGN KEY (Hall_ID) REFERENCES Hall_of_Residence(Hall_ID),
    FOREIGN KEY (staff_number) REFERENCES Hostel_Staff(staff_number)
);


create table Student_Flat(

Flat_number INT not null,
category CHAR(1) not null,
address VARCHAR(40),
number_of_bedrooms INT not null,

primary key (Flat_number)
); -- p



create table Room (

Place_number INT not null,
Hall_ID INT not null,
Flat_number INT not null,
room_number INT not null,
monthly_rent_rate DECIMAL(8,2) not null,

primary key(Place_number),
foreign key (Hall_ID) references Hall_of_Residence (Hall_ID),
foreign key (Flat_number) references Student_Flat (Flat_number)
); -- c



create table Lease (

Lease_number INT not null,
Student_ID INT not null,
Place_number INT not null,
academic_year VARCHAR (9),
duration_semesters INT,
entry_date DATE not null,
due_date DATE not null,

primary key(Lease_number,Student_ID,Place_number),

foreign key (Student_ID) references Student (Student_ID),
foreign key (Place_number) references Room (Place_number)
); -- c

ALTER TABLE Lease
ADD UNIQUE (Lease_number);

create table Invoice (

invoice_number INT not null,
Lease_number INT not null,
semester VARCHAR(15) not null,
amount_due DECIMAL(10,2) not null,
due_date DATE,

primary key(invoice_number),
foreign key (Lease_number) references Lease (Lease_number)
); -- c



create table Invoice_Reminder (

reminder_number INT not null,
invoice_number INT not null,
sent_date DATE,

primary key(reminder_number,invoice_number),
foreign key (invoice_number) references Invoice (invoice_number)
); -- c



create table Payment (

Payment_ID INT not null,
invoice_number INT not null,
payment_date DATE,
method_of_payment VARCHAR(20),

primary key(Payment_ID),
foreign key (invoice_number) references Invoice (invoice_number)
); -- c



create table Inspection (

inspection_ID INT not null,
Flat_number INT not null,
staff_number INT not null,
inspection_date DATE not null,
satisfactory_condition CHAR(1) not null,
additional_comments VARCHAR(45),

primary key(inspection_ID,Flat_number,staff_number),
foreign key (Flat_number) references  Student_Flat (Flat_number),
foreign key (staff_number) references  Hostel_Staff (staff_number)

); -- c