<?php
/**
 * db/queries.php
 * Kumpulan fungsi query yang dipakai bareng di peta-tematik.php,
 * statistik.php, dan laporan.php. Semua angka rekap dihitung langsung
 * dari tabel survei_rt tiap kali dipanggil (bukan disimpan statis) —
 * jadi begitu ada data baru masuk lewat panel admin, semua halaman
 * otomatis ikut update.
 */
require_once __DIR__ . '/config.php';

/**
 * Rekap persentase per RW, mirror dari formula COUNTIFS yang dulu
 * dipakai di Excel.
 */
function get_rekap_per_rw() {
    $pdo = get_db();
    $sql = "
        SELECT
          rw,
          COUNT(*) AS jumlah_rt,
          ROUND(SUM(tps_tpa_ada='Ada')/COUNT(*)*100,1) AS tps_tpa,
          ROUND(SUM(jamban_komunal_ada='Ada')/COUNT(*)*100,1) AS jamban,
          ROUND(SUM(genangan_ada='Ada')/COUNT(*)*100,1) AS genangan,
          ROUND(SUM(drainase_tersumbat='Ya')/NULLIF(SUM(drainase_tersumbat IS NOT NULL),0)*100,1) AS tersumbat,
          ROUND(SUM(drainase_rusak_berat='Ada')/NULLIF(SUM(drainase_rusak_berat IS NOT NULL),0)*100,1) AS rusak_berat,
          ROUND(SUM(pengelolaan_limbah_tinja='Disalurkan ke septic tank')/COUNT(*)*100,1) AS limbah_septic,
          ROUND(SUM(pengelolaan_limbah_tinja='Sebagian ke septic tank, sebagian ke lingkungan')/COUNT(*)*100,1) AS limbah_sebagian,
          ROUND(SUM(pengelolaan_limbah_tinja='Banyak yang langsung ke lingkungan/sungai')/COUNT(*)*100,1) AS limbah_lingkungan,
          ROUND(SUM(pengelolaan_limbah_tinja='Tidak diketahui')/COUNT(*)*100,1) AS limbah_tidak_diketahui
        FROM survei_rt
        GROUP BY rw
        ORDER BY rw
    ";
    $stmt = $pdo->query($sql);
    $rows = $stmt->fetchAll();
    // Pastikan semua nilai numerik jadi float/int (PDO kadang balikin string)
    foreach ($rows as &$r) {
        foreach ($r as $k => $v) {
            if ($k !== 'rw' && $k !== 'jumlah_rt') $r[$k] = $v === null ? 0 : (float) $v;
            else $r[$k] = (int) $v;
        }
    }
    return $rows;
}

/**
 * Hitung bounding box batas Kelurahan Ciptomulyo dari file geojson statis.
 * Dipakai buat menyaring titik GPS yang jelas-jelas di luar wilayah
 * (biasanya karena galat GPS device saat survei).
 */
function get_kelurahan_bounds() {
    static $bounds = null;
    if ($bounds !== null) return $bounds;

    $path = __DIR__ . '/../data/rw_boundaries.geojson';
    if (!file_exists($path)) return null;

    $geojson = json_decode(file_get_contents($path), true);
    $minx = $miny = INF; $maxx = $maxy = -INF;

    $walk = function ($coords) use (&$walk, &$minx, &$miny, &$maxx, &$maxy) {
        if (is_numeric($coords[0])) {
            [$x, $y] = $coords;
            if ($x < $minx) $minx = $x; if ($x > $maxx) $maxx = $x;
            if ($y < $miny) $miny = $y; if ($y > $maxy) $maxy = $y;
        } else {
            foreach ($coords as $c) $walk($c);
        }
    };
    foreach ($geojson['features'] as $f) { $walk($f['geometry']['coordinates']); }

    $pad = 0.001;
    $bounds = ['minx' => $minx - $pad, 'miny' => $miny - $pad, 'maxx' => $maxx + $pad, 'maxy' => $maxy + $pad];
    return $bounds;
}

/** Saring titik-titik yang koordinatnya di luar batas kelurahan */
function filter_points_in_bounds($points) {
    $b = get_kelurahan_bounds();
    if ($b === null) return $points; // kalau file boundary tidak ada, jangan filter apa-apa
    return array_values(array_filter($points, function ($p) use ($b) {
        return $p['lon'] >= $b['minx'] && $p['lon'] <= $b['maxx']
            && $p['lat'] >= $b['miny'] && $p['lat'] <= $b['maxy'];
    }));
}

/** Titik lokasi TPS/TPA yang punya koordinat GPS */
function get_tps_points() {
    $pdo = get_db();
    $stmt = $pdo->query("
        SELECT rw, rt, lokasi_tps_lat AS lat, lokasi_tps_lon AS lon
        FROM survei_rt
        WHERE tps_tpa_ada = 'Ada' AND lokasi_tps_lat IS NOT NULL AND lokasi_tps_lon IS NOT NULL
    ");
    $points = $stmt->fetchAll();
    foreach ($points as &$p) { $p['lat'] = (float) $p['lat']; $p['lon'] = (float) $p['lon']; }
    return filter_points_in_bounds($points);
}

/** Titik lokasi drainase rusak berat (bisa lebih dari satu per RT) */
function get_rusak_points() {
    $pdo = get_db();
    $stmt = $pdo->query("
        SELECT s.rw, s.rt, d.urutan_titik AS titik, d.lat, d.lon
        FROM drainase_rusak_titik d
        JOIN survei_rt s ON s.id = d.survei_rt_id
        ORDER BY s.rw, s.rt, d.urutan_titik
    ");
    $points = $stmt->fetchAll();
    foreach ($points as &$p) { $p['lat'] = (float) $p['lat']; $p['lon'] = (float) $p['lon']; }
    return filter_points_in_bounds($points);
}

/** Rata-rata tertimbang (dibobot jumlah RT) untuk satu indikator — dipakai di laporan/statistik */
function weighted_avg($rekap, $key) {
    $totalRT = array_sum(array_column($rekap, 'jumlah_rt'));
    if ($totalRT == 0) return 0;
    $sum = 0;
    foreach ($rekap as $r) { $sum += $r['jumlah_rt'] * ($r[$key] / 100); }
    return round($sum / $totalRT * 100, 1);
}

function find_extreme($rekap, $key, $type = 'max') {
    $best = null;
    foreach ($rekap as $r) {
        if ($best === null) { $best = $r; continue; }
        if ($type === 'max' && $r[$key] > $best[$key]) $best = $r;
        if ($type === 'min' && $r[$key] < $best[$key]) $best = $r;
    }
    return $best;
}

function rw_label($n) { return 'RW ' . str_pad($n, 3, '0', STR_PAD_LEFT); }
