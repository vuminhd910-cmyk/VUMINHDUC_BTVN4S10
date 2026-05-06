create database host; 
use host; 

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255) NOT NULL,
    Batch_Number VARCHAR(50) NOT NULL,
    Expiry_Date DATE NOT NULL,
    Quantity INT DEFAULT 0,
    -- Thêm các cột phụ nếu cần (vd: Đơn vị tính, vị trí kho)
    INDEX idx_drug_name (Drug_Name), -- Index đơn
    INDEX idx_expiry (Expiry_Date)   -- Index đơn
); 
-- sử dụng composite index là tối ưu hơn vì 
-- Nếu ta đánh 2 index riêng biệt, hệ thống thường chỉ chọn được một index tốt nhất để sử dụng . Sau đó, nó phải quét  thủ công các bản ghi còn lại dựa trên điều kiện thứ hai.Điều này vẫn gây tốn tài nguyên khi dữ liệu lớn. 
CREATE INDEX idx_drug_expiry ON Pharmacy_Inventory(Drug_Name, Expiry_Date); 
-- sử dụng thêm explain để kiểm chứng hệ thống sẽ sử lý 2 index cùng lúc 
EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Paracetamol' AND Expiry_Date < '2026-12-31'; 