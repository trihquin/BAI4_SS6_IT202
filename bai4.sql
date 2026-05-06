create database bai4_ss6;
use bai4_ss6;

CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY AUTO_INCREMENT,
    HotelID INT,
    total_price DECIMAL(10,0),
    status ENUM ('COMPLETED', 'CANCELLED', 'WAITING')
);


INSERT INTO Bookings (HotelID, total_price, status) 
VALUES
(1, 4000000, 'COMPLETED'),
(1, 4200000, 'COMPLETED'),
(1, 3800000, 'COMPLETED'),
(1, 4500000, 'COMPLETED'),
(1, 4100000, 'COMPLETED'),
(1, 4300000, 'COMPLETED'),
(1, 4700000, 'COMPLETED'),
(1, 3900000, 'COMPLETED'),
(1, 4600000, 'COMPLETED'),
(1, 4400000, 'COMPLETED'),
(1, 4000000, 'COMPLETED'),
(1, 4200000, 'COMPLETED'),
(1, 3800000, 'COMPLETED'),
(1, 4500000, 'COMPLETED'),
(1, 4100000, 'COMPLETED'),
(1, 4300000, 'COMPLETED'),
(1, 4700000, 'COMPLETED'),
(1, 3900000, 'COMPLETED'),
(1, 4600000, 'COMPLETED'),
(1, 4400000, 'COMPLETED'),
(1, 4000000, 'COMPLETED'),
(1, 4200000, 'COMPLETED'),
(1, 3800000, 'COMPLETED'),
(1, 4500000, 'COMPLETED'),
(1, 4100000, 'COMPLETED'),
(1, 4300000, 'COMPLETED'),
(1, 4700000, 'COMPLETED'),
(1, 3900000, 'COMPLETED'),
(1, 4600000, 'COMPLETED'),
(1, 4400000, 'COMPLETED'),
(1, 4000000, 'COMPLETED'),
(1, 4200000, 'COMPLETED'),
(1, 3800000, 'COMPLETED'),
(1, 4500000, 'COMPLETED'),
(1, 4100000, 'COMPLETED'),
(1, 4300000, 'COMPLETED'),
(1, 4700000, 'COMPLETED'),
(1, 3900000, 'COMPLETED'),
(1, 4600000, 'COMPLETED'),
(1, 4400000, 'COMPLETED'),
(1, 4000000, 'COMPLETED'),
(1, 4200000, 'COMPLETED'),
(1, 3800000, 'COMPLETED'),
(1, 4500000, 'COMPLETED'),
(1, 4100000, 'COMPLETED'),
(1, 2000000, 'WAITING'),
(1, 2500000, 'CANCELLED'),
(1, 2700000, 'WAITING'),
(1, 2600000, 'CANCELLED'),
(1, 2400000, 'WAITING'),
(1, 4500000, 'COMPLETED'),
(1, 4600000, 'COMPLETED'),
(1, 4700000, 'COMPLETED'),
(1, 4800000, 'COMPLETED'),
(1, 4900000, 'COMPLETED'),
(2, 5000000, 'COMPLETED'),
(2, 5200000, 'COMPLETED'),
(2, 4800000, 'COMPLETED'),
(2, 4500000, 'COMPLETED'),
(2, 4700000, 'COMPLETED'),
(2, 4900000, 'COMPLETED'),
(2, 3000000, 'WAITING'),
(2, 2000000, 'CANCELLED'),
(2, 3500000, 'WAITING'),
(2, 2500000, 'CANCELLED'),
(3, 2000000, 'COMPLETED'),
(3, 2200000, 'COMPLETED'),
(3, 1800000, 'COMPLETED'),
(3, 2100000, 'COMPLETED'),
(3, 2300000, 'COMPLETED'),
(3, 1900000, 'COMPLETED'),
(3, 2000000, 'COMPLETED'),
(3, 2200000, 'COMPLETED'),
(3, 2100000, 'COMPLETED'),
(3, 2000000, 'COMPLETED');


-- Hướng tiếp cận 1:  Lọc Trễ - Bad Practice
SELECT HotelID, SUM(status = 'COMPLETED') AS total_completed, 
	AVG( CASE 
			WHEN status = 'COMPLETED' 
            THEN total_price
            END) AS avg_price
FROM Bookings
GROUP BY HotelID
HAVING SUM(status = 'COMPLETED') >= 50 AND AVG(total_price) > 3000000;


-- Hướng tiếp cận 2: Lọc Sớm - Clean Code
SELECT HotelID, COUNT(*) AS total_completed, AVG(total_price) AS avg_price
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY HotelID
HAVING COUNT(*) >= 50 AND AVG(total_price) > 3000000;

-- Bngr so sánh
-- Hướng 1: lọc trễ khiến cho nhóm lọc GROUP BY sẽ bị nặng hơn về dữ liệu, 
-- điều này khiến GROUP BY phải xử lý rất nhiều dữ liệu không cần thiết. 
-- Với dữ liệu lớn, RAM bị tiêu tốn lớn. CPU sẽ phải duyệt toàn bộ và tính toán cho từng nhóm. 
-- Và ở đoạn HAVING, khi này đã lọc xong toàn bộ dữ liệu mà thêm HAVING vào bị lãng phí tài nguyên. 
-- -> và cách này rất dễ bị sai và không ra được kết quả như mong nếu không cẩn thận.alter

-- Hướng 2: lọc sớm
-- lọc sớm giúp GROUP BY giảm bớt dữ liệu, ít RAM và CPU hơn, khi này HAVING sẽ 
-- thực hiện đúng chức năng của nó mà không bị dư thừa. 
-- Tốc độ lọc sẽ nhanh hơn 