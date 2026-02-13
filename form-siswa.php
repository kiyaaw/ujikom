<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    HALAMAN DATA SISWA
    <form action="data-siswa.php" method="POST">
      <div>
        <label for=""> NIS :</label> <br>
        <input type="text" name= "nis"/>
      </div>
      <div>
      <label for=""> Nama : </label> <br>
        <input type="text" name= "nama"/>
      </div>
      <div>
      <label for=""> Kelas : </label> <br>
        <textarea name="kelas"></textarea>
      </div>

      <label for=""> password : </label> <br>
        <textarea name="pass"></textarea>
      </div>
      <button style0>KIRIM</button>
    </form>
</body>
</html>