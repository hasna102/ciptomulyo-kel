<?php
/**
 * includes/header.php
 * Dipakai di semua halaman. Set $page_title dan $active_menu SEBELUM include file ini.
 *
 * Contoh pemakaian di halaman lain:
 *   <?php
 *   $page_title  = "Statistik";
 *   $active_menu = "statistik";
 *   include 'includes/header.php';
 *   ?>
 */
if (!isset($page_title))  { $page_title = "Peta Tematik Sanitasi"; }
if (!isset($active_menu)) { $active_menu = ""; }

function nav_active($key, $active_menu) {
    return $key === $active_menu ? 'active' : '';
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><?php echo htmlspecialchars($page_title); ?> — Kelurahan Ciptomulyo</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.css" />
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/leaflet.markercluster/1.5.3/MarkerCluster.css" />
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/leaflet.markercluster/1.5.3/MarkerCluster.Default.css" />
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>

<div class="navbar">
  <div class="brand">
    <div class="badge"><img src="assets/img/logo-kota-malang.png" alt="Logo Kota Malang" onerror="this.replaceWith(Object.assign(document.createElement('span'),{textContent:'CM'}))"></div>
    <div class="titles">
      <div>Pemerintah Kelurahan Ciptomulyo</div>
      <div>Kec. Sukun — Kota Malang</div>
    </div>
  </div>
  <div class="menu">
    <a href="index.php" class="<?php echo nav_active('beranda', $active_menu); ?>">Beranda</a>
    <a href="peta-tematik.php" class="<?php echo nav_active('peta', $active_menu); ?>">Peta Tematik</a>
    <a href="statistik.php" class="<?php echo nav_active('statistik', $active_menu); ?>">Statistik</a>
    <a href="laporan.php" class="<?php echo nav_active('laporan', $active_menu); ?>">Laporan</a>
  </div>
</div>
