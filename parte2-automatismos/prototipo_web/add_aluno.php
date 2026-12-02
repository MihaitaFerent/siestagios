<?php
require 'db.php';
/** @var mysqli $conn */

$mensagem = "";


if ($_SERVER["REQUEST_METHOD"] == "POST"){
    //recebe os dados
    $nome = $_POST['nome'];
    $username = $_POST['username'];
    $password = $_POST['password'];
    $turma = $_POST['turma'];
    $numero = $_POST['numero'];
    $obs = $_POST['obs'];

    //inserir na tabela utilizador
    $sql_user = "INSERT INTO utilizador(login,password,nome,tipo) 
                 VALUES('$username','$password','$nome','aluno')";

    if ($conn->query($sql_user)== TRUE){
        $id_user = $conn ->insert_id;

    //inserir na tabela aluno
        $sql_aluno = "INSERT INTO aluno(turma_id,utilizador_id,numero,observacoes)
                      VALUES('$turma','$id_user','$numero','$obs')";

        if ($conn->query($sql_aluno)== TRUE ){
            $mensagem = "<div style='color: green; font-weight: bold;'>Aluno adicionado</div>";
        }else{
            $mensagem = "<div style='color: red; font-weight: bold;'>Erro na tabela aluno</div>";
        }

    }else{
        $mensagem = "<div style='color: red; font-weight: bold;'>Erro na tabela utilizador</div>";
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
            <h2>Adicionar Novo Aluno</h2>
            <?php echo $mensagem; ?>

            <form method="post">
                <label> Nome: </label>
                <input type="text" name="nome" required placeholder="Ex: Cristiano Ronaldo">

                <label> Username: </label>
                <input type="text" name="username" required placeholder="Ex: PapaiCris7">

                <label> Password: </label>
                <input type="password" name="password" required placeholder="********">

                <label> Turma: </label>
                <input type="number" name="turma" required placeholder="Ex: 1">

                <label> Número: </label>
                <input type="number" name="numero" required placeholder="Ex: 1">

                <label> Observações: </label>
                <textarea type="text" name="obs"  placeholder="(Opcional)"></textarea>

                <button type="submit"> Guardar Aluno</button>


            </form>
            <a href="admin.php" class="btn-voltar">⬅ Voltar</a>

        </div>
</body>
</html>















