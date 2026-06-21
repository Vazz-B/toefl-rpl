-- ============================================================
-- DATA DUMMY: Pendaftaran, Pembayaran, & Hasil Tes
-- Jalankan SQL ini di HeidiSQL/phpMyAdmin
-- ============================================================

-- Hapus data lama (opsional, hati-hati!)
DELETE FROM hasil_tes;
DELETE FROM pembayaran;
DELETE FROM notifikasi WHERE id > 22;
DELETE FROM pendaftaran WHERE id > 13;

-- ============================================================
-- JADWAL 4 (7 Jun 2026, 07:00-10:00, FULL 20/20, status: selesai + ada nilai)
-- User 7 sudah terdaftar (id=13), tambah 19 lagi
-- ============================================================

-- Update jadwal 4 jadi selesai (karena full + sudah tes)
UPDATE jadwal_tes SET status = 'selesai' WHERE id = 4;

-- Update pendaftaran yang sudah ada (user 7) jadi completed
UPDATE pendaftaran SET status = 'completed' WHERE id = 13;

-- Tambah 19 pendaftaran lagi untuk jadwal 4 (user 2-6, 8-9, 10-22)
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(2,  4, 'TOEFL-20260607-002', 'completed'),
(3,  4, 'TOEFL-20260607-003', 'completed'),
(4,  4, 'TOEFL-20260607-004', 'completed'),
(5,  4, 'TOEFL-20260607-005', 'completed'),
(6,  4, 'TOEFL-20260607-006', 'completed'),
(8,  4, 'TOEFL-20260607-007', 'completed'),
(9,  4, 'TOEFL-20260607-008', 'completed'),
(10, 4, 'TOEFL-20260607-009', 'completed'),
(11, 4, 'TOEFL-20260607-010', 'completed'),
(12, 4, 'TOEFL-20260607-011', 'completed'),
(13, 4, 'TOEFL-20260607-012', 'completed'),
(14, 4, 'TOEFL-20260607-013', 'completed'),
(15, 4, 'TOEFL-20260607-014', 'completed'),
(16, 4, 'TOEFL-20260607-015', 'completed'),
(17, 4, 'TOEFL-20260607-016', 'completed'),
(18, 4, 'TOEFL-20260607-017', 'completed'),
(19, 4, 'TOEFL-20260607-018', 'completed'),
(20, 4, 'TOEFL-20260607-019', 'completed'),
(21, 4, 'TOEFL-20260607-020', 'completed');

-- Pembayaran untuk jadwal 4 (semua approved)
-- Pendaftaran id 13 sudah punya pembayaran, update saja
UPDATE pembayaran SET status = 'approved' WHERE pendaftaran_id = 13;

-- Ambil ID pendaftaran baru (mulai dari 14)
INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi) VALUES
(14, 'bukti_dummy_002.jpeg', 10000.00, 'approved', NOW()),
(15, 'bukti_dummy_003.jpeg', 10000.00, 'approved', NOW()),
(16, 'bukti_dummy_004.jpeg', 10000.00, 'approved', NOW()),
(17, 'bukti_dummy_005.jpeg', 10000.00, 'approved', NOW()),
(18, 'bukti_dummy_006.jpeg', 10000.00, 'approved', NOW()),
(19, 'bukti_dummy_007.jpeg', 10000.00, 'approved', NOW()),
(20, 'bukti_dummy_008.jpeg', 10000.00, 'approved', NOW()),
(21, 'bukti_dummy_009.jpeg', 10000.00, 'approved', NOW()),
(22, 'bukti_dummy_010.jpeg', 10000.00, 'approved', NOW()),
(23, 'bukti_dummy_011.jpeg', 10000.00, 'approved', NOW()),
(24, 'bukti_dummy_012.jpeg', 10000.00, 'approved', NOW()),
(25, 'bukti_dummy_013.jpeg', 10000.00, 'approved', NOW()),
(26, 'bukti_dummy_014.jpeg', 10000.00, 'approved', NOW()),
(27, 'bukti_dummy_015.jpeg', 10000.00, 'approved', NOW()),
(28, 'bukti_dummy_016.jpeg', 10000.00, 'approved', NOW()),
(29, 'bukti_dummy_017.jpeg', 10000.00, 'approved', NOW()),
(30, 'bukti_dummy_018.jpeg', 10000.00, 'approved', NOW()),
(31, 'bukti_dummy_019.jpeg', 10000.00, 'approved', NOW()),
(32, 'bukti_dummy_020.jpeg', 10000.00, 'approved', NOW());

-- Hasil tes untuk jadwal 4 (semua 20 peserta punya nilai)
-- Skor TOEFL: Listening (31-68), Structure (31-68), Reading (31-67), Total = (L+S+R)*10/3
INSERT INTO hasil_tes (pendaftaran_id, skor_listening, skor_structure, skor_reading, total_skor) VALUES
(13, 52, 48, 55, 517),  -- Teo Setiawan
(14, 45, 42, 48, 450),  -- Moch Zibyan Kadada
(15, 58, 55, 60, 577),  -- Dien Latif Asyari
(16, 50, 46, 52, 493),  -- Badruz Zaman Ash Sholih
(17, 42, 38, 44, 413),  -- Denisa Triana Putri
(18, 55, 52, 57, 547),  -- Nabiilah Rizqi Amalia
(19, 48, 45, 50, 477),  -- Kris Enstein
(20, 60, 58, 62, 600),  -- Budi Setiawan
(21, 44, 40, 46, 433),  -- Ahmad Fauzi Rahman
(22, 53, 50, 55, 527),  -- Siti Nurhaliza Putri
(23, 47, 43, 49, 463),  -- Rafi Aditya Pratama
(24, 56, 53, 58, 557),  -- Maya Anggraini Dewi
(25, 41, 37, 43, 403),  -- Farhan Maulana Akbar
(26, 62, 60, 64, 620),  -- Lina Marlina Sari
(27, 49, 46, 51, 487),  -- Budi Santoso Wijaya
(28, 54, 51, 56, 537),  -- Anisa Rahma Wati
(29, 43, 39, 45, 423),  -- Rizky Maulana Putra
(30, 57, 54, 59, 567),  -- Dewi Safitri Handayani
(31, 46, 42, 48, 453),  -- Irfan Hakim Nugroho
(32, 51, 48, 53, 507);  -- Putri Ayu Lestari

-- ============================================================
-- JADWAL 11 (7 Jun 2026, 11:00-14:00, 15/20, verified)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(22, 11, 'TOEFL-20260607S-001', 'verified'),
(23, 11, 'TOEFL-20260607S-002', 'verified'),
(24, 11, 'TOEFL-20260607S-003', 'verified'),
(25, 11, 'TOEFL-20260607S-004', 'verified'),
(26, 11, 'TOEFL-20260607S-005', 'verified'),
(27, 11, 'TOEFL-20260607S-006', 'verified'),
(28, 11, 'TOEFL-20260607S-007', 'verified'),
(29, 11, 'TOEFL-20260607S-008', 'verified'),
(2,  11, 'TOEFL-20260607S-009', 'verified'),
(3,  11, 'TOEFL-20260607S-010', 'verified'),
(4,  11, 'TOEFL-20260607S-011', 'verified'),
(5,  11, 'TOEFL-20260607S-012', 'verified'),
(6,  11, 'TOEFL-20260607S-013', 'verified'),
(10, 11, 'TOEFL-20260607S-014', 'verified'),
(11, 11, 'TOEFL-20260607S-015', 'verified');

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_siang_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 11;

-- ============================================================
-- JADWAL 12 (8 Jun 2026, 07:00-10:00, 10/20, campur status)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(12, 12, 'TOEFL-20260608-001', 'verified'),
(13, 12, 'TOEFL-20260608-002', 'verified'),
(14, 12, 'TOEFL-20260608-003', 'verified'),
(15, 12, 'TOEFL-20260608-004', 'verified'),
(16, 12, 'TOEFL-20260608-005', 'verified'),
(17, 12, 'TOEFL-20260608-006', 'pending'),
(18, 12, 'TOEFL-20260608-007', 'pending'),
(19, 12, 'TOEFL-20260608-008', 'pending'),
(20, 12, 'TOEFL-20260608-009', 'verified'),
(21, 12, 'TOEFL-20260608-010', 'verified');

-- Pembayaran untuk yang verified di jadwal 12
INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_j12_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 12 AND status = 'verified';

-- Pembayaran pending untuk yang masih pending di jadwal 12
INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status)
SELECT id, CONCAT('bukti_j12_pending_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'pending'
FROM pendaftaran WHERE jadwal_id = 12 AND status = 'pending';

SELECT 'Done! Data dummy berhasil diinsert.' AS status;

-- ============================================================
-- JADWAL 13 (8 Jun 2026, 11:00-14:00, 5/20)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(2,  13, 'TOEFL-20260608S-001', 'verified'),
(8,  13, 'TOEFL-20260608S-002', 'verified'),
(14, 13, 'TOEFL-20260608S-003', 'verified'),
(22, 13, 'TOEFL-20260608S-004', 'pending'),
(28, 13, 'TOEFL-20260608S-005', 'pending');

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_j13_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 13 AND status = 'verified';

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status)
SELECT id, CONCAT('bukti_j13p_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'pending'
FROM pendaftaran WHERE jadwal_id = 13 AND status = 'pending';

-- ============================================================
-- JADWAL 14 (9 Jun 2026, 07:00-10:00, 5/20)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(3,  14, 'TOEFL-20260609-001', 'verified'),
(9,  14, 'TOEFL-20260609-002', 'verified'),
(15, 14, 'TOEFL-20260609-003', 'pending'),
(23, 14, 'TOEFL-20260609-004', 'verified'),
(29, 14, 'TOEFL-20260609-005', 'pending');

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_j14_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 14 AND status = 'verified';

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status)
SELECT id, CONCAT('bukti_j14p_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'pending'
FROM pendaftaran WHERE jadwal_id = 14 AND status = 'pending';

-- ============================================================
-- JADWAL 15 (9 Jun 2026, 11:00-14:00, 5/20)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(4,  15, 'TOEFL-20260609S-001', 'verified'),
(10, 15, 'TOEFL-20260609S-002', 'verified'),
(16, 15, 'TOEFL-20260609S-003', 'verified'),
(24, 15, 'TOEFL-20260609S-004', 'verified'),
(25, 15, 'TOEFL-20260609S-005', 'pending');

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_j15_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 15 AND status = 'verified';

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status)
SELECT id, CONCAT('bukti_j15p_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'pending'
FROM pendaftaran WHERE jadwal_id = 15 AND status = 'pending';

-- ============================================================
-- JADWAL 16 (10 Jun 2026, 07:00-10:00, 5/20)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(5,  16, 'TOEFL-20260610-001', 'verified'),
(11, 16, 'TOEFL-20260610-002', 'verified'),
(17, 16, 'TOEFL-20260610-003', 'pending'),
(26, 16, 'TOEFL-20260610-004', 'verified'),
(27, 16, 'TOEFL-20260610-005', 'pending');

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_j16_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 16 AND status = 'verified';

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status)
SELECT id, CONCAT('bukti_j16p_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'pending'
FROM pendaftaran WHERE jadwal_id = 16 AND status = 'pending';

-- ============================================================
-- JADWAL 17 (10 Jun 2026, 11:00-14:00, 5/20)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(6,  17, 'TOEFL-20260610S-001', 'verified'),
(12, 17, 'TOEFL-20260610S-002', 'verified'),
(18, 17, 'TOEFL-20260610S-003', 'verified'),
(19, 17, 'TOEFL-20260610S-004', 'pending'),
(20, 17, 'TOEFL-20260610S-005', 'verified');

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_j17_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 17 AND status = 'verified';

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status)
SELECT id, CONCAT('bukti_j17p_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'pending'
FROM pendaftaran WHERE jadwal_id = 17 AND status = 'pending';

-- ============================================================
-- JADWAL 18 (11 Jun 2026, 07:00-10:00, 5/20)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(7,  18, 'TOEFL-20260611-001', 'verified'),
(13, 18, 'TOEFL-20260611-002', 'verified'),
(21, 18, 'TOEFL-20260611-003', 'pending'),
(22, 18, 'TOEFL-20260611-004', 'verified'),
(23, 18, 'TOEFL-20260611-005', 'pending');

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_j18_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 18 AND status = 'verified';

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status)
SELECT id, CONCAT('bukti_j18p_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'pending'
FROM pendaftaran WHERE jadwal_id = 18 AND status = 'pending';

-- ============================================================
-- JADWAL 19 (11 Jun 2026, 11:00-14:00, 5/20)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(8,  19, 'TOEFL-20260611S-001', 'verified'),
(14, 19, 'TOEFL-20260611S-002', 'verified'),
(24, 19, 'TOEFL-20260611S-003', 'verified'),
(25, 19, 'TOEFL-20260611S-004', 'pending'),
(26, 19, 'TOEFL-20260611S-005', 'verified');

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_j19_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 19 AND status = 'verified';

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status)
SELECT id, CONCAT('bukti_j19p_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'pending'
FROM pendaftaran WHERE jadwal_id = 19 AND status = 'pending';

-- ============================================================
-- JADWAL 20 (12 Jun 2026, 07:00-10:00, 5/20)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(9,  20, 'TOEFL-20260612-001', 'verified'),
(15, 20, 'TOEFL-20260612-002', 'verified'),
(27, 20, 'TOEFL-20260612-003', 'pending'),
(28, 20, 'TOEFL-20260612-004', 'verified'),
(29, 20, 'TOEFL-20260612-005', 'pending');

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_j20_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 20 AND status = 'verified';

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status)
SELECT id, CONCAT('bukti_j20p_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'pending'
FROM pendaftaran WHERE jadwal_id = 20 AND status = 'pending';

-- ============================================================
-- JADWAL 21 (12 Jun 2026, 11:00-14:00, 5/20)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(2,  21, 'TOEFL-20260612S-001', 'verified'),
(10, 21, 'TOEFL-20260612S-002', 'verified'),
(16, 21, 'TOEFL-20260612S-003', 'verified'),
(17, 21, 'TOEFL-20260612S-004', 'verified'),
(18, 21, 'TOEFL-20260612S-005', 'pending');

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_j21_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 21 AND status = 'verified';

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status)
SELECT id, CONCAT('bukti_j21p_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'pending'
FROM pendaftaran WHERE jadwal_id = 21 AND status = 'pending';

-- ============================================================
-- JADWAL 22 (13 Jun 2026, 07:00-10:00, 5/20)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(3,  22, 'TOEFL-20260613-001', 'verified'),
(11, 22, 'TOEFL-20260613-002', 'pending'),
(19, 22, 'TOEFL-20260613-003', 'verified'),
(20, 22, 'TOEFL-20260613-004', 'verified'),
(21, 22, 'TOEFL-20260613-005', 'pending');

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_j22_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 22 AND status = 'verified';

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status)
SELECT id, CONCAT('bukti_j22p_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'pending'
FROM pendaftaran WHERE jadwal_id = 22 AND status = 'pending';

-- ============================================================
-- JADWAL 23 (13 Jun 2026, 11:00-14:00, 5/20)
-- ============================================================
INSERT INTO pendaftaran (user_id, jadwal_id, nomor_peserta, status) VALUES
(4,  23, 'TOEFL-20260613S-001', 'verified'),
(12, 23, 'TOEFL-20260613S-002', 'verified'),
(13, 23, 'TOEFL-20260613S-003', 'pending'),
(14, 23, 'TOEFL-20260613S-004', 'verified'),
(29, 23, 'TOEFL-20260613S-005', 'verified');

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status, tgl_verifikasi)
SELECT id, CONCAT('bukti_j23_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'approved', NOW()
FROM pendaftaran WHERE jadwal_id = 23 AND status = 'verified';

INSERT INTO pembayaran (pendaftaran_id, bukti_file, jumlah, status)
SELECT id, CONCAT('bukti_j23p_', LPAD(ROW_NUMBER() OVER(), 3, '0'), '.jpeg'), 10000.00, 'pending'
FROM pendaftaran WHERE jadwal_id = 23 AND status = 'pending';

SELECT 'Done! Semua data dummy berhasil diinsert.' AS status;
