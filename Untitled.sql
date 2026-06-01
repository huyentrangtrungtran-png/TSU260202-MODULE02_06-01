CREATE DATABASE TSU_PTON_260202;
use TSU_PTON_260202;
CREATE TABLE Passengers(
passenger_id VARCHAR(5) PRIMARY KEY,
Passenger_full_name VARCHAR(100) not null,
Passenger_email VARCHAR(100) not null,
Passenger_phone VARCHAR(15) not null,
Passenger_cccd VARCHAR(20) not null
);
CREATE TABLE Trains (
train_id VARCHAR(5) PRIMARY KEY,
train_name VARCHAR(100) not null,
train_type VARCHAR(10) not null,
total_seats INT not null
);

CREATE TABLE Tickets (
ticket_id VARCHAR(5) PRIMARY KEY,
passenger_id VARCHAR(5) not null,
train_id VARCHAR(5) not null,
departure_date date not null,
seat_number VARCHAR(5) not null,
ticket_price DECIMAL(10,2) not null,
FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
FOREIGN KEY (train_id) REFERENCES Trains(train_id)
);

CREATE TABLE PaymentTransactions (
transaction_id VARCHAR(5) PRIMARY KEY,
ticket_id VARCHAR(5) not null,
payment_method VARCHAR(50) not null,
transaction_date date not null,
amount DECIMAL(10,2) not null ,
FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id)

);
INSERT INTO Passengers 
VALUES('P001', 'Nguyen Van An ', 'an.nguyen@example.com', '0912345678','001234567890'),
('P002', 'Tran Thi Binh', 'binh.tran@example.com', '0923456789','002345678901'),
('P003', 'Le Minh Chau', 'chau.le@example.com', '0934567890','003456789012'),
('P004', 'Pham Quoc Dat', 'dat.pham@example.com', '0945678901','004567890123'),
('P005', 'Vo Thanh Em', 'em.vo@example.com', '0956789012','005678901234');

INSERT INTO Trains 
VALUES('T001', 'Tau Thong Nhat 1', 'SE', '500'),
('T002', 'Tau Thong Nhat 2', 'TN', '450'),
('T003', 'Tau Sai Gon - Hue', 'SE', '400'),
('T004', 'Tau Ha Noi - Lao Cai', 'TN', '350'),
('T005', 'Tau Da Nang Express','SE', '300');

INSERT INTO Tickets 
VALUES('TK001', 'P001', 'T001', '2025-06-10','A01','850000'),
('TK002', 'P002', 'T002', '2025-06-11','B05','650000'),
('TK003', 'P003', 'T003', '2025-06-12','C10','720000'),
('TK004', 'P004', 'T004', '2025-06-13','D12','500000'),
('TK005', 'P005', 'T005', '2025-06-14','E08','900000');

INSERT INTO PaymentTransactions 
VALUES('TR001', 'TK001', 'Credit Card', '2025-06-01','850000'),
('TR002', 'TK002', 'Cash', '2025-06-02','650000'),
('TR003', 'TK003', 'Bank Transfer', '2025-06-03','720000'),
('TR004', 'TK004', 'E-Wallet', '2025-06-04','500000'),
('TR005', 'TK005', 'Credit Card', '2025-06-05','900000');

SET SQL_SAFE_UPDATES = 0;
UPDATE Tickets
SET ticket_price = ticket_price * 0.85
WHERE departure_date < '2025-05-01';
SET SQL_SAFE_UPDATES = 1;

DELETE FROM PaymentTransactions
WHERE payment_method = 'E-Wallet' AND amount < 200000;



SELECT passenger_id,Passenger_full_name,Passenger_email,Passenger_phone
FROM Passengers
ORDER BY Passenger_full_name DESC;

SELECT train_id,train_name,total_seats
FROM Trains
ORDER BY total_seats DESC;

SELECT p.Passenger_full_name,t.train_name,
tk.departure_date,tk.seat_number
from Tickets  tk
join Passengers p
on tk.passenger_id = p.passenger_id
join Trains t
on tk.train_id = t.train_id;

-- cau 7 
SELECT p.Passenger_full_name as ho_ten_KH,
t.train_name as ten_tau,
tk.departure_date as ngay_khoi_hanh,
tk.seat_number as so_ghe
from Tickets tk
join Passengers p on
tk.passenger_id = p.passenger_id join Trains t 
on tk.train_id = t.train_id;

-- cau 8 
select p.passenger_id as ma_kh,
p.Passenger_full_name as ho_ten,
pt.payment_method as phuong_thuc_thanh_toan,
pt.amount as so_tien_thanh_toan
from Passengers p
join Tickets tk on p.passenger_id = tk.passenger_id
join PaymentTransactions pt on tk.ticket_id = pt.ticket_id
order by pt.amount ASC;
-- cau 9
select * 
from Passengers 
order by Passenger_full_name DESC LIMIT 3,3;
-- cau 10
select p.passenger_id,
p.Passenger_full_name,
COUNT(tk.ticket_id) as so_ve_da_dat 
from Passengers p
join Tickets tk
on p.passenger_id = tk.passenger_id
group by p.passenger_id,p.Passenger_full_name
having COUNT(tk.ticket_id) >= 3;
-- cau 11
select t.train_id,
t.train_name,COUNT(tk.ticket_id) as luot_khach_dat_ve
from Trains t
join Tickets tk
on t.train_id = tk.train_id
group by t.train_id,t.train_name
having COUNT(tk.ticket_id) > 10;
-- cau 12
select ppassenger_id,pPassenger_full_name,t.train_id,
sum(pt.amount) as total_amount
from Passengers p
join Tickets tk on p.passenger_id = tk.passenger_id
join Trains t on tk.train_id = t.train_id
join PaymentTransactions pt on tk.ticket_id = pt.ticket_id
group by p.passenger_id, p.Passenger_full_name,t.train_id
having SUM(pt.amount) > 2000000;
-- cau 13
select passenger_id,Passenger_full_name,Passenger_email
from Passengers
where Passenger_full_name LIKE '%Hoàng' 
or Passenger_email LIKE '@gmail.com'
order by Passenger_full_name ASC;

--  cau 14
select *
from Trains 
order by total_seats DESC
LIMIT 5 offset 5;
-- cau 15
 CREATE VIEW vw_UpcomingTrips as
 SELECT p.Passenger_full_name,tr.train_name,tk.ticket_price,
 tk.departure_date
 from Tickets tk
 join Passengers p
 on tk.passenger_id = p.passenger_id
 join Trains tr
 on tk.train_id = tr.train_id
 where tk.departure_date > '2025-06-01';
 -- cau 16
 CREATE VIEW vw_HighvalueTickets as
 SELECT p.Passenger_full_name,tr.train_name,tk.seat_number,
 tk.departure_dateticket_price
 from Tickets tk
 join Passengers p
 on tk.passenger_id = p.passenger_id
 join Trains tr
 on tk.train_id = tr.train_id
 where tk.ticket_price > '500000';
-- Cau 17
DELIMITER $$
CREATE TRIGGER TG_check_ticket_date
BEFORE INSERT ON Tickets
FOR Each ROW
BEGIN
IF NEW.departure_date < CURDATE() THEN 
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Ngay khoi hanh khong hop le';
END IF;
END$$
DELIMITER ; 

-- Cau 18
 DELIMITER $$
CREATE TRIGGER sp_add_passenger(
IN p_full_name VARCHAR(100),
IN p_email VARCHAR(100),
IN p_phone VARCHAR(20),
)
BEGIN
INSERT INTO  Passengers(Passenger_full_name,Passenger_email,Passenger_phone)
VALUES (p_full_name,p_email,p_phone);
END$$
DELIMITER ; 
 
select * from Tickets;
drop table PaymentTransactions;

