-- 1. Tạo cấu trúc bảng và dữ liệu mẫu
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);

INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hong Van', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cuong', 25, 103, 'Negative', 'None');

-- 2. Tạo View bảo mật (chỉ hiển thị các cột an toàn)
CREATE VIEW Reception_Patient_View AS
SELECT Patient_ID, Full_Name, Age, Room_Number
FROM Patients
WITH CHECK OPTION;

-- 3. Kiểm tra SELECT qua View
SELECT * FROM Reception_Patient_View;

-- 4. Cập nhật tuổi hợp lệ (> 0) → thành công
UPDATE Reception_Patient_View SET Age = 35 WHERE Patient_ID = 1;

-- 5. Cập nhật tuổi không hợp lệ (< 0) → bị chặn
UPDATE Reception_Patient_View SET Age = -5 WHERE Patient_ID = 1;