<?php
$kategori = $_POST ['kategori'];

$koneksi = mysqli_connect ("localhost", "root", "", "ujikom_12rpl2_kiyaa");

mysqli_query ($koneksi, "DELETE FROM `kategori` WHERE `ket-kategori` = '$kategori'");

echo "data dengan kategori $kategori telah dihapus!";