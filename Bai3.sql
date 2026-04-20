/*
Dữ liệu đầu vào 
- điểm tín nhiệm
- thông tin khoảng cách của khách hàng
*Bẫy điểm âm 
b1 : nhận thồn tin từ hệ thống
b2 : dùng câu lệnh điều kiện , nếu điểm < 0 thì thay thế bằng thông báo ( giá trị không hợp lệ )
*/
drop database session05;
CREATE DATABASE IF NOT EXISTS session05;
USE session05;
CREATE TABLE Drivers (
    Drivers_id INT PRIMARY KEY AUTO_INCREMENT,
    Drivers_name VARCHAR(500) NOT NULL,
    status VARCHAR(50) NOT NULL,
    trust_score INT NOT NULL CHECK (trust_score BETWEEN 0 AND 100),
    distance_km FLOAT NOT NULL
);

INSERT INTO Drivers (Drivers_name, status, trust_score, distance_km) VALUES
    ('Tài xế A', 'AVAILABLE', 85, 1.5),
    ('Tài xế B', 'AVAILABLE', 95, 1.5), 
    ('Tài xế C', 'LOCKED', 99, 0.5),   
    ('Tài xế D', 'AVAILABLE', 75, 0.8),
    ('Tài xế E', 'AVAILABLE', 90, 2.0);

SELECT Drivers_name, status, trust_score, distance_km 
FROM Drivers
WHERE 
    status = 'AVAILABLE' 
    AND trust_score >= 80
ORDER BY 
    distance_km ASC,    
    trust_score DESC;   



