<?php
/**
 * admin/includes/admin_header.php
 * Set $admin_title sebelum include file ini.
 */
if (!isset($admin_title)) { $admin_title = 'Panel Admin'; }
?>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><?php echo htmlspecialchars($admin_title); ?> — Panel Admin</title>
<link rel="stylesheet" href="admin.css">
</head>
<body>
<div class="admin-nav">
  <div class="brand">🛠️ Panel Admin — Data Sanitasi Ciptomulyo</div>
  <div class="spacer"></div>
  <a href="../peta-tematik.php" target="_blank">Lihat Website &rarr;</a>
  <span class="user">👤 <?php echo htmlspecialchars($_SESSION['admin_username'] ?? ''); ?></span>
  <a href="logout.php">Keluar</a>
</div>
<div class="admin-wrap">
