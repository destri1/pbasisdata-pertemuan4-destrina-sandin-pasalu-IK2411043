-- =========================================
-- RESET DATABASE
-- =========================================
DROP DATABASE IF EXISTS cek_status_stok;
CREATE DATABASE cek_status_stok;
USE cek_status_stok;

-- =========================================
-- BUAT TABEL
-- =========================================
CREATE TABLE produk (
    id_produk INT AUTO_INCREMENT PRIMARY KEY,
    nama_produk VARCHAR(100),
    stok INT
);

-- =========================================
-- INSERT DATA
-- =========================================
INSERT INTO produk (nama_produk, stok) VALUES
('Laptop', 25),
('Mouse', 3),
('Keyboard', 10),
('Monitor', 0),
('Flashdisk', 6);

-- =========================================
-- PROCEDURE 1: CEK STOK DARI TABEL
-- =========================================
DROP PROCEDURE IF EXISTS cek_stok;

CREATE PROCEDURE cek_stok()
SELECT 
    id_produk,
    nama_produk,
    stok,
    CASE
        WHEN stok = 0 THEN 'Habis'
        WHEN stok BETWEEN 1 AND 5 THEN 'Hampir Habis'
        WHEN stok BETWEEN 6 AND 20 THEN 'Tersedia'
        ELSE 'Stok Aman'
    END AS status_stok
FROM produk;

-- =========================================
-- PROCEDURE 2: CEK STOK DENGAN PARAMETER
-- =========================================
DROP PROCEDURE IF EXISTS cek_status_stok_produk;

CREATE PROCEDURE cek_status_stok_produk(p_stok INT)
SELECT 
    CONCAT('Stok: ', p_stok) AS stok,
    CASE 
        WHEN p_stok = 0 THEN 'Habis'
        WHEN p_stok BETWEEN 1 AND 5 THEN 'Hampir Habis'
        WHEN p_stok BETWEEN 6 AND 20 THEN 'Tersedia'
        ELSE 'Stok Aman'
    END AS status_stok;

-- =========================================
-- PROCEDURE 3: HITUNG BELANJA
-- =========================================
DROP PROCEDURE IF EXISTS hitung_belanja;

CREATE PROCEDURE hitung_belanja(p_total DECIMAL(10,2), p_diskon INT)
SELECT 
    CONCAT('Total Belanja: ', p_total) AS total_belanja,
    CONCAT('Diskon: ', p_diskon, '%') AS diskon,
    CONCAT('Jumlah Diskon: ', (p_total * p_diskon / 100)) AS jumlah_diskon,
    CONCAT('Total Bayar: ', (p_total - (p_total * p_diskon / 100))) AS total_bayar;

-- =========================================
-- PEMANGGILAN (CALL)
-- =========================================

-- 1. Cek stok dari tabel
CALL cek_stok();

-- 2. Cek stok pakai parameter
SET @p0 = 6;
CALL cek_status_stok_produk(@p0);

-- 3. Hitung belanja
SET @total = 70000;
SET @diskon = 10;
CALL hitung_belanja(@total, @diskon);