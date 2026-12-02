<?php
require 'db.php';
/** @var mysqli $conn */

$mensagem = "";
//se foi enviado
if ($_SERVER["REQUEST_METHOD"] == "POST"){
    $estab_id = $_POST["estab_id"];
    $emp_id = $_POST["emp_id"];
    $aluno_id = $_POST["aluno_id"];
    $data_i = $_POST["data_i"];
    $formador_id = $_POST["formador_id"];

    $sql = "INSERT INTO estagio (estabelecimento_empresa_id,estabelecimento_id,aluno_id,formador_id,data_inicio)
            VALUES ('$emp_id','$estab_id','$aluno_id','$formador_id','$data_i')";

    if ($conn->query($sql) == TRUE ){
        $mensagem = "<div style='color: green; font-weight: bold;'>Estagio registado</div>";
    }else{
        $mensagem = "<div style='color: green; font-weight: bold;'>Erro ao registar estágio</div>";
    }

}
?>

<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <title>Adicionar Aluno</title>
    <style>
        body {
            font-family: Comic Sans, sans-serif;
            margin: 230px;
            text-align: center;
            background-image: linear-gradient(rgba(255, 255, 255, 0.25), rgba(255, 255, 255, 0.25)),url('fundo.jpg');
            background-size: cover;

        }
        h2{font-size: 20px;
            color: #2c2a2a;
        }

        label{display: block;
            text-align: left;
            margin-top: 10px;
            font-weight: bold;
            color: #2c2a2a;
            font-size: 14px;


        }
        input, textarea{
            width: 100%;
            padding: 6px;
            margin-top: 6px;
            border: 2px solid #61a2ea;
            border-radius: 10px;
            box-sizing: border-box;
        }

        .box {
            display: inline-block;
            background-color: rgba(255, 255, 255, 0.7);
            padding: 10px;
            border-radius: 15px;
            width: 350px;
            text-align: center;
            border: 3px solid #61a2ea;
        }
        button {
            margin-top: 20px;
            width: 100%;
            padding: 10px;
            background-color: #61a2ea;
            color: black;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
        }
        a.btn-voltar {
            display: block;
            margin-top: 10px;
            width: 100%;
            padding: 10px;
            background-color: #61a2ea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 14px;
            box-sizing: border-box;
            cursor: pointer;
        }



    </style>
</head>
<body>

<div class="box">
    <h2>Registar Estágio</h2>
    <?php echo $mensagem; ?>

    <form method="post">
        <label>ID do Estabelecimento: </label>
        <input type="number" name="estab_id" required placeholder="Ex: 1">

        <label> ID da Empresa : </label>
        <input type="number" name="emp_id" required placeholder="Ex: 1">

        <label> ID do Aluno : </label>
        <input type="number" name="aluno_id" required placeholder="Ex: 1">

        <label> ID do Formador: </label>
        <input type="number" name="formador_id" required placeholder="Ex: 1">

        <label> Data Inicial: </label>
        <input type="date" name="data_i" required >

        <button type="submit"> Guardar Registo</button>


    </form>
    <a href="gestao.php" class="btn-voltar">⬅ Voltar</a>

</div>
</body>
</html>



