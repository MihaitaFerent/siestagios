<?php
require 'db.php';
/** @var mysqli $conn */

$mensagem = "";

//receber dados

if (!isset($_GET['aluno_id']) || !isset($_GET['data_inicio'])){

    header("Location: editar.php");
    exit;
}

$id_aluno_original = $_GET['aluno_id'];
$data_inicio_original = $_GET['data_inicio'];

$sql_check = "SELECT * FROM estagio WHERE aluno_id = '$id_aluno_original' AND data_inicio = '$data_inicio_original'";
$result_check = $conn->query($sql_check);
$dados_antigos = $result_check->fetch_assoc();

if (!$dados_antigos) { header("Location: editar.php"); exit; }

if ($_SERVER["REQUEST_METHOD"] == "POST") {


    function manter_ou_mudar($novo, $antigo) {
        if (trim($novo) === "") {
            return $antigo;
        }
        return $novo;
    }


    $novo_aluno     = manter_ou_mudar($_POST['naluno_id'], $dados_antigos['aluno_id']);
    $novo_empresa   = manter_ou_mudar($_POST['empresa_id'], $dados_antigos['estabelecimento_empresa_id']);
    $novo_estab     = manter_ou_mudar($_POST['estab_id'], $dados_antigos['estabelecimento_id']);
    $novo_formador  = manter_ou_mudar($_POST['formador_id'], $dados_antigos['formador_id']);
    $nova_datai     = manter_ou_mudar($_POST['data_ini'], $dados_antigos['data_inicio']);
    $nova_dataf     = manter_ou_mudar($_POST['data_fim'], $dados_antigos['data_fim']);


    $nota_emp = manter_ou_mudar($_POST['emp'], $dados_antigos['nota_empresa']);
    $nota_esc = manter_ou_mudar($_POST['esc'], $dados_antigos['nota_escola']);
    $nota_rel = manter_ou_mudar($_POST['rel'], $dados_antigos['nota_relatorio']);
    $nota_pro = manter_ou_mudar($_POST['pro'], $dados_antigos['nota_procura']);

    $n1 = floatval($nota_emp);
    $n2 = floatval($nota_esc);
    $n3 = floatval($nota_rel);
    $n4 = floatval($nota_pro);



    $me = ($n1 + $n2 + $n3 +$n4 )/4;

    $nota_fin = round($me);
    $classif  = round($nota_fin/4);


    function proteger_sql($val) {
        return ($val === null) ? "NULL" : "'$val'";
    }

    // SQL UPDATE
    $sql_uptade = "UPDATE estagio SET
                    estabelecimento_empresa_id = " . proteger_sql($novo_empresa) . ",
                    estabelecimento_id = " . proteger_sql($novo_estab) . ",
                    aluno_id = " . proteger_sql($novo_aluno) . ",
                    formador_id = " . proteger_sql($novo_formador) . ",
                    data_inicio = " . proteger_sql($nova_datai) . ",
                    data_fim = " . proteger_sql($nova_dataf) . ",
                    nota_empresa = " . proteger_sql($nota_emp) . ",
                    nota_escola = " . proteger_sql($nota_esc) . ",
                    nota_relatorio = " . proteger_sql($nota_rel) . ",
                    nota_procura = " . proteger_sql($nota_pro) . ",
                    nota_final = " . proteger_sql($nota_fin) . ",
                    classificacao = " . proteger_sql($classif) . "
                    WHERE aluno_id = '$id_aluno_original' AND data_inicio = '$data_inicio_original'";

    if ($conn->query($sql_uptade) === TRUE) {

        if ($id_aluno_original != $novo_aluno || $data_inicio_original != $nova_datai) {
            header("Location: editarf.php?aluno_id=$novo_aluno&data_inicio=$nova_datai&sucesso=1");
            exit;
        }
        $mensagem = "<div class='msg-sucesso'>Dados guardados</div>";


        $dados_antigos = [
            'aluno_id' => $novo_aluno, 'data_inicio' => $nova_datai,
            'estabelecimento_empresa_id' => $novo_empresa, 'estabelecimento_id' => $novo_estab,
            'formador_id' => $novo_formador, 'data_fim' => $nova_dataf,
            'nota_empresa' => $nota_emp, 'nota_escola' => $nota_esc,
            'nota_relatorio' => $nota_rel, 'nota_procura' => $nota_pro,
            'nota_final' => $nota_fin, 'classificacao' => $classif
        ];

    } else {
        $mensagem = "<div class='msg-erro'>Erro: " . $conn->error . "</div>";
    }
}

// Mensagem de sucesso via GET
if (isset($_GET['sucesso'])) {
    $mensagem = "<div class='msg-sucesso'>Dados guardados</div>";

    $sql_check = "SELECT * FROM estagio WHERE aluno_id = '" . $_GET['aluno_id'] . "' AND data_inicio = '" . $_GET['data_inicio'] . "'";
    $result_check = $conn->query($sql_check);
    $dados_antigos = $result_check->fetch_assoc();
}
?>

<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <title>Editar Estágio</title>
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
            margin: -170px;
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
    <h2>Editar estágio</h2>
    <?php echo $mensagem; ?>

    <form method="post">
        <label>Empresa ID: <?php echo $dados_antigos['estabelecimento_empresa_id']; ?></label>
        <input type="number" name="empresa_id" >

        <label>Estabelecimento ID: <?php echo $dados_antigos['estabelecimento_id']; ?> </label>
        <input type="number" name="estab_id" >

        <label>Aluno ID: <?php echo $dados_antigos['aluno_id']; ?></label>
        <input type="number" name="naluno_id">

        <label>Formador ID: <?php echo $dados_antigos['formador_id']; ?> </label>
        <input type="number" name="formador_id" >

        <label>Data Inicial: <?php echo $dados_antigos['data_inicio']; ?> </label>
        <input type="date" name="data_ini" ">

        <label>Data Final: <?php echo $dados_antigos['data_fim']; ?> </label>
        <input type="date" name="data_fim" ">

        <label>Nota Empresa: <?php echo $dados_antigos['nota_empresa']; ?></label>
        <input type="number" name="emp">

        <label>Nota Escola: <?php echo $dados_antigos['nota_escola']; ?></label>
        <input type="number" name="esc">

        <label>Nota Relatório: <?php echo $dados_antigos['nota_relatorio']; ?></label>
        <input type="number" name="rel">

        <label>Nota Procura: <?php echo $dados_antigos['nota_procura']; ?></label>
        <input type="number" name="pro">

        <label>Nota Final: <?php echo $dados_antigos['nota_final']; ?></label>


        <label>Classificação: <?php echo $dados_antigos['classificacao']; ?></label>








        <button type="submit"> Alterar Estágio</button>


    </form>
    <a href="editar.php" class="btn-voltar">⬅ Voltar</a>

</div>
</body>
</html>






                    
     
                    
    
    



