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
        <label for="">NIS</label> <br />
        <input type="text" name= "nis" />
    </div>
    <div>
        <label for=""> Tanggal </label> <br />
        <input type="date" name="tanggal" > 
    </div>
     <div>
        <label for="pilihan">Kategori</label> <br />
        <select name="pilihan" id="pilihan">
            <option value="fasilitas-kelas"> Fasilitas Kelas </option>
            <option value="lingkungan"> Lingkungan </option>
            <option value="sanitasi"> Sanitasi </option>
            <option value="lainnya"> Lainnya </option>
        </select>
    </div>

    <div>
        <label for="">Lokasi</label> <br />
        <input type="text" name = "lokasi"/>
    </div>

    <div>
        <label for="">Keterangan</label> <br />
        <textarea name= "ket" ></textarea>
    </div>

    <button style= "background-color: rgb(135, 206, 250);"> KIRIM</button>
    
</body>
</html>

