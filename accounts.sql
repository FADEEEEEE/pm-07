-- Выполнять только от начальной учетной записи администратора MySQL.
-- Перед запуском замените заглушки на свои учебные пароли; файл с паролями не публиковать.
CREATE DATABASE pm07_v01 CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
CREATE DATABASE pm07_v01_restore CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
CREATE USER 'admin'@'%' IDENTIFIED BY 'ADMIN_PASSWORD';
CREATE USER 'app_user'@'%' IDENTIFIED BY 'APP_PASSWORD';
CREATE USER 'readonly'@'%' IDENTIFIED BY 'READ_PASSWORD';
GRANT ALL PRIVILEGES ON pm07_v01.* TO 'admin'@'%';
GRANT ALL PRIVILEGES ON pm07_v01_restore.* TO 'admin'@'%';
GRANT SELECT,INSERT,UPDATE,DELETE ON pm07_v01.* TO 'app_user'@'%';
GRANT SELECT ON pm07_v01.* TO 'readonly'@'%';
SHOW GRANTS FOR 'admin'@'%';
SHOW GRANTS FOR 'app_user'@'%';
SHOW GRANTS FOR 'readonly'@'%';
