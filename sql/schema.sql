-- Minimal MySQL schema for SafeWisdom.
-- Reconstructed from the queries in Final/LoginForm.cs and Final/RegisterForm.cs
-- (the original setup script is not in this repository). Not tested against a MySQL server.

CREATE DATABASE IF NOT EXISTS myweb CHARACTER SET utf8mb4;
USE myweb;

CREATE TABLE IF NOT EXISTS `user` (
  id       INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50)  NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  email    VARCHAR(100) NOT NULL UNIQUE
);
