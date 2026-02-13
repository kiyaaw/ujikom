<?php
$nis = $_POST ['nis'];
$nama = $_POST ['nama'];
$kelas = $_POST ['kelas'];
$password = password_hash($_POST ['pass'], PASSWORD_DEFAULT) ;

$koneksi = mysqli_connect ("localhost", "root", "", "ujikom_12rpl2_kiyaa");

mysqli_query ($koneksi, "INSERT INTO `user`(`id`, `username`, `password`, `role`, `nis`, `kelas`) VALUES (NULL, '$nama', '$password', 'siswa', '$nis', '$kelas')");

echo "$nis";
echo "$nama";
echo "$kelas";
echo "$password";