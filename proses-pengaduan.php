<?php
session_start()
include 'koneksi.php';

$nis = $_SESSION ['nis'];
$lokasi = $_POST ['lokasi'];
$pilihan = $_POST ['pilihan'];
$ket = $_POST ['ket'];
$tanggal = $_POST ['tanggal'];

mysqli_query ($koneksi, "INSERT INTO `input-aspirasi`(`id-pelaporan`, `nis`, `id-kategori`, `lokasi`, `ket`, `status`, `feedback`, `tanggal`) VALUES (NULL, '$nis', '2', '$lokasi', '$ket', 'proses', NULL, '$tanggal')");

echo "$nis";
echo "$lokasi";
echo "$pilihan";
echo "$ket";
echo "$tanggal";