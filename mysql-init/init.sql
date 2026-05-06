-- ./mysql-init/init.sql
CREATE DATABASE IF NOT EXISTS weatherapp;
CREATE USER 'zoz'@'%' IDENTIFIED BY 'my-secret-pw';
GRANT ALL PRIVILEGES ON weatherapp.* TO 'zoz'@'%';
FLUSH PRIVILEGES;
