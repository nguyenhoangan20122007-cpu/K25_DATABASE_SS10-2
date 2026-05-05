DROP TABLE IF EXISTS Patients;

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(15),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL SeedPatients();

SET profiling = 1;

SELECT * FROM Patients WHERE Phone = '090499999';
EXPLAIN SELECT * FROM Patients WHERE Phone = '090499999';

DELIMITER //
CREATE PROCEDURE Insert1000_NoIndex()
BEGIN
    DECLARE j INT DEFAULT 1;
    WHILE j <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES ('New Patient', CONCAT('080', j), 30, 'Hanoi');
        SET j = j + 1;
    END WHILE;
END //
DELIMITER ;

CALL Insert1000_NoIndex();
SHOW PROFILES;

CREATE INDEX idx_phone ON Patients(Phone);

SET profiling = 0;
SET profiling = 1;

SELECT * FROM Patients WHERE Phone = '090499999';
EXPLAIN SELECT * FROM Patients WHERE Phone = '090499999';

DELIMITER //
CREATE PROCEDURE Insert1000_WithIndex()
BEGIN
    DECLARE k INT DEFAULT 1;
    WHILE k <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES ('New Patient Indexed', CONCAT('070', k), 25, 'Da Nang');
        SET k = k + 1;
    END WHILE;
END //
DELIMITER ;

CALL Insert1000_WithIndex();
SHOW PROFILES;