
<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <title>Gestão de Estágios</title>
    <style>
        body {
            font-family: Comic Sans, sans-serif;
            margin: 230px;
            text-align: center;
            background-image: linear-gradient(rgba(255, 255, 255, 0.25), rgba(255, 255, 255, 0.25)),url('fundo.jpg');
            background-size: cover;


        }

        h1 { font-size: 50px; color: black; }
        p  { font-size: 30px; color: black; }


        a {
            display: inline-block;
            margin: 15px;
            padding: 30px;
            background-color: #479eec;
            border:2px solid black;
            color: black;
            text-decoration: none;
            border-radius: 20px;
            width: 300px;
            font-size: 23px;
            font-family: Calibri, sans-serif;
        }

    </style>
</head>
<body>

<h1 >Sistema de Gestão de Estágios</h1>
<p >Escolha uma opção:</p>

<a href = "admin.php"> <i class="fa-solid fa-user-tie"></i>   Administrator   <i class="fa-solid fa-user-tie"></i>  </a>
<br>
<a href = "aluno.php"><i class="fa-solid fa-graduation-cap"></i>  Aluno  <i class="fa-solid fa-graduation-cap"></i> </a>
<br>
<a href = "formador.php"> <i class="fa-solid fa-person-chalkboard"></i> Formador <i class="fa-solid fa-person-chalkboard"></i> </a>




</body>
</html>