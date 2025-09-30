-- MySQL 초기 설정 스크립트
-- root 계정으로 실행하세요: mysql -u root -p < setup-mysql.sql

-- 데이터베이스 생성
CREATE DATABASE IF NOT EXISTS transportation_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 사용자 생성 및 권한 부여
CREATE USER IF NOT EXISTS 'testuser'@'localhost' IDENTIFIED BY 'Test1234!';
GRANT ALL PRIVILEGES ON transportation_db.* TO 'testuser'@'localhost';
FLUSH PRIVILEGES;

-- 확인
SHOW DATABASES;
SELECT User, Host FROM mysql.user WHERE User = 'testuser';