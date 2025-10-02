CREATE DATABASE sekolah;

-- Membuat Tabel siswa
CREATE TABLE siswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(255) NOT NULL,
    umur INT,
    jurusan VARCHAR(100)
);

-- Membuat Tabel nilai
CREATE TABLE nilai (
    id SERIAL PRIMARY KEY,
    siswa_id INT,
    mata_pelajaran VARCHAR(100),
    nilai INT,
    FOREIGN KEY (siswa_id) REFERENCES siswa(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- Insert ke tabel siswa
INSERT INTO siswa (nama, umur, jurusan) VALUES
('Wildan', 16, 'IPA'),
('Arif', 17, 'IPS'),
('Citra', 16, 'IPA'),
('Doni', 18, 'Bahasa'),
('Ridho', 17, 'IPS'),
('Roni', 17, 'IPA'),
('Eka', 17, 'IPA'),
('Setyawan', 17, 'bAHASA'),
('Rudi', 17, 'bAHASA'),
('Marko', 17, 'IPS');

-- Insert ke tabel nilai
INSERT INTO nilai (siswa_id, mata_pelajaran, nilai) VALUES
(1, 'Matematika', 85),
(1, 'Fisika', 88),
(1, 'Kimia', 82),
(2, 'Bahasa Inggris', 90),
(2, 'Sejarah', 85),
(2, 'Geografi', 88),
(3, 'Matematika', 92),
(3, 'Biologi', 90),
(3, 'Fisika', 85),
(4, 'Bahasa Indonesia', 95),
(4, 'Bahasa Inggris', 89),
(4, 'Sastra', 91),
(5, 'Ekonomi', 80),
(5, 'Sosiologi', 84),
(5, 'Sejarah', 87),
(6, 'Fisika', 78),
(6, 'Kimia', 81),
(6, 'Biologi', 80),
(7, 'Biologi', 93),
(7, 'Matematika', 89),
(7, 'Kimia', 90),
(8, 'Antropologi', 85),
(8, 'Bahasa Jerman', 88),
(8, 'Bahasa Indonesia', 91),
(9, 'Sastra Inggris', 86),
(9, 'Bahasa Indonesia', 90),
(9, 'Seni Musik', 84),
(10, 'Ekonomi', 79),
(10, 'Sejarah', 83),
(10, 'Geografi', 85);

-- Tampilkan Semua Siswa
SELECT * FROM siswa;

-- Tampilkan Nama Siswa dari Jurusan IPA
SELECT nama FROM siswa WHERE jurusan = 'IPA';

-- Tampilkan Nilai Rata-rata Tiap Siswa
SELECT s.nama,
    AVG(n.nilai) AS rata_rata_nilai
FROM
    siswa s
JOIN
    nilai n ON s.id = n.siswa_id
GROUP BY
    s.id, s.nama;

-- Update jurusan salah satu siswa
UPDATE siswa
SET jurusan = 'IPS'
WHERE id = 7;

-- Hapus Data Nilai Siswa
DELETE FROM nilai
WHERE siswa_id = 7 AND mata_pelajaran = 'Matematika';