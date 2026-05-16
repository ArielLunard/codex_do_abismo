<?php
// Desliga erros para não poluir o JSON, mas mantém o log
error_reporting(0); 
ini_set('display_errors', '0');

// Limpa qualquer saída anterior para evitar "Unexpected end of JSON"
ob_start();

header('Content-Type: application/json; charset=utf-8');
header('Access-Control-Allow-Origin: *');

function respond($status, $payload) {
    ob_end_clean(); // Limpa qualquer lixo de memória antes de enviar
    http_response_code($status);
    echo json_encode($payload, JSON_UNESCAPED_UNICODE);
    exit;
}

$host = '127.0.0.1';
$db   = 'u834715996_codex_abismo';
$user = 'u834715996_arl_dev_3';
$pass = '1425.Ari';

$conn = new mysqli($host, $user, $pass, $db);
if ($conn->connect_error) {
    respond(500, ['error' => 'Falha na conexao: ' . $conn->connect_error]);
}
$conn->set_charset('utf8mb4');

$resource = $_GET['resource'] ?? '';
$id = isset($_GET['id']) ? intval($_GET['id']) : 0;
$format = $_GET['format'] ?? 'standard'; 

// --- FAMÍLIAS ---
if ($resource === 'familias') {
    $familias = [];
    $res = $conn->query("SELECT id, nome, traco_genetico, essencia_cor, essencia_porte FROM familias ORDER BY nome ASC");
    if ($res) {
        while ($row = $res->fetch_assoc()) {
            $familias[] = ['id' => (int)$row['id'], 'nome' => $row['nome'], 'tracoGenetico' => $row['traco_genetico'], 'essenciaCor' => $row['essencia_cor'], 'essenciaPorte' => $row['essencia_porte']];
        }
    }
    respond(200, $familias);
}

// --- LIVRO 3D ---
if ($format === 'book' && $id > 0) {
    $resC = $conn->query("SELECT * FROM caminhos WHERE id = $id");
    $caminho = $resC->fetch_assoc();
    if (!$caminho) respond(404, ['error' => 'Caminho nao encontrado.']);

    // --- Habilidades Dinâmicas ---
    $sqlH = "SELECT h.nome, h.descricao, h.tipo, h.limite_uso, e.descricao AS escala_nome 
             FROM caminho_habilidades ch 
             JOIN habilidades h ON h.id = ch.habilidade_id 
             JOIN escalas e ON e.escala_id = ch.escala_id 
             WHERE ch.caminho_id = $id ORDER BY ch.escala_id DESC";
    $resH = $conn->query($sqlH);
    $habs = [];
    if ($resH) {
        while($row = $resH->fetch_assoc()) $habs[] = $row;
    }

    $buildTable = function($data, $title) {
        if (empty($data)) return "<p>Nenhuma habilidade.</p>";
        $html = "<h2 class=\"page-title\">$title</h2><table class=\"data-table\"><tbody>";
        foreach ($data as $row) {
            $meta = htmlspecialchars($row['escala_nome']) . ' - ' . htmlspecialchars($row['tipo']);
            $html .= '<tr><td><strong>' . htmlspecialchars($row['nome']) . '</strong><br><small>' . $meta . '</small></td><td>' . htmlspecialchars($row['descricao']) . '</td></tr>';
        }
        return $html . '</tbody></table>';
    };

    // AQUI ESTÁ O SEGREDO: Divide as habilidades em grupos de 4 por página
    $itensPorPagina = 4; 
    $chunks = array_chunk($habs, $itensPorPagina);
    $paginasHabilidades = [];
    
    foreach ($chunks as $index => $chunk) {
        $paginasHabilidades[] = $buildTable($chunk, "Habilidades (" . ($index + 1) . ")");
    }

    // Magias (mantido original)
    $sqlM = "SELECT m.nome, m.descricao, m.escala_requerida, m.essencia_cor FROM caminho_magias cm JOIN magias m ON m.id = cm.magia_id WHERE cm.caminho_id = $id";
    $resM = $conn->query($sqlM);
    $magiasHTML = '<h2 class="page-title">Magias</h2>';
    if ($resM) {
        while($m = $resM->fetch_assoc()) {
            $magiasHTML .= "<p><strong>{$m['nome']}</strong><br><small>Escala {$m['escala_requerida']} - {$m['essencia_cor']}</small><br>{$m['descricao']}</p>";
        }
    }

    respond(200, [
        'nome' => $caminho['nome'],
        'titulo_conceito' => $caminho['titulo_conceito'],
        'fotoCapa' => $caminho['imagem_url'],
        'pag1' => '<h2 class="page-title">'.htmlspecialchars($caminho['titulo_conceito']).'</h2><p>'.$caminho['descricao'].'</p>',
        'habilidades_paginas' => $paginasHabilidades, // Enviamos a lista de páginas
        'pagMagias' => $magiasHTML
    ]);

}

// --- PADRÃO HOME ---
$paths = [];
$resP = $conn->query("SELECT id, nome, descricao, tipo, imagem_url, titulo_conceito FROM caminhos");
if ($resP) {
    while ($row = $resP->fetch_assoc()) {
        $slug = strtolower(preg_replace('/[^a-z0-9]+/i', '', str_replace('Caminho do ', '', $row['nome'])));
        $paths[$slug] = ['pathName' => $row['nome'], 'caminhoId' => (int)$row['id']];
    }
}
respond(200, $paths);
