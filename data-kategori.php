<?php
$kategori = $_POST ['kategori'];

$koneksi = mysqli_connect ("localhost", "root", "", "ujikom_12rpl2_kiyaa");

mysqli_query ($koneksi, "INSERT INTO `kategori`(`ket-kategori`) VALUES ('$kategori')");


echo "$kategori";