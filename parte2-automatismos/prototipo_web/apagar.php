<?php
require 'db.php';
/** @var mysqli $conn */

$mensagem = "";



if (isset($_GET['aluno_id']) && isset($_GET['data_inicio'])) {


    $id_aluno = $_GET['aluno_id'];
    $data_i = $_GET['data_inicio'];


    $sql_v = "SELECT data_fim FROM estagio WHERE aluno_id = '$id_aluno' AND data_inicio = '$data_i'";
    $check = $conn->query($sql_v);

    if ($check && $linha = $check->fetch_assoc()) {
        $data_f = $linha['data_fim'];
        $hoje = date('Y-m-d');


        if (!empty($data_f) && $data_f != '0000-00-00' && $data_f < $hoje) {
            $mensagem = "<div class='msg-erro'>Erro: Estágio já terminado</div>";
        } else {

            $sql_apagar = "DELETE FROM estagio WHERE aluno_id = '$id_aluno' AND data_inicio = '$data_i'";

            if ($conn->query($sql_apagar) === TRUE) {
                $mensagem = "<div class='msg-sucesso'>Estágio apagado</div>";
            } else {
                $mensagem = "<div class='msg-erro'>Erro: " . $conn->error . "</div>";
            }
        }
    }
}


// MOSTRAR A LISTA


$sql_lista = "SELECT u.nome AS nome_aluno, e.aluno_id, e.estabelecimento_empresa_id, e.data_inicio, e.data_fim 
              FROM estagio e
              JOIN aluno a ON e.aluno_id = a.utilizador_id
              JOIN utilizador u ON a.utilizador_id = u.utilizador_id
              ORDER BY e.data_inicio DESC";

$resultado = $conn->query($sql_lista);
?>

<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <title>Apagar Estágio</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>

        body {
            background-image: linear-gradient(rgba(255, 255, 255, 0.25), rgba(255, 255, 255, 0.25)),url('fundo.jpg');
            background-size: cover;
        }
        .box {
            background: white; width: 1350px; padding: 30px;
            border-radius: 50px ;
            border:3px solid  #479eec ;
            text-align: center;
            margin: 230px;

        }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th { text-align: left; padding: 10px; border-bottom: 2px solid #007bff; color: #555; }
        td { text-align: left; padding: 10px; border-bottom: 1px solid #eee; }

        .msg-erro { background: #ffdddd; color: #a00; padding: 10px; border-radius: 5px; margin-bottom: 15px;}
        .msg-sucesso { background: #ddffdd; color: #0a0; padding: 10px; border-radius: 5px; margin-bottom: 15px;}

        .btn-lixo { color: red; cursor: pointer; border: none; background: none; font-size: 18px; }
        .bloqueado { color: #ccc; cursor: not-allowed; font-size: 18px; }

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
    <h2 style= " color: #479eec;">Apagar Estágios</h2>
    <?php echo $mensagem; ?>

    <table>
        <tr>
            <th>Aluno</th>
            <th>Empresa ID</th>
            <th>Datas</th>
            <th style="text-align:center;">Ação</th>
        </tr>
        <?php
        if ($resultado && $resultado->num_rows > 0):
            $hoje = date('Y-m-d');
            while($row = $resultado->fetch_assoc()):

                $fim = $row['data_fim'];


                $terminado = (!empty($fim) && $fim != '0000-00-00' && $fim < $hoje);
                ?>
                <tr>
                    <td><?php echo $row['nome_aluno']; ?></td>
                    <td><?php echo $row['estabelecimento_empresa_id']; ?></td>
                    <td>
                        Início: <?php echo date('d/m/Y', strtotime($row['data_inicio'])); ?><br>
                        <small style="color: <?php echo $terminado ? 'red' : 'green'; ?>">
                            Fim: <?php echo ($fim && $fim != '0000-00-00') ? date('d/m/Y', strtotime($fim)) : 'Decorrer'; ?>
                        </small>
                    </td>
                    <td style="text-align:center;">
                        <?php if ($terminado): ?>
                            <i class="fas fa-lock bloqueado" title="Bloqueado"></i>
                        <?php else: ?>
                            <a href="apagar.php?aluno_id=<?php echo $row['aluno_id']; ?>&data_inicio=<?php echo $row['data_inicio']; ?>"
                               class="btn-lixo">
                                <i class="fas fa-trash"></i>
                            </a>
                        <?php endif; ?>
                    </td>
                </tr>
            <?php endwhile; endif; ?>
    </table>

    <a href="gestao.php" class="btn-voltar">⬅ Voltar</a>
</div>

</body>
</html>