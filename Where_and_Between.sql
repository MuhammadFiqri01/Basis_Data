/*
=========================================================
   DESKRIPSI:
   Contoh penggunaan WHERE dan BETWEEN
   untuk database db_sekolah_sederhana
=========================================================
*/

USE db_sekolah_sederhana;

-- ======================================================
--                BAGIAN PENGGUNAAN WHERE
-- ======================================================

-- 1. Mencari siswa berdasarkan kelas tertentu
SELECT 
    id_siswa,
    nama,
    kelas
FROM 
    siswa
WHERE 
    kelas = '10A';

-- 2. Mencari guru berdasarkan mata pelajaran tertentu
SELECT 
    id_guru,
    nama_guru,
    mapel
FROM 
    guru
WHERE 
    mapel = 'Matematika';

-- 3. Mencari nilai yang lebih dari 90
SELECT 
    id_nilai,
    id_siswa,
    id_guru,
    nilai
FROM 
    nilai
WHERE 
    nilai > 90;

-- 4. Mencari siswa yang namanya mengandung huruf 'i'
SELECT
    id_siswa,
    nama,
    kelas
FROM
    siswa
WHERE
    nama LIKE '%i%';


-- ======================================================
--               BAGIAN PENGGUNAAN BETWEEN
-- ======================================================

-- 5. Mencari nilai dalam rentang 80 - 90
SELECT 
    id_nilai,
    id_siswa,
    id_guru,
    nilai
FROM 
    nilai
WHERE 
    nilai BETWEEN 80 AND 90;

-- 6. Mencari siswa berdasarkan rentang ID
SELECT 
    id_siswa,
    nama,
    kelas
FROM 
    siswa
WHERE 
    id_siswa BETWEEN 5 AND 10;

-- 7. Mencari guru berdasarkan rentang ID
SELECT
    id_guru,
    nama_guru,
    mapel
FROM
    guru
WHERE
    id_guru BETWEEN 3 AND 7;

-- 8. BETWEEN + ORDER BY pada nilai
SELECT
    id_siswa,
    id_guru,
    nilai
FROM
    nilai
WHERE
    nilai BETWEEN 85 AND 95
ORDER BY
    nilai ASC;
