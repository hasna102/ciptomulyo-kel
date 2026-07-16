<?php
$page_title  = "Beranda";
$active_menu = "beranda";
include 'includes/header.php';
?>


<div class="hero">
  <img src="assets/img/tugu-malang.webp" alt="Tugu Malang">
  <div class="hero-overlay">
    <h1>Selamat Datang di Kelurahan Ciptomulyo
    </h1>
    <p>
      Website ini menyajikan data dan peta tematik kondisi sanitasi yang mencakup kondisi genangan air, saluran drainase,
      pengelolaan limbah tinja, jamban komunal, dan lokasi TPS/TPA per RW.
    </p>
  </div>
</div>

<div class="services-section">
  <h2>Jelajahi Layanan Kami</h2>
  <p class="subtitle">Akses cepat ke semua fitur utama Kelurahan Ciptomulyo.</p>
  <div class="services-grid">
    <a href="peta-tematik.php" class="service-card">
      <div class="service-icon map">🗺️</div>
      <div class="service-title">Peta Tematik</div>
      <p class="service-desc">Visualisasi sebaran kondisi sanitasi secara detail per RW.</p>
      <div class="service-arrow">→</div>
    </a>
    <a href="statistik.php" class="service-card">
      <div class="service-icon stat">📊</div>
      <div class="service-title">Statistik</div>
      <p class="service-desc">Visualisasi data sanitasi berdasarkan indikator dan wilayah.</p>
      <div class="service-arrow">→</div>
    </a>
    <a href="laporan.php" class="service-card">
      <div class="service-icon report">📄</div>
      <div class="service-title">Laporan</div>
      <p class="service-desc">Lihat dan unduh laporan kondisi sanitasi kelurahan.</p>
      <div class="service-arrow">→</div>
    </a>
  </div>
</div>

<?php include 'includes/footer.php'; ?>
