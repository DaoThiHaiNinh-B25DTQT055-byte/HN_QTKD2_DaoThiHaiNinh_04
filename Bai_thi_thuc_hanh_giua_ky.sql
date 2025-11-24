CREATE DATABASE Hospital_Management;
USE Hospital_Management;

-- 1. Tạo CSDL và các bảng
CREATE TABLE Patients(
 patient_id VARCHAR(10) PRIMARY KEY,
 full_name VARCHAR(100) NOT NULL,
 dob DATE, 
 gender ENUM('Nam', 'Nu'),
 phone_number VARCHAR(15) UNIQUE
);

CREATE TABLE Doctors(
 doctor_id VARCHAR(10) PRIMARY KEY,
 full_name VARCHAR(100) NOT NULL,
 specialization VARCHAR(50),
 years_of_experience INT
);

CREATE TABLE Medical_Records(
 patient_id VARCHAR(10),
 FOREIGN KEY(patient_id) REFERENCES Patients(patient_id),
 doctor_id VARCHAR(10),
 FOREIGN KEY(doctor_id) REFERENCES Doctors(doctor_id),
 exam_date DATE,
 diagnosis VARCHAR(255),
 fee DECIMAL(10,2)
);

-- 2. Thêm dữ liệu
INSERT INTO Patients(patient_id, full_name, dob, gender, phone_number)
VALUES ('BN01', 'Nguyen Van An', '1990-01-01', 'Nam', '0901111111'),
('BN02', 'Tran Thi Binh', '1995-05-05', 'Nu', '0902222222'),
('BN03', 'Le Van Cuong', '1985-08-20', 'Nam', '0903333333'),
('BN04', 'Pham Thi Dung', '2000-12-10', 'Nu', '0904444444'),
('BN05', 'Hoang Van Em', '1998-02-28', 'Nam', '0905555555');

INSERT INTO Doctors(doctor_id, full_name, specialization, years_of_experience)
VALUES ('BS01', 'Dr. House', 'Noi Khoa', 10),
('BS02', 'Dr. Strange', 'Ngoai Khoa', 15),
('BS03', 'Dr. Watson', 'Nhi Khoa', 5);

INSERT INTO Medical_Records(patient_id, doctor_id, exam_date, diagnosis, fee)
VALUES ('BN01', 'BS01', '2023-05-01', 'Viem Hong', 500.00),
('BN01', 'BS02', '2023-05-05', 'Gay Xuong', 1500.00),
('BN02', 'BS01', '2023-06-10', 'Cam Cum', 300.00),
('BN02', 'BS03', '2023-06-12', 'Sot Xuat Huyet', 800.00),
('BN03', 'BS02', '2023-07-01', 'Dau Ruot Thua', 2000.00),
('BN04', 'BS01', '2023-07-05', 'Dau Dau', 400.00),
('BN05', 'BS01', '2023-07-10', 'Roi loan tieu hoa', 450.00);

-- 3. Cập nhật dữ liệu
UPDATE Doctors
SET years_of_experience = 12
WHERE doctor_id = 'BS01';

UPDATE Medical_Records
SET diagnosis = 'Gay Xuong Tay'
WHERE patient_id = 'BN01' AND doctor_id = 'BS02';

DELETE FROM Medical_Records
WHERE patient_id = 'BN05' AND doctor_id = 'BS01';

-- 4. Truy vấn cơ bản
SELECT patient_id, full_name, dob
FROM Patients
WHERE gender = 'Nam';

SELECT doctor_id, full_name, specialization
FROM Doctors
WHERE specialization = 'Noi Khoa';

SELECT patient_id, doctor_id, fee
FROM Medical_Records
WHERE fee > 1000;

SELECT *
FROM Patients
WHERE full_name LIKE '%Thi%';

SELECT *
FROM Medical_Records
ORDER BY fee DESC;

SELECT
MIN(years_of_experience) FROM Doctors
GROUP BY doctor_id;







