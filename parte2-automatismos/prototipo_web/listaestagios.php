<?php
require 'db.php';

/** @var mysqli $conn */
$mensagem = "";

if (!isset($_GET['id'])){
    header("Location: listaempresas.php");
    exit;
}
$id_empresa = intval($_GET['id']);


$sql_empresa = "SELECT e.*, r.descricao AS nome_ramo
                FROM empresa e 
                JOIN trabalha t ON e.empresa_id = t.empresa_id
                JOIN ramo_atividade r ON t.ramo_atividade_id = r.ramo_atividade_id
                WHERE e.empresa_id = $id_empresa";

$resultado_empresa = $conn->query($sql_empresa);
$empresa = $resultado_empresa -> fetch_assoc();

if (!$empresa){
    header("Location: listaempresas.php");
    exit;
}

$sql_estab = "SELECT est.*, resp.nome, resp.cargo, resp.telemovel, resp.email
              FROM estabelecimento est
              LEFT JOIN responsavel resp ON est.responsavel_id = resp.responsavel_id
              WHERE est.empresa_id = $id_empresa";

$resultado_estab = $conn->query($sql_estab);

$sql_trans = "SELECT s.estabelecimento_id, t.meio_transporte, t.linha
              FROM transporte t
              JOIN servido s ON t.transporte_id = s.transporte_id
              WHERE s.estabelecimento_empresa_id = '$id_empresa'";

$resultado_trans = $conn->query($sql_trans);

$trans_id = [];

if ($resultado_trans){
    while ($t = $resultado_trans->fetch_assoc()){
        $id_local = $t['estabelecimento_id'];
        $trans_id[$id_local][]=$t;
    }
}




?>
<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <title>Ver Estágios</title>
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

    <h2 style="color: #479eec; margin-bottom: 5px;">Locais de Estágio</h2><br>




    <table>
        <tr>
            <th width="20%">Empresa</th>
            <th width="20%">Estabelecimento</th>
            <th width="20%">Responsável</th>
            <th width="20%">Transportes </th>
        </tr>

        <?php if ($resultado_estab && $resultado_estab->num_rows > 0): ?>
            <?php while($estab = $resultado_estab->fetch_assoc()): ?>
                <tr>
                    <td>
                        <b>Nome: </b> <?php echo $empresa['firma']; ?><br>
                        <b>Morada sede: </b><?php echo $empresa['morada_sede']; ?>, <?php echo $empresa['localidade']; ?> <br>
                        <b>Ramo: </b> <?php echo $empresa['nome_ramo']; ?><br>
                        <b>Telefone: </b> <?php echo $empresa['telefone']; ?>
                    </td>

                    <td>
                        <b>Nome: </b><?php echo $estab['nome_comercial']; ?><br>
                        <b>Morada: </b><?php echo $estab['morada']; ?>, <?php echo $estab['localidade']; ?> <br>

                    </td>

                    <td>
                        <b>Nome:</b> <?php echo $estab['nome']; ?><br>
                        <b>Cargo:</b> <?php echo $estab['cargo']; ?><br>
                        <b>Tlm:</b> <?php echo $estab['telemovel']; ?><br>
                        <b>Email:</b> <?php echo $estab['email']; ?>
                    </td>

                    <td>
                        <?php
                        $id = $estab['estabelecimento_id'];

                        if(isset($trans_id[$id])){
                            foreach ($trans_id[$id] as $t){
                                ?>
                                <b><?= $t['meio_transporte'] ?>:</b> <?= $t['linha'] ?><br>
                                <?php
                            }
                        }else{
                            echo "Não existe transporte";
                        }
                        ?>

                    </td>




                </tr>
            <?php endwhile; ?>
        <?php else: ?>
            <tr>
                <td colspan="3" style="text-align: center; color: red;">Não há estabelecimentos disponíveis para estágio.</td>
            </tr>
        <?php endif; ?>

    </table>

    <a href="listaempresas.php" class="btn-voltar">⬅ Voltar</a>

</div>

</body>
</html>