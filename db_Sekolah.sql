CREATE DATABASE db_sekolah_sederhana;
USE db_sekolah_sederhana;

-- Tabel siswa
CREATE TABLE siswa (
    id_siswa INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(50),
    kelas VARCHAR(10)
);

-- Tabel guru
CREATE TABLE guru (
    id_guru INT AUTO_INCREMENT PRIMARY KEY,
    nama_guru VARCHAR(50),
    mapel VARCHAR(30)
);

-- Tabel nilai
CREATE TABLE nilai (
    id_nilai INT AUTO_INCREMENT PRIMARY KEY,
    id_siswa INT,
    id_guru INT,
    nilai INT,
    FOREIGN KEY (id_siswa) REFERENCES siswa(id_siswa),
    FOREIGN KEY (id_guru) REFERENCES guru(id_guru)
);

-- Isi data siswa (15)
INSERT INTO siswa (nama, kelas) VALUES
('Andi', '10A'),
('Budi', '10B'),
('Citra', '10C'),
('Dewi', '11A'),
('Eka', '11B'),
('Fajar', '11C'),
('Gita', '12A'),
('Hadi', '12B'),
('Indah', '12C'),
('Joko', '10A'),
('Kiki', '10B'),
('Lina', '10C'),
('Maya', '11A'),
('Nina', '11B'),
('Oscar', '12A');

-- Isi data guru (15)
INSERT INTO guru (nama_guru, mapel) VALUES
('Ahmad', 'Matematika'),
('Sari', 'Bahasa Indonesia'),
('Joko', 'Bahasa Inggris'),
('Wati', 'Biologi'),
('Budi', 'Fisika'),
('Dewi', 'Kimia'),
('Fajar', 'Ekonomi'),
('Indah', 'Sosiologi'),
('Guntur', 'Sejarah'),
('Rina', 'Geografi'),
('Rudi', 'Penjas'),
('Tini', 'Agama'),
('Agus', 'Informatika'),
('Lilis', 'Seni Budaya'),
('Doni', 'PKN');

-- Isi data nilai (15)
INSERT INTO nilai (id_siswa, id_guru, nilai) VALUES
(1, 1, 85),
(2, 2, 90),
(3, 3, 88),
(4, 4, 92),
(5, 5, 80),
(6, 6, 75),
(7, 7, 89),
(8, 8, 94),
(9, 9, 85),
(10, 10, 87),
(11, 11, 91),
(12, 12, 76),
(13, 13, 83),
(14, 14, 88),
(15, 15, 95);
