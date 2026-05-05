CREATE DATABASE bai4_ss10;
USE bai4_ss10;

CREATE TABLE Pharmacy_Inventory (
Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
Drug_Name VARCHAR(255),
Batch_Number VARCHAR(50),
Expiry_Date DATE,
Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES
('Paracetamol', 'B001', '2026-01-01', 100),
('Paracetamol', 'B002', '2025-12-01', 200),
('Aspirin', 'B003', '2025-10-01', 150),
('Paracetamol Extra', 'B004', '2025-09-01', 80);

-- Cách 1: 2 Single Index
CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date ON Pharmacy_Inventory(Expiry_Date);
-- MySQL thường chỉ dùng 1 index chính, không tối ưu khi query có 2 điều kiện

-- Cách 2: Composite Index (TỐI ƯU)
CREATE INDEX idx_drug_expiry 
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

-- Kiểm tra bằng EXPLAIN 
EXPLAIN ANALYZE
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';
-- '-> Filter: (pharmacy_inventory.Expiry_Date < DATE\'2026-01-01\')  (cost=0.65 rows=1.5) (actual time=0.0226..0.0237 rows=1 loops=1)\n    -> Index lookup on Pharmacy_Inventory using idx_drug_name (Drug_Name=\'Paracetamol\')  (cost=0.65 rows=2) (actual time=0.0197..0.0215 rows=2 loops=1)\n'


-- Vấn đề LIKE
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%para%';

-- % ở đầu nên index bị vô hiệu, DB phải quét toàn bộ bảng (Full Scan)

-- Giải pháp
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'para%'