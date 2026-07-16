-- ============================================================
-- Skema database Sanitasi Kelurahan Ciptomulyo
-- Import file ini lewat phpMyAdmin di hosting (InfinityFree dkk)
-- ============================================================

-- Tabel utama: satu baris = satu RT yang disurvei
CREATE TABLE IF NOT EXISTS survei_rt (
  id INT AUTO_INCREMENT PRIMARY KEY,
  rw TINYINT UNSIGNED NOT NULL,
  rt TINYINT UNSIGNED NOT NULL,
  nama_pemberi_informasi VARCHAR(150) NULL,
  jabatan_pemberi_informasi VARCHAR(100) NULL,

  -- Tempat pembuangan sampah
  tps_tpa_ada ENUM('Ada','Tidak Ada') NOT NULL DEFAULT 'Tidak Ada',
  lokasi_tps_lat DECIMAL(10,7) NULL,
  lokasi_tps_lon DECIMAL(10,7) NULL,

  -- Jamban komunal & limbah tinja
  jamban_komunal_ada ENUM('Ada','Tidak Ada') NOT NULL DEFAULT 'Tidak Ada',
  pembersihan_jamban VARCHAR(150) NULL,
  pengelolaan_limbah_tinja ENUM(
    'Disalurkan ke septic tank',
    'Sebagian ke septic tank, sebagian ke lingkungan',
    'Banyak yang langsung ke lingkungan/sungai',
    'Tidak diketahui'
  ) NULL,

  -- Genangan & drainase
  genangan_ada ENUM('Ada','Tidak Ada') NOT NULL DEFAULT 'Tidak Ada',
  tinggi_genangan VARCHAR(50) NULL,
  waktu_surut_keterangan VARCHAR(120) NULL,
  drainase_ada ENUM('Ada','Tidak Ada') NULL,
  drainase_rusak_berat ENUM('Ada','Tidak Ada') NULL,
  drainase_lapor ENUM('Ya','Tidak') NULL,
  laporan_bentuk VARCHAR(150) NULL,
  drainase_tersumbat ENUM('Ya','Tidak') NULL,
  penyebab_sumbatan VARCHAR(255) NULL,
  penyebab_lainnya VARCHAR(255) NULL,
  pembersihan_drainase VARCHAR(150) NULL,

  catatan TEXT NULL,
  submitted_at DATETIME NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  UNIQUE KEY uniq_rw_rt (rw, rt)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Titik-titik drainase rusak berat (satu RT bisa punya beberapa titik, 1-5)
CREATE TABLE IF NOT EXISTS drainase_rusak_titik (
  id INT AUTO_INCREMENT PRIMARY KEY,
  survei_rt_id INT NOT NULL,
  urutan_titik TINYINT UNSIGNED NOT NULL,
  lat DECIMAL(10,7) NOT NULL,
  lon DECIMAL(10,7) NOT NULL,
  dokumentasi_url VARCHAR(500) NULL,
  FOREIGN KEY (survei_rt_id) REFERENCES survei_rt(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Akun admin untuk login ke panel admin (password di-hash, jangan pernah simpan plain text)
CREATE TABLE IF NOT EXISTS admin_users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
