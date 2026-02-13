<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Masuk ke Halaman Pengaduan Sarana dan Prasarana MUTU</title>
    <style> 
    .box {
       display: flex;
       justify-content: center;
       padding-right: 20px;
       padding-left: 15px;
       padding-top: 200px;
    }

    .kotak2 {
        background-color: white;
        border-radius: 10px;
        box-shadow: 4px 4px 5px rgb(184, 183, 183);
        color: rgb(128, 164, 243);
        text-align: center; 
        display: flex;
        padding-right: 20px;
        padding-left: 15px;
        padding-top: 50px;
        padding-bottom: 50px;
        margin: none;
    }
    </style>
</head>
<body style= "background-color: rgb(219, 238, 255);" >
<div class= "box" >
    <div class= "kotak2" > 
        <h> Halaman login </h2>
        <form action="proses-login.php" method="post" > 
            <div>
                <label for="">Username</label> <br />
                <input type="text" name="username" required>
            </div>
            <div>
                <label for="">Password</label> <br />
                <input type="text" name="password" required>
            </div>
            <br>
            <button type= "submit" name= "login">MASUK</button>
    </div>
</div>
</body>
</html>
