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

-- --------------------------------------------------------------------------

-- =====================================================
-- ADVISOR
-- =====================================================

INSERT INTO Advisor
(full_name, position, department_name, internal_telephone_number, room_number)
VALUES
('Dr. Ahmed Al Mansoori', 'Senior Lecturer', 'Computing and Information Technology', '44123401', 'B2-101'),
('Dr. Sara Hassan', 'Lecturer', 'Business Studies', '44123402', 'B2-102'),
('Dr. Khalid Mohammed', 'Assistant Professor', 'Engineering', '44123403', NULL),
('Dr. Fatima Ali', 'Senior Lecturer', 'Foundation Studies', '44123404', 'C1-205'),
('Dr. Omar Yusuf', 'Lecturer', 'Information Technology', '44123405', NULL);


-- =====================================================
-- STUDENT
-- =====================================================

INSERT INTO Student
(Advisor_id, first_name, last_name, street, city, postcode,
gender, category, nationality, special_needs, comments,
current_status, program)
VALUES
(1, 'Abdullatif', 'Traisi', 'Al Sadd Street', 'Doha', '12345',
'M', 'Undergraduate', 'Qatari', NULL, NULL,
'placed', 'Cyber Security'),

(2, 'Mariam', 'Hassan', 'Al Waab Street', 'Doha', '23456',
'F', 'Undergraduate', 'Jordanian', NULL, 'Prefers a quiet room',
'placed', 'Business Management'),

(3, 'John', 'Smith', 'West Bay Street', 'Doha', '34567',
'M', 'Postgraduate', 'British', NULL, NULL,
'waiting', 'Engineering Management'),

(4, 'Aisha', 'Mohammed', NULL, 'Doha', '45678',
'F', 'Undergraduate', 'Sudanese', 'Wheelchair access required', NULL,
'waiting', 'Information Technology'),

(5, 'Carlos', 'Rodriguez', 'Old Airport Road', 'Doha', '56789',
'M', 'Postgraduate', 'Spanish', NULL, NULL,
'placed', 'Data Science');


-- =====================================================
-- HALL OF RESIDENCE
-- =====================================================

INSERT INTO Hall_of_Residence
(Hall_ID, name, category, address, telephpne_number)
VALUES
(1, 'Al Bidda Hall', 'M', 'Al Bidda, Doha', '44110001'),
(2, 'Al Rayyan Hall', 'F', 'Al Rayyan, Doha', '44110002'),
(3, 'Al Sadd Hall', 'M', 'Al Sadd, Doha', '44110003'),
(4, 'Lusail Hall', 'F', 'Lusail, Doha', '44110004'),
(5, 'West Bay Hall', 'M', 'West Bay, Doha', NULL);


-- =====================================================
-- HOSTEL STAFF
-- =====================================================

INSERT INTO Hostel_Staff
(QID, first_name, last_name, street, city,
postcode, date_of_birth, gender, position)
VALUES
('28412345678', 'Mohammed', 'Al Ali', 'Al Bidda Street', 'Doha',
'10001', '1985-04-12', 'M', 'Hall Manager'),

('28523456789', 'Noor', 'Hassan', 'Al Rayyan Street', 'Doha',
'10002', '1988-07-20', 'F', 'Hall Manager'),

('28634567890', 'Ahmed', 'Saleh', NULL, 'Doha',
'10003', '1990-02-15', 'M', 'Administrative Assistant'),

('28745678901', 'Layla', 'Khalid', 'Lusail Street', 'Lusail',
'10004', '1987-11-08', 'F', 'Cleaner'),

('28856789012', 'Yousef', 'Omar', 'West Bay Street', 'Doha',
NULL, '1992-06-25', 'M', 'Hall Manager');


-- =====================================================
-- HALL STAFF
-- =====================================================

INSERT INTO Hall_Staff
(Hall_ID, staff_number)
VALUES
(1, 1),
(1, 3),
(2, 2),
(2, 4),
(3, 3),
(4, 4),
(5, 5);


-- =====================================================
-- STUDENT FLAT
-- =====================================================

INSERT INTO Student_Flat
(Flat_number, category, address, number_of_bedrooms)
VALUES
(101, 'M', 'Al Sadd, Doha', 3),
(102, 'F', 'Al Waab, Doha', 4),
(103, 'M', 'West Bay, Doha', 5),
(104, 'F', 'Lusail, Doha', 3),
(105, 'M', 'Al Rayyan, Doha', 4);


-- =====================================================
-- ROOM
-- =====================================================

INSERT INTO Room
(Place_number, Hall_ID, Flat_number, room_number, monthly_rent_rate)
VALUES
(1001, 1, 101, 101, 2500.00),
(1002, 1, 101, 102, 2500.00),
(1003, 2, 102, 201, 2700.00),
(1004, 3, 103, 301, 2400.00),
(1005, 4, 104, 401, 2800.00),
(1006, 5, 105, 501, 2600.00);


-- =====================================================
-- LEASE
-- =====================================================

INSERT INTO Lease
(Lease_number, Student_ID, Place_number, academic_year,
duration_semesters, entry_date, due_date)
VALUES
(5001, 1, 1001, '2026-2027', 3, '2026-09-01', '2027-05-31'),
(5002, 2, 1003, '2026-2027', 2, '2026-09-01', '2027-01-31'),
(5003, 5, 1004, '2026-2027', 1, '2026-09-01', '2026-12-31'),
(5004, 1, 1002, '2027-2028', 3, '2027-09-01', '2028-05-31'),
(5005, 2, 1005, '2027-2028', 2, '2027-09-01', '2028-01-31');


-- =====================================================
-- INVOICE
-- =====================================================

INSERT INTO Invoice
(invoice_number, Lease_number, semester, amount_due, due_date)
VALUES
(9001, 5001, 'Fall 2026', 7500.00, '2026-09-15'),
(9002, 5002, 'Fall 2026', 8100.00, '2026-09-15'),
(9003, 5003, 'Fall 2026', 7200.00, '2026-09-15'),
(9004, 5004, 'Fall 2027', 7500.00, '2027-09-15'),
(9005, 5005, 'Fall 2027', 8400.00, '2027-09-15');


-- =====================================================
-- INVOICE REMINDER
-- =====================================================

INSERT INTO Invoice_Reminder
(reminder_number, invoice_number, sent_date)
VALUES
(1, 9002, '2026-09-20'),
(2, 9003, '2026-09-22'),
(3, 9002, '2026-09-30'),
(4, 9004, '2027-09-20'),
(5, 9005, '2027-09-25');


-- =====================================================
-- PAYMENT
-- =====================================================

INSERT INTO Payment
(Payment_ID, invoice_number, payment_date, method_of_payment)
VALUES
(1, 9001, '2026-09-10', 'Visa'),
(2, 9003, '2026-09-25', 'Cash'),
(3, 9004, '2027-09-10', 'Bank Transfer'),
(4, 9005, '2027-09-18', 'Visa'),
(5, 9001, NULL, NULL);


-- =====================================================
-- INSPECTION
-- =====================================================

INSERT INTO Inspection
(inspection_ID, Flat_number, staff_number, inspection_date,
satisfactory_condition, additional_comments)
VALUES
(1, 101, 1, '2026-09-10', 'Y', NULL),
(2, 102, 2, '2026-09-12', 'N', 'Kitchen requires cleaning'),
(3, 103, 3, '2026-09-15', 'Y', 'Property is well maintained'),
(4, 104, 4, '2026-09-18', 'N', 'Damaged furniture needs replacement'),
(5, 105, 5, '2026-09-20', 'Y', NULL);

-- ===================================================
-- (QUERY)
-- ===================================================


-- 1 --

select Student.Student_ID as StudentID, concat(first_name,' ',last_name) as StudentName, Lease.Lease_number as LeaseNo,
academic_year as AcademicYear , duration_semesters as Semesters, entry_date as EntryDate, 
Lease.due_date as LeaveDate, room_number as RoomNo, Hall_of_Residence.name as Residence, monthly_rent_rate as MonthlyRent
from Student
join Lease on Student.Student_ID = Lease.Student_ID
join Room on Lease.Place_number = Room.Place_number
join Hall_of_Residence on Room.Hall_ID = Hall_of_Residence.Hall_ID;

-- 2 --

select Student.Student_ID as StudentID, concat(first_name,' ',last_name) as StudentName, Invoice.invoice_number as InvoiceNo, academic_year as AcademicYear, 
semester as Semester, amount_due as AmountDue, Invoice.due_date as DueDate , datediff('2026-09-20' , Invoice.due_date) as DaysOverdue,
count(Invoice_Reminder.sent_date) as ReminderSent, max(Invoice_Reminder.sent_date) as LastReminder
from Student
join Lease on Lease.Student_ID = Student.Student_ID
join Invoice on Invoice.Lease_number = Lease.Lease_number
left join Invoice_Reminder
    on Invoice_Reminder.invoice_number = Invoice.invoice_number
left join Payment
    on Payment.invoice_number = Invoice.invoice_number
   and Payment.payment_date <= '2026-09-20'where Invoice.due_date < '2026-09-20' and Payment.Payment_ID is null
group by Student.Student_ID, Student.first_name, Student.last_name,
         Invoice.invoice_number, Lease.academic_year, Invoice.semester,
         Invoice.amount_due, Invoice.due_date;

-- 3 --

select Student_Flat.Flat_number as FlatNo, Student_Flat.category as FlatCategory, Student_Flat.address as FlatAddress, inspection_date as InspectionDate, 
concat(Hostel_Staff.first_name,' ',Hostel_Staff.last_name) as InspectedBy, Hostel_Staff.position as InspectorPosition, satisfactory_condition as Satisfactory,
additional_comments as Comments
from Student_Flat
join Inspection on Inspection.Flat_number = Student_Flat.Flat_number
join Hostel_Staff on Hostel_Staff.staff_number = Inspection.staff_number
where Inspection.satisfactory_condition = 'N';

-- 4 --

select Hall_of_Residence.name as HallName, Student.Student_ID as StudentID, concat(Student.first_name,' ',Student.last_name) as StudentName,
Room.room_number as RoomNo, Room.Place_number as PlaceNo, Lease.entry_date as EntryDate, Lease.due_date as LeaveDate
from Student
join Lease on Lease.Student_ID = Student.Student_ID
join Room on Room.Place_number = Lease.Place_number
join Hall_of_Residence on Room.Hall_ID = Hall_of_Residence.Hall_ID
where Hall_of_Residence.name = 'Al Bidda Hall'
and Lease.entry_date <= '2026-09-24' and Lease.due_date >= '2026-09-24';

-- 5 --

select Student_ID as StudentID, concat(first_name, ' ', last_name) as StudentName, gender as Gender, category as Category,
nationality as Nationality, program as ProgramTitle, special_needs as SpecialNeeds, comments as Comments
from Student
where current_status = 'waiting';