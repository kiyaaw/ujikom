<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Halaman Pengaduan Sarana dan Prasarana MUTU</title>
</head>
<body>
    HALAMAN FORM PENGADUAN
<form action="proses-pengaduan.php" method = "POST"> 
    <div>
        <label> Kategori </label> <br>
        <?php
        include 'koneksi.php';
        $query = mysqli_query ($koneksi, "SELECT * FROM kategori");
        ?>
        <select name="nis">
            <?php while ($data = mysqli_fetch_assoc($query)) { ?>
            <option value="<? = $data['nis']; ?>"><?= $data['username']; ?> </option>
            <?php } ?>
        </select><br>
        <label> Lokasi </label> <br>
        <input type="text" name="lokasi"> <br>
        <label> Keterangan </label><br>
        <input type="text" name="ket"><br>

        <button type="submit">KIRIM </button> 
    </div>
</body>
</html>

