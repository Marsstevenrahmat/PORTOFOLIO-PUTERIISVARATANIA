-- =========================================================
-- SKEMA DATABASE OPSIONAL — Portofolio Dinamis
-- Gunakan ini HANYA jika ingin mengelola konten (proyek,
-- sertifikat, timeline) lewat panel admin/PHP, bukan hardcode
-- di HTML. Versi HTML statis yang dibuat TIDAK memerlukan ini.
-- =========================================================

CREATE DATABASE IF NOT EXISTS portofolio_db;
USE portofolio_db;

-- Data diri utama
CREATE TABLE profil (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_lengkap VARCHAR(150) NOT NULL,
    tanggal_lahir DATE,
    alamat TEXT,
    status VARCHAR(100),
    institusi VARCHAR(200),
    email VARCHAR(150),
    whatsapp VARCHAR(30),
    linkedin_url VARCHAR(255),
    github_url VARCHAR(255),
    foto_profil VARCHAR(255)
);

-- Riwayat pendidikan (untuk timeline)
CREATE TABLE pendidikan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    jenjang VARCHAR(50) NOT NULL,          -- SMK / S1 / dst
    nama_institusi VARCHAR(200) NOT NULL,
    jurusan VARCHAR(150),
    tahun_mulai YEAR,
    tahun_selesai YEAR NULL,               -- NULL jika masih berjalan
    deskripsi TEXT,
    urutan INT DEFAULT 0                   -- untuk mengatur posisi di timeline
);

-- Proyek (mendukung fitur filter kategori)
CREATE TABLE proyek (
    id INT AUTO_INCREMENT PRIMARY KEY,
    judul VARCHAR(200) NOT NULL,
    deskripsi TEXT,
    kategori ENUM('smk', 'kampus', 'berjalan') NOT NULL,
    status ENUM('selesai', 'proses') DEFAULT 'selesai',
    tahun YEAR,
    thumbnail VARCHAR(255),
    is_featured BOOLEAN DEFAULT FALSE
);

-- Teknologi/tag per proyek (relasi banyak-ke-banyak)
CREATE TABLE proyek_tag (
    id INT AUTO_INCREMENT PRIMARY KEY,
    proyek_id INT NOT NULL,
    nama_tag VARCHAR(50) NOT NULL,
    FOREIGN KEY (proyek_id) REFERENCES proyek(id) ON DELETE CASCADE
);

-- Sertifikat (untuk galeri)
CREATE TABLE sertifikat (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_sertifikat VARCHAR(200) NOT NULL,
    penyelenggara VARCHAR(200),
    tanggal_mulai DATE,
    tanggal_selesai DATE NULL,
    file_gambar VARCHAR(255)               -- path ke foto dokumentasi
);

-- Organisasi
CREATE TABLE organisasi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_organisasi VARCHAR(200) NOT NULL,
    jabatan VARCHAR(150),
    deskripsi TEXT,
    tahun_mulai YEAR,
    tahun_selesai YEAR NULL
);

-- Kegiatan organisasi (relasi 1-ke-banyak)
CREATE TABLE organisasi_kegiatan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    organisasi_id INT NOT NULL,
    nama_kegiatan VARCHAR(200),
    FOREIGN KEY (organisasi_id) REFERENCES organisasi(id) ON DELETE CASCADE
);

-- Skill dengan persentase (untuk progress bar)
CREATE TABLE skill (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_skill VARCHAR(100) NOT NULL,
    persentase TINYINT UNSIGNED NOT NULL CHECK (persentase BETWEEN 0 AND 100)
);

-- =========================================================
-- Contoh data awal (opsional)
-- =========================================================
INSERT INTO profil (nama_lengkap, tanggal_lahir, alamat, status, institusi, email, whatsapp)
VALUES ('Puteri Isvara Tania', '2004-12-02',
        'Jl. Kelapa Tiga RT 004/RW 003 No.4, Jagakarsa, Jakarta Selatan',
        'Mahasiswa Semester 6', 'Institut Bisnis dan Informatika Kosgoro 1957',
        'putisvra@gmail.com', '085810609295');

INSERT INTO skill (nama_skill, persentase) VALUES
('HTML', 80), ('CSS', 80), ('PHP', 70);
