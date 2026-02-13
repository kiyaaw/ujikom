<?php
$koneksi = mysqli_connect ("localhost", "root", "", "ujikom_12rpl2_kiyaa");

$sql = "select * from `input-aspirasi`";

$query = mysqli_query($koneksi, $sql);

while ($data = mysqli_fetch_array ($query)) { ?>
    <p> Lokasi: <?php echo $data['lokasi']; ?> </p>
    <p> Keterangan: <?php echo $data['ket']; ?> </p>
    <p> Status: <?php echo $data['status']; ?> </p>
    <hr/>
<?php } ?>