<?php
require 'db.php';

/** @var mysqli $conn */
$mensagem = "";


$ramo = $_GET['ramo'] ?? '';
$local = $_GET['local'] ??'';

$sql = "SELECT empresa.*, ramo_atividade.descricao AS nome_ramo
        FROM empresa
        JOIN trabalha ON empresa.empresa_id = trabalha.empresa_id
        JOIN ramo_atividade ON trabalha.ramo_atividade_id = ramo_atividade.ramo_atividade_id
        WHERE ramo_atividade.descricao LIKE '%$ramo%' 
        AND empresa.localidade LIKE '%$local%'";

$resultado = $conn->query($sql);
?>
<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <title>Editar Estágio</title>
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
        input { padding: 8px; border: 1px solid #479eec; border-radius: 5px; margin-right: 15px;}

        .btn-voltar {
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

    <h2 style="color: #479eec; margin-bottom: 5px;" >Lista de empresas</h2>
    <?php echo $mensagem; ?>

    <form method="GET">
        <label>Ramo: </label>
        <input type="text" name="ramo" value="<?php echo $ramo; ?>" placeholder="Ex: Informática">

        <label>Localidade: </label>
        <input type="text" name="local" value="<?php echo $local; ?>" placeholder="Ex: Lisboa">

        <button type="submit"  >Pesquisar</button>
        <a href="listaempresas.php" >Limpar</a>
    </form>

    <table>
        <tr>
            <th>Empresa</th>
            <th>Ramo</th> <th>Tipo de Organização</th>
            <th>Localidade</th>
            <th>Telefone</th>
            <th>Website</th>
        </tr>

        <?php if ($resultado && $resultado->num_rows > 0): ?>
            <?php while($row = $resultado->fetch_assoc()): ?>
                <tr>
                    <td>
                        <a href="listaestagios.php?id=<?php echo $row['empresa_id']; ?>">
                            <?php echo $row['firma']; ?>
                        </a>
                    </td>
                    <td><?php echo $row['nome_ramo']; ?></td>
                    <td><?php echo $row['tipo_organizacao']; ?></td>
                    <td><?php echo $row['localidade']; ?></td>
                    <td><?php echo $row['telefone']; ?></td>
                    <td><?php echo $row['website']; ?></td>
                </tr>
            <?php endwhile; ?>
        <?php else: ?>
            <tr>
                <td style="text-align: center; color: red;">Nenhuma empresa encontrada.</td>
            </tr>
        <?php endif; ?>

    </table>

    <a href="aluno.php" class="btn-voltar">⬅ Voltar</a>
</div>

</body>
</html>