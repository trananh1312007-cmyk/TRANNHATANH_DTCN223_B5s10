CREATE DATABASE hospital_union;
USE hospital_union;

-- 1. Tạo bảng miền Bắc
CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- 2. Tạo bảng miền Nam
CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- 3. Dữ liệu mẫu (có trùng ID để test)
INSERT INTO Records_North VALUES
(1, 'Nguyen Van A', 'Flu', '2026-04-28'),
(2, 'Tran Thi B', 'Fever', '2026-04-27'),
(3, 'Le Van C', 'Covid', '2026-04-26');

INSERT INTO Records_South VALUES
(1, 'Le Thi D', 'Cold', '2026-04-28'),
(4, 'Pham Van E', 'Allergy', '2026-04-25'),
(5, 'Hoang Thi F', 'Asthma', '2026-04-24');

-- 4. Tạo VIEW tổng hợp
CREATE VIEW National_Record_View AS
SELECT 
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'North' AS Branch_Name
FROM Records_North

UNION ALL

SELECT 
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'South' AS Branch_Name
FROM Records_South;

-- 5. Kiểm tra dữ liệu
SELECT * FROM National_Record_View;