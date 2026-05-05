create table Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(15),
    Age INT,
    Address VARCHAR(255)
);

-- chèn 500.000 dòng dữ liệu mẫu
DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    -- Tắt check log và index tạm thời để nạp dữ liệu nhanh hơn
    SET autocommit = 0; 
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
        -- Commit sau mỗi 10.000 dòng để tránh tràn bộ nhớ
        IF i % 10000 = 0 THEN COMMIT; END IF;
    END WHILE;
    COMMIT;
    SET autocommit = 1;
END //
DELIMITER 

CALL SeedPatients();

SELECT * FROM Patients WHERE Phone = '090450000';

EXPLAIN SELECT * FROM Patients WHERE Phone = '090450000';

-- Tạo Index trên cột Phone
CREATE INDEX idx_phone ON Patients(Phone);

-- Thực hiện lại truy vấn
SELECT * FROM Patients WHERE Phone = '090450000';

-- Phân tích lại
EXPLAIN SELECT * FROM Patients WHERE Phone = '090450000';

-- Đo thời gian chèn 1.000 dòng
SET @start_time = NOW(6);
-- Chèn dữ liệu (giả lập 1000 dòng bằng Procedure hoặc chèn thủ công)
-- (Thực hiện chèn 1000 dòng)
SET @end_time = NOW(6);
SELECT TIMEDIFF(@end_time, @start_time) AS Time_With_Index;

-- Xóa Index
DROP INDEX idx_phone ON Patients;

-- Đo lại thời gian chèn 1.000 dòng
SET @start_time = NOW(6);
-- (Thực hiện chèn 1000 dòng)
SET @end_time = NOW(6);
SELECT TIMEDIFF(@end_time, @start_time) AS Time_Without_Index;