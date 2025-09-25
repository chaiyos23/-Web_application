-- ใช้ร่วมกับ JNDI (ไม่ต้องแก้โค้ด Java)
CREATE DATABASE IF NOT EXISTS srikai CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE srikai;

CREATE TABLE IF NOT EXISTS food3 (
  id INT PRIMARY KEY AUTO_INCREMENT,
  food_name VARCHAR(100) NOT NULL,
  food_type VARCHAR(50),
  nutrient VARCHAR(255),
  hot_level VARCHAR(20),
  price VARCHAR(20)
);
