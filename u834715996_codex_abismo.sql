-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Tempo de geração: 15/05/2026 às 23:57
-- Versão do servidor: 11.8.6-MariaDB-log
-- Versão do PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `u834715996_codex_abismo`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `caminhos`
--

CREATE TABLE `caminhos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tipo` enum('FISICO','MAGICO') NOT NULL,
  `imagem_url` varchar(255) DEFAULT NULL,
  `titulo_conceito` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `caminhos`
--

INSERT INTO `caminhos` (`id`, `nome`, `descricao`, `tipo`, `imagem_url`, `titulo_conceito`) VALUES
(1, 'Caminho do Colosso', 'Focado em Vigor, Resiliência e Força. O muro intransponível.', 'FISICO', 'img/colosso.png', 'Guerreiro de Pedra'),
(2, 'Caminho do Alquimista', 'Focado em Mente, Sanidade e Arcaísmo. Manipulador de Essências.', 'MAGICO', 'img/alquimista.png', 'Soberano da Matéria'),
(3, 'Caminho do Duelista', 'Focado em Resiliência, Sabedoria e Precisão. O predador de elite.', 'FISICO', 'img/duelista.png', 'O Predador de Elite'),
(4, 'Caminho do Espectro', 'Focado em Sabedoria, Resiliência e Arcaísmo. O necromante de essências.', 'MAGICO', 'img/espectro.png', 'Soberano do Vazio'),
(5, 'Caminho do Cartomante', 'Manipuladores do destino que utilizam cartas de tarô como armas arcanas. Mestres do azar, presságios e maldições inevitáveis.', 'MAGICO', 'img/cartomante.png', 'Arauto do Destino'),
(8, 'Caminho do Larápio', 'Classe focada em armas da categoria Revólver, furtividade, velocidade e manipulação. Divide-se entre as vertentes Pistoleiro e Trapaceiro.', 'FISICO', 'img/larapio.png', 'O Mestre da Trapaça e do Chumbo');

-- --------------------------------------------------------

--
-- Estrutura para tabela `caminho_habilidades`
--

CREATE TABLE `caminho_habilidades` (
  `id` int(11) NOT NULL,
  `caminho_id` int(11) DEFAULT NULL,
  `habilidade_id` int(11) DEFAULT NULL,
  `escala_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `caminho_habilidades`
--

INSERT INTO `caminho_habilidades` (`id`, `caminho_id`, `habilidade_id`, `escala_id`) VALUES
(1, 1, 1, 9),
(2, 1, 2, 9),
(3, 1, 3, 8),
(4, 1, 4, 8),
(5, 1, 5, 7),
(6, 1, 6, 7),
(7, 1, 7, 6),
(8, 1, 8, 6),
(9, 1, 9, 5),
(10, 1, 10, 5),
(11, 1, 11, 4),
(12, 1, 12, 4),
(13, 1, 13, 3),
(14, 1, 14, 3),
(15, 1, 15, 2),
(16, 1, 16, 2),
(17, 1, 17, 1),
(18, 1, 18, 1),
(19, 2, 19, 9),
(20, 2, 20, 9),
(21, 2, 21, 8),
(22, 2, 22, 8),
(23, 2, 23, 7),
(24, 2, 24, 7),
(25, 2, 25, 6),
(26, 2, 26, 6),
(27, 2, 27, 5),
(28, 2, 28, 5),
(29, 2, 29, 4),
(30, 2, 30, 4),
(31, 2, 31, 3),
(32, 2, 32, 3),
(33, 2, 33, 2),
(34, 2, 34, 2),
(35, 2, 35, 1),
(36, 2, 36, 1),
(37, 3, 37, 9),
(38, 3, 38, 9),
(39, 3, 39, 8),
(40, 3, 40, 8),
(41, 3, 41, 7),
(42, 3, 42, 7),
(43, 3, 43, 6),
(44, 3, 44, 6),
(45, 3, 45, 5),
(46, 3, 46, 5),
(47, 3, 47, 4),
(48, 3, 48, 4),
(49, 3, 49, 4),
(50, 3, 51, 3),
(51, 3, 52, 2),
(52, 3, 53, 2),
(53, 3, 54, 1),
(54, 3, 55, 1),
(73, 4, 56, 9),
(74, 4, 57, 9),
(75, 4, 58, 8),
(76, 4, 59, 8),
(77, 4, 60, 7),
(78, 4, 61, 7),
(79, 4, 62, 6),
(80, 4, 63, 6),
(81, 4, 64, 5),
(82, 4, 65, 5),
(83, 4, 66, 4),
(84, 4, 67, 4),
(85, 4, 68, 3),
(86, 4, 69, 3),
(87, 4, 70, 2),
(88, 4, 71, 2),
(89, 4, 72, 1),
(90, 4, 73, 1),
(91, 5, 74, 9),
(92, 5, 75, 9),
(93, 5, 76, 8),
(94, 5, 77, 8),
(95, 5, 78, 7),
(96, 5, 79, 7),
(97, 5, 80, 6),
(98, 5, 81, 6),
(99, 5, 82, 5),
(100, 5, 83, 5),
(101, 5, 84, 4),
(102, 5, 85, 4),
(103, 5, 86, 3),
(104, 5, 87, 3),
(105, 5, 88, 2),
(106, 5, 89, 2),
(107, 5, 90, 1),
(108, 5, 91, 1),
(127, 8, 147, 9),
(128, 8, 148, 9),
(129, 8, 149, 8),
(130, 8, 150, 8),
(131, 8, 151, 7),
(132, 8, 152, 7),
(133, 8, 153, 6),
(134, 8, 154, 6),
(135, 8, 155, 5),
(136, 8, 156, 5),
(137, 8, 157, 4),
(138, 8, 158, 4),
(139, 8, 159, 3),
(140, 8, 160, 3),
(141, 8, 161, 2),
(142, 8, 162, 2),
(143, 8, 163, 1),
(144, 8, 164, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `caminho_magias`
--

CREATE TABLE `caminho_magias` (
  `caminho_id` int(11) NOT NULL,
  `magia_id` int(11) NOT NULL,
  `escala_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `corrompidos`
--

CREATE TABLE `corrompidos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo` varchar(50) DEFAULT NULL,
  `escala` int(11) DEFAULT NULL,
  `familia_id` int(11) DEFAULT NULL,
  `historia` text DEFAULT NULL,
  `vigor` int(11) DEFAULT NULL,
  `sanidade` int(11) DEFAULT NULL,
  `resiliencia` int(11) DEFAULT NULL,
  `mente` int(11) DEFAULT NULL,
  `presenca` int(11) DEFAULT NULL,
  `sabedoria` int(11) DEFAULT NULL,
  `forca` int(11) DEFAULT NULL,
  `pontaria` int(11) DEFAULT NULL,
  `arcaismo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `distorcoes`
--

CREATE TABLE `distorcoes` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `lugar` varchar(100) DEFAULT NULL,
  `data_inicio` date DEFAULT NULL,
  `data_fim` date DEFAULT NULL,
  `descricao_evento` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `distorcoes`
--

INSERT INTO `distorcoes` (`id`, `nome`, `lugar`, `data_inicio`, `data_fim`, `descricao_evento`) VALUES
(1, 'Nascimento de Munlak', NULL, '1788-05-14', NULL, 'Um Deus Antigo foi despertado através de um ritual macabro. Seus cultuadores triunfaram sobre a Ordem da Pena, e o preço dessa vitória marcou o mundo para sempre.\r\nA entidade assemelha-se a uma monstruosa planta profana, alimentando-se de sangue e carne viva. Onde suas raízes se espalham, a terra apodrece, os rios escurecem e a própria realidade parece adoecer.\r\nTamanho sacrilégio contaminou uma região inteira do tamanho de um país. Hoje, essas terras são conhecidas apenas como as Terras Manchadas.\r\nMesmo um portador de Escala 3 da Pena raramente sobrevive por muito tempo naquele lugar.');

-- --------------------------------------------------------

--
-- Estrutura para tabela `escalas`
--

CREATE TABLE `escalas` (
  `escala_id` int(11) NOT NULL,
  `bonus_global` int(11) DEFAULT 0,
  `moedas_mercador` int(11) DEFAULT 0,
  `descricao` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `escalas`
--

INSERT INTO `escalas` (`escala_id`, `bonus_global`, `moedas_mercador`, `descricao`) VALUES
(1, 8, 5, 'Apoteose / Divindade'),
(2, 7, 4, 'Soberano Primordial'),
(3, 6, 4, 'Entidade Menor'),
(4, 5, 3, 'Semiconsiderado'),
(5, 4, 2, 'Mestre de Sequência'),
(6, 3, 2, 'Praticante do Abismo'),
(7, 2, 1, 'Ocultista Iniciante'),
(8, 1, 1, 'Investigador Experiente'),
(9, 0, 0, 'Iniciante / Humano Comum');

-- --------------------------------------------------------

--
-- Estrutura para tabela `familias`
--

CREATE TABLE `familias` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `traco_genetico` text DEFAULT NULL,
  `essencia_cor` enum('VERDE','VERMELHA','BRANCA') DEFAULT NULL,
  `essencia_porte` enum('PEQUENA','MEDIA','GRANDE') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `familias`
--

INSERT INTO `familias` (`id`, `nome`, `traco_genetico`, `essencia_cor`, `essencia_porte`) VALUES
(1, 'Valcroft', 'Chance de danificar a alma dos seus oponentes e roubar uma parte de sua essência. Ao acertar um oponente role 1D8 ao tirar 8 ganhe uma essência pequena do tipo de seu oponente.', 'BRANCA', 'PEQUENA'),
(2, 'Drakov', 'Sua sede de sangue o persegue, busca ver seus oponentes caírem com precisão e elegância. Ao acertar um crítico você ganha 1 ação, essa habilidade pode desencadear apenas 1 vez por dia.', 'BRANCA', 'PEQUENA'),
(3, 'Mordane', 'Caçadores de mortos são treinados desde novos a lutar contra as rodas de mortos com isso tem grande conhecimento. Podem descobrir o vínculo de um morto vivo dentro de 36m 1 vez por dia!', 'BRANCA', 'PEQUENA'),
(4, 'Blackmere', 'Conhecidos como gatos pretos, eles podem impor um leve azar aos seus oponentes fazendo os ter -1 em um teste no qual passaram uma vez por dia ', 'BRANCA', 'PEQUENA'),
(5, 'Vesper', 'Os brigões das docas, essa família leva o título de arruaceiros. Claro existem excessões como em toda família mas as mas línguas dizem que ao enfrentar um Vesper em um combate eles são como como abelhas tendo +1 de Defesa se desarmado.', 'BRANCA', 'PEQUENA'),
(6, 'Azrakar', 'Desde tempos antigos conhecidos por sua eximia pontaria. Recebem +1 em dados de acerto com armas com base em pontaria.', 'BRANCA', 'PEQUENA'),
(7, 'Vael’Thun', 'Extremamente ágeis os Vael’Thun tem uma mobilidade expcional recebem 0,5m a mais por ação.', 'BRANCA', 'PEQUENA'),
(8, 'Ulthar', 'Essa família de boxeadores exibe grande destreza em seus golpes. Como uma uma rajada pode realizar um golpe desarmado após acertar 2 golpes desarmados. Essa habilidade pode ser usada somente 1 vez por turno.', 'BRANCA', 'PEQUENA');

-- --------------------------------------------------------

--
-- Estrutura para tabela `habilidades`
--

CREATE TABLE `habilidades` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text NOT NULL,
  `tipo` enum('PASSIVA','ATIVA') NOT NULL,
  `origem` enum('CAMINHO','MERCADOR','PODER') NOT NULL,
  `limite_uso` varchar(100) DEFAULT 'Sempre',
  `custo_acao` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `habilidades`
--

INSERT INTO `habilidades` (`id`, `nome`, `descricao`, `tipo`, `origem`, `limite_uso`, `custo_acao`) VALUES
(1, 'Punhos Poderosos', 'Golpes desarmados recebem bônus de Força', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(2, 'Pele Grossa', 'Bônus de defesa natural igual a Intensidade (10-escala)', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(3, 'Carga de Sangue', 'Ganha 1 carga ao receber dano (máx 3). Consome X cargas para X dano adicional. Expira em 2 rodadas', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(4, 'Presença Provocadora', 'Raio 9m, teste de Mente (Dif: Intensidade+7), falha obriga a atacar o Colosso', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(5, 'Golpe Contundente', 'Golpe desarmado. Alvo faz teste de Resiliência (Dif: 12+Força)', 'ATIVA', 'CAMINHO', '1x por combate/alvo', 0),
(6, 'Guarda Alta', 'Soma Força à Defesa contra um ataque', 'ATIVA', 'CAMINHO', '1x por combate/alvo', 0),
(7, 'Voadora', 'Ataque aéreo 5m. Acerta -> arremessa 6m. Bloqueia -> teste de Vigor ou arremessa 3m', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(8, 'Sangue Espesso', 'Metade da penalidade de Sangramento/Veneno por 1 turno', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(9, 'Frenesi', 'Acerto crítico permite golpe adicional imediato', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(10, 'Ritmo Fatal', 'Com 1/3 de vida ou menos, ao ser acertado, realiza golpe de retaliação', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(11, 'Instinto Apurado', 'Ataca mesmo cego ou no escuro (exceto inconsciente/contrição)', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(12, 'Corpo de Pedra', '1x por combate, reduz dano físico pela metade', 'PASSIVA', 'CAMINHO', '1x por combate', 0),
(13, 'Sequência Pesada', '2 acertos seguidos -> próximo golpe recebe bônus de Força', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(14, 'Regeneração Violenta', 'Final da rodada, se não levou crítico, regenera Vigor', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(15, 'Soco a Vácuo', 'Puxa inimigos num raio de 3m para 1m de distância. Teste de Resiliência ou caem', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(16, 'Catálise Instantânea_Colosso', 'Altera a cor/elemento de um glifo no mapa instantaneamente', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(17, 'Brutamontes', 'Ao golpear, inimigos em 1m fazem teste Dif 17 ou são acertados. Falha crítica -> golpe crítico', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(18, 'Avatar da Imortalidade', 'Ao chegar a 0 PV, não cai. Por 3 turnos golpeia tudo com bônus de Vigor', 'PASSIVA', 'CAMINHO', '1x por dia', 0),
(19, 'Sintonizador de Essência', 'Consegue fundir essências (5:1) instantaneamente', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(20, 'Olhar Alquímico', 'Pode aprender nova magia de mesma escala ao custo de esquecer outra', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(21, 'Glifo Rápido', 'Pode jogar um glifo em resposta a um ataque de um oponente', 'PASSIVA', 'CAMINHO', '1x por dia', 0),
(22, 'Glifo Grátis', 'Utiliza um glifo sem usar essência', 'PASSIVA', 'CAMINHO', '1x por dia', 0),
(23, 'Economia Alquímica', '1/6 chance de a essência consumida não ser gasta', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(24, 'Tinta Eterna', 'Glifos estáticos duram dobro do tempo ou raio +2m', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(25, 'Glifo Aprimorado', 'Soma Alquimia duas vezes ao efeito do glifo', 'ATIVA', 'CAMINHO', '1x por dia', 0),
(26, 'Selo Dominante', 'Dobra a dificuldade de teste da magia', 'PASSIVA', 'CAMINHO', '1x por dia', 0),
(27, 'Fluxo Binário', 'Soma 1 ação para disparar 2 glifos', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(28, 'Selo de Absorção', '1/6 chance de recuperar essência ao afetar alvo', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(29, 'Ressonância Harmônica', 'Ignora Resiliência se alvo já tiver glifo', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(30, 'Trama Oculta', 'Glifos estáticos invisíveis', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(31, 'Eco Alquímico', 'Glifo dispara 2x com 50% de potência', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(32, 'Sinfonia de Glifos', 'Ativa 1 glifo -> ativa todos da mesma cor no mapa', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(33, 'Sincronia de Matéria', 'Sobrepor glifos para Fusão Elemental', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(34, 'Catálise Instantânea_Mago', 'Altera cor do glifo no mapa instantaneamente', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(35, 'Soberano da Substância', 'Gera 1 Essência Primordial/turno + S8/S9 grátis', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(36, 'Ciclo da Substância', 'Retorna 50% das essências gastas', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(37, 'Olhar Analítico', 'Identifica Escala. +1 em Pontaria/Força contra alvos já atacados', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(38, 'Postura Inabalável', 'Se não mover na rodada, recebe +2 de Defesa (DEF)', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(39, 'Contra-Golpe', 'Se inimigo errar corpo a corpo, realiza ataque imediato', 'PASSIVA', 'CAMINHO', 'X vezes/dia (X=Intensidade)', 0),
(40, 'Passo Ágil', 'Realiza Mover e Atacar como 1 ação, deslocamento reduzido metade', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(41, 'Desafio do Duelista', 'Marca Oponente: Dano de Força/Pontaria dobrados, desvantagem contra outros', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(42, 'Foco Absoluto', 'Críticos causam +1 dado de dano extra', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(43, 'Corte Cirúrgico', 'Causa Hemorragia (alvo perde X de vida/turno, X=Pontaria ou Força)', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(44, 'Dançarino da Lâmina', 'Críticos precisam de -1 no dado natural', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(45, 'Impelir Duelo', 'Força oponente a te atacar. Pode reagir equipando arma ou golpeando', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(46, 'Punção Vital', 'Ao dar crítico, recupera PV igual a metade do dano causado', 'PASSIVA', 'CAMINHO', 'X vezes/dia (X=Intensidade)', 0),
(47, 'Golpes Velozes', 'Ao acertar 2 vezes seguidas, realiza golpe adicional', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(48, 'Visão de Fraquezas', 'Ao errar, ganha +1 de acerto para o mesmo alvo', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(49, 'Desarme Selvagem', 'Ao acertar crítico, desarma o inimigo', 'ATIVA', 'CAMINHO', '1x por combate', 0),
(51, 'Tempo Dilatado', 'Se inimigo erra ataque, ganha 1 ação extra no próximo turno', 'PASSIVA', 'CAMINHO', 'X vezes/combate (X=Intensidade)', 0),
(52, 'Lâmina do Horizonte', 'Golpe em linha reta de 10m. Alvos testam Pontaria para evitar', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(53, 'Esquiva Absoluta', 'Próximos 3 turnos bônus de defesa dobrados', 'ATIVA', 'CAMINHO', 'Recarga 5 turnos', 0),
(54, 'Golpe do Juízo Final', 'Ignora defesas. Se alvo < 1/3 vida e Escala > 2, eliminado', 'PASSIVA', 'CAMINHO', '1x por dia', 0),
(55, 'Imortalidade do Duelo', 'Força duelo 1v1. Não morre por outros. Alvos não podem se distanciar 9m', 'ATIVA', 'CAMINHO', '1x por dia', 0),
(56, 'Marcar a Alma', 'Marca corrompido. Se morrer, pode invocar. (S>=S -> Teste Sanidade)', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(57, 'Invocar os Mortos', 'Consome essência para invocar a criatura correspondente', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(58, 'Fortalecimento Sombrio', 'Soma Intensidade em Força, Pontaria ou Arcaísmo de aliado (Conc.)', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(59, 'Drenar do Submisso', 'Drena vida de servo com <= 1/3 de vida. Retorna essência', 'ATIVA', 'CAMINHO', '1x por dia', 0),
(60, 'Fortalecimento Vital', 'Soma Intensidade em Vigor, Sanidade ou Resiliência de aliado (Conc.)', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(61, 'Invocar os Mortos Aprimorado', 'Consome até duas essências para invocar simultaneamente', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(62, 'Selo de Estabilidade', 'Cura aliado em 9m+Intensidade em 1D8+Arcaísmo PV', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(63, 'Soma de Vontades', 'Pode manter até 2 servos ativos simultaneamente', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(64, 'Mente Focada', 'Permite manter concentração em 2 Habilidades/Magias ao mesmo tempo', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(65, 'Troca de Essência', 'Transmuta cor de essência no estoque (Custo: 2 PS)', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(66, 'Santuário Espectral', 'Sua criatura invocada pode absorver todo o dano de um aliado', 'ATIVA', 'CAMINHO', '1x por combate', 0),
(67, 'Troca de Sombras', 'Troca de lugar instantaneamente com servo ativo (Máx 18m+Int)', 'ATIVA', 'CAMINHO', '1x por combate', 0),
(68, 'Simbionte Abissal', 'Funde dois servos. Combina Atributos. Perde Ativas, mantém 1 Passiva', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(69, 'Sincronia da Alma', 'Ganha uma habilidade passiva da criatura invocada', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(70, 'Soberania da Alma', 'Ressuscita aliados mortos como servos. Custo: 50% PV e Essências', 'ATIVA', 'CAMINHO', '1x por semana', 0),
(71, 'Exército Instantâneo', 'Invoca todos os servos marcados ou essências por 2 turnos', 'ATIVA', 'CAMINHO', '1x por dia', 0),
(72, 'Soberano do Vazio', 'Transmuta vida em raio 10m em essências. Alvos < 20% PV morrem', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(73, 'Avatar Primordial', 'Invoca entidade de Escala 1 usando Essência Primordial. Permanente', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(74, 'A Força', 'Ao acertar com Carta de Tarô, o alvo realiza teste de Sanidade (Dif: Arcaísmo + Intensidade). Falha: sofre -1 em testes de Força por 1 turno.', 'ATIVA', 'CAMINHO', '1x por turno', 1),
(75, 'O Carro', 'Ao acertar com Carta de Tarô, aplica Marca de Investida por 2 turnos. Se o alvo falhar 2 testes consecutivos, recua 3m.', 'ATIVA', 'CAMINHO', 'Recarga 3 turnos', 1),
(76, 'A Torre', 'Se acertar usando Carta de Tarô, adiciona Pontaria e Arcaísmo ao dano causado.', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(77, 'A Sacerdotisa', '1x por combate. Você recebe vantagem no próximo ataque com Carta de Tarô. Até o próximo turno, ataques contra você possuem vantagem.', 'ATIVA', 'CAMINHO', '1x por combate', 1),
(78, 'Azar Crescente', 'Ao acertar Carta de Tarô, aplica 1 Marcador de Azar. Caso o alvo receba outro marcador no mesmo turno, sofre +1D6 de dano.', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(79, 'Leitura Encadeada', 'Você pode realizar até 3 Presságios por dia. Antes de um ataque, teste ou dano, adicione 1D4 ao resultado.', 'ATIVA', 'CAMINHO', '3x por dia', 0),
(80, 'Os Enamorados', 'Ao acertar com Carta de Tarô, marca um segundo alvo a até 9m. O próximo dano causado ao alvo principal replica metade no alvo marcado.', 'ATIVA', 'CAMINHO', '1 vínculo ativo', 1),
(81, 'Destino Vinculado', 'Consome um Presságio. Durante 2 turnos, sempre que o alvo falhar em um teste sofre 1D4 de dano.', 'ATIVA', 'CAMINHO', '1x por alvo', 1),
(82, 'Sacerdotisa da Ruína', 'Após acertar com Carta de Tarô, o próximo ataque contra o alvo recebe +1D4 de dano.', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(83, 'Roda do Destino', 'Marca um alvo por 2 turnos. A primeira falha em um teste sofre -1 adicional. A segunda falha causa 1D6 de dano.', 'ATIVA', 'CAMINHO', '1x por combate', 1),
(84, 'Investida Arcana', 'Se acertar duas Cartas de Tarô consecutivas no mesmo alvo, o segundo ataque recebe +1D6 de dano.', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(85, 'Julgamento Velado', 'Marca um alvo por 2 turnos. Sempre que falhar em um teste, sofre -1 no próximo teste.', 'ATIVA', 'CAMINHO', '1x por alvo', 1),
(86, 'Torre da Ruptura', 'Ao acertar Carta de Tarô, o alvo recebe Ruptura por 2 turnos. Durante a duração, recebe +1D4 de dano de todas as fontes.', 'ATIVA', 'CAMINHO', 'Sempre', 1),
(87, 'A Justiça', '1x por combate. Marca um alvo. A primeira vez que ele causar dano a um aliado, sofre metade do dano causado de volta.', 'ATIVA', 'CAMINHO', '1x por combate', 1),
(88, 'O Diabo', 'Você perde 6 PV. Durante 2 turnos, ataques com Carta de Tarô recebem +1D6 de dano.', 'ATIVA', 'CAMINHO', '1x por combate', 1),
(89, 'O Louco', 'Marca um alvo por 4 turnos. Caso esteja abaixo de 1/3 da vida ou sofra crítico, entra em Loucura por 2 turnos e ataca a criatura mais próxima.', 'ATIVA', 'CAMINHO', '1x por combate', 1),
(90, 'A Morte', 'Ao acertar Carta de Tarô, role 1D4. Resultado 4 aplica Marca da Morte. Com 2 marcas, o alvo realiza teste de Sanidade. Falha: morte instantânea. Sucesso: sofre 3D6 de dano.', 'ATIVA', 'CAMINHO', 'Recarga 3 turnos', 1),
(91, 'O Mundo', '1x por combate. Escolha um efeito global por 1 turno: inimigos não podem se mover, sofrem -2 em testes ou recebem +1D6 de dano.', 'ATIVA', 'CAMINHO', '1x por combate', 1),
(147, 'Saque Rápido', 'Uma vez por combate, ao sacar um Revólver, você pode realizar imediatamente um disparo sem consumir ação.', 'PASSIVA', 'CAMINHO', '1x por combate', 0),
(148, 'Taxas Espalhadas', 'Espalha pequenas taxas metálicas em área. Criaturas que atravessarem sofrem 1D4 de dano e terreno dificultado até o final do turno.', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(149, 'Olhos de Águia', 'O primeiro disparo com Revólver que errar durante um combate pode ser rerrolado. O novo resultado deve ser aceito.', 'PASSIVA', 'CAMINHO', '1x por combate', 0),
(150, 'Bomba de Fumaça', 'Cria nuvem de fumaça (raio 5m). Alvos dentro não podem ser atacados de fora e vice-versa. Duração: 1 turno.', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(151, 'Tiro Corpo a Corpo', 'Você não sofre penalidades ou desvantagens ao utilizar Revólveres contra alvos dentro de 3 metros.', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(152, 'Roubo de Pequenos Itens', 'Teste de Pontaria vs Pontaria do alvo. Sucesso: rouba um item pequeno visível e desequipado. Falha se não houver itens.', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(153, 'Tiro de Essência', 'Utiliza Essências como munição. Disparos recebem propriedades especiais definidas pelo mestre, mas ainda consomem munição.', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(154, 'Disfarçar-se', 'Após 1h de preparo, copia aparência de humanoide. Dura até remover, sofrer dano crítico ou quebra evidente.', 'ATIVA', 'CAMINHO', 'Sempre', 0),
(155, 'Tiro Preciso', 'Uma vez por turno, ao disparar, pode declarar bônus no acerto ou no dano. Recebe +1D4 no efeito escolhido.', 'PASSIVA', 'CAMINHO', '1x por turno', 0),
(156, 'Lábia do Trapaceiro', 'Uma vez por dia, você pode receber vantagem em um teste de Persuasão. A decisão deve ser feita antes da rolagem.', 'PASSIVA', 'CAMINHO', '1x por dia', 0),
(157, 'Disparo de Sorte', 'Se o resultado final do disparo ultrapassar 20, a bala atravessa o alvo. Segundo alvo em linha sofre teste de acerto com mesmo resultado e metade do dano.', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(158, 'Plano de Fuga', 'Uma vez por combate, após dano ou falha, realiza Movimento sem ataques de oportunidade. Vantagem em Furtividade até o próximo turno.', 'ATIVA', 'CAMINHO', '1x por combate', 0),
(159, 'Recarga Rápida', 'Recarregar armas da categoria Revólver não consome ação. Não funciona com automáticas, longas ou não-revólveres.', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(160, 'Ocultação do Mestre', 'Esconde itens pequenos/médios com extrema eficiência. Exigem revistas minuciosas ou testes avançados para descoberta.', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(161, 'Última Bala', 'Uma vez por combate, com 1 munição restante: +1D8 de dano e ignora metade da defesa física. Se eliminar alvo, saca outro Revólver grátis.', 'PASSIVA', 'CAMINHO', '1x por combate', 0),
(162, 'Mestre da Trapaça', 'Uma vez por combate, transforma falha em teste social/furtivo/roubo em sucesso parcial (evita consequências graves, mas não é perfeito).', 'PASSIVA', 'CAMINHO', '1x por combate', 0),
(163, 'Dança da Execução', 'Ao eliminar oponente com Revólver, recebe 1 ação adicional (máx 5 por turno). Só ativa se eliminar diretamente.', 'PASSIVA', 'CAMINHO', 'Sempre', 0),
(164, 'Fantasma', 'Apaga existência da memória de uma criatura por 2 dias. Alvo esquece rosto/voz. Quebra ao ver o usuário (causa confusão por 1 rodada).', 'ATIVA', 'CAMINHO', '1 alvo por vez', 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `magias`
--

CREATE TABLE `magias` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text NOT NULL,
  `escala_requerida` int(11) DEFAULT NULL,
  `essencia_cor` enum('VERDE','VERMELHA','BRANCA') DEFAULT NULL,
  `essencia_porte` enum('PEQUENA','MEDIA','GRANDE','PRIMORDIAL') DEFAULT NULL,
  `custo_quantidade` int(11) NOT NULL DEFAULT 1,
  `tipo_glifo` enum('EFEMERO','ESTATICO') DEFAULT NULL,
  `duracao` int(11) NOT NULL DEFAULT 1,
  `preparo` int(11) NOT NULL DEFAULT 3
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `magias`
--

INSERT INTO `magias` (`id`, `nome`, `descricao`, `escala_requerida`, `essencia_cor`, `essencia_porte`, `custo_quantidade`, `tipo_glifo`, `duracao`, `preparo`) VALUES
(1, 'Sopro de Brasas', 'Rajada de fogo em linha (3m). Dano de fogo.', 9, 'VERMELHA', 'PEQUENA', 1, 'EFEMERO', 0, 3),
(2, 'Laço de Flora', 'Raízes prendem alvo. Teste de Resiliência ou Imobilizado', 9, 'VERDE', 'PEQUENA', 1, 'ESTATICO', 0, 3),
(3, 'Selo de Vitalidade', 'Cura pequena quantidade de PV de aliado adjacente', 9, 'VERDE', 'PEQUENA', 1, 'EFEMERO', 0, 3),
(4, 'Sussurro do Vento', 'Empurra alvo leve para trás (2m)', 9, 'VERMELHA', 'PEQUENA', 1, 'EFEMERO', 0, 3);

-- --------------------------------------------------------

--
-- Estrutura para tabela `mesas`
--

CREATE TABLE `mesas` (
  `id` int(11) NOT NULL,
  `nome_campanha` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `mestre_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `mesa_membros`
--

CREATE TABLE `mesa_membros` (
  `mesa_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `modificadores`
--

CREATE TABLE `modificadores` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `custo_moedas` int(11) DEFAULT NULL,
  `categoria` enum('SIMPLES','AVANCADO') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `mutacoes`
--

CREATE TABLE `mutacoes` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao_fisica` text DEFAULT NULL,
  `penalidade_social` text DEFAULT NULL,
  `efeito_mecanico` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `mutacoes`
--

INSERT INTO `mutacoes` (`id`, `nome`, `descricao_fisica`, `penalidade_social`, `efeito_mecanico`) VALUES
(1, 'Olho do Abismo', 'Seus olhos ficam roxos e inchados e um tenta desce as vezes de dentro de suas pálpebras.', 'Caçada mortal todas as facções te caçam você é um corrompido e sofre de voracidade do abismo +1(para cada ataca aleatoriamente um ser vivo durante o dia)', '+1 de pontaria, +1 de força e 1D4 nos acertos.'),
(2, 'Pernas abissais', 'Suas penas tem os joelhos invertidos palmas dos pés curtos e dedos compridos além de membranas entre os dedos.', 'Caçada mortal todas as facções te caçam você é um corrompido e sofre de voracidade do abismo +1(para cada ataca aleatoriamente um ser vivo durante o dia)', 'Pode se deslocar em qualquer terreno como em terreno local, além disso pode respirar em baixo d\'água.'),
(3, 'Braço aberrantes', 'Seus braços são muito mais compridos e longos tendo mais um cotovelo invertido e ao invés de mãos ossos afiados no lugar das mãos. Isso lembra um \"Louva-Deus\"?', 'Caçada mortal todas as facções te caçam você é um corrompido e sofre de voracidade do abismo +1(para cada ataca aleatoriamente um ser vivo durante o dia) e não pode usar nenhum item que dependa das mãos.', 'Dano desarmado é de 2D4+2xForça seus ataques corpo a corpo e seus ataques alcançam até 3m.'),
(4, 'Couraça Repugnante', 'Você é coberto por placas de queratina e espinhos mas isso não é tudo você ainda é gosmento.', 'Caçada mortal todas as facções te caçam você é um corrompido e sofre de voracidade do abismo +1(para cada ataca aleatoriamente um ser vivo durante o dia) e incapaz de seduzir.', 'Não pode ser contido por correntes cordas ou amarras ao ser atacado reflete 1D4 de dano caso seja atacado corpo a corpo.');

-- --------------------------------------------------------

--
-- Estrutura para tabela `personagem_habilidades`
--

CREATE TABLE `personagem_habilidades` (
  `personagem_id` int(11) NOT NULL,
  `habilidade_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `personagem_magias`
--

CREATE TABLE `personagem_magias` (
  `personagem_id` int(11) NOT NULL,
  `magia_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `personagem_mutacoes`
--

CREATE TABLE `personagem_mutacoes` (
  `personagem_id` int(11) NOT NULL,
  `mutacao_id` int(11) NOT NULL,
  `data_adquirida` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `personagens`
--

CREATE TABLE `personagens` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `mesa_id` int(11) DEFAULT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo` enum('JOGADOR','NPC') NOT NULL,
  `escala_id` int(11) DEFAULT NULL,
  `caminho_id` int(11) DEFAULT NULL,
  `familia_id` int(11) DEFAULT NULL,
  `pv_atual` int(11) DEFAULT NULL,
  `ps_atual` int(11) DEFAULT NULL,
  `moedas_mercador` int(11) DEFAULT 0,
  `vigor` int(11) DEFAULT 0,
  `sanidade` int(11) DEFAULT 0,
  `resiliencia` int(11) DEFAULT 0,
  `mente` int(11) DEFAULT 0,
  `presenca` int(11) DEFAULT 0,
  `sabedoria` int(11) DEFAULT 0,
  `forca` int(11) DEFAULT 0,
  `pontaria` int(11) DEFAULT 0,
  `arcaismo` int(11) DEFAULT 0,
  `historia` text DEFAULT NULL,
  `status_social` varchar(100) DEFAULT 'Humano'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `criado_em` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `caminhos`
--
ALTER TABLE `caminhos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `caminho_habilidades`
--
ALTER TABLE `caminho_habilidades`
  ADD PRIMARY KEY (`id`),
  ADD KEY `caminho_id` (`caminho_id`),
  ADD KEY `habilidade_id` (`habilidade_id`),
  ADD KEY `escala_id` (`escala_id`);

--
-- Índices de tabela `caminho_magias`
--
ALTER TABLE `caminho_magias`
  ADD PRIMARY KEY (`caminho_id`,`magia_id`,`escala_id`),
  ADD KEY `magia_id` (`magia_id`),
  ADD KEY `escala_id` (`escala_id`);

--
-- Índices de tabela `corrompidos`
--
ALTER TABLE `corrompidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `familia_id` (`familia_id`),
  ADD KEY `escala` (`escala`);

--
-- Índices de tabela `distorcoes`
--
ALTER TABLE `distorcoes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `escalas`
--
ALTER TABLE `escalas`
  ADD PRIMARY KEY (`escala_id`);

--
-- Índices de tabela `familias`
--
ALTER TABLE `familias`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `habilidades`
--
ALTER TABLE `habilidades`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_habilidade` (`nome`,`tipo`,`origem`);

--
-- Índices de tabela `magias`
--
ALTER TABLE `magias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `escala_requerida` (`escala_requerida`);

--
-- Índices de tabela `mesas`
--
ALTER TABLE `mesas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_mesa_mestre` (`mestre_id`);

--
-- Índices de tabela `mesa_membros`
--
ALTER TABLE `mesa_membros`
  ADD PRIMARY KEY (`mesa_id`,`usuario_id`),
  ADD KEY `fk_membro_usuario` (`usuario_id`);

--
-- Índices de tabela `modificadores`
--
ALTER TABLE `modificadores`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `mutacoes`
--
ALTER TABLE `mutacoes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `personagem_habilidades`
--
ALTER TABLE `personagem_habilidades`
  ADD PRIMARY KEY (`personagem_id`,`habilidade_id`),
  ADD KEY `habilidade_id` (`habilidade_id`);

--
-- Índices de tabela `personagem_magias`
--
ALTER TABLE `personagem_magias`
  ADD PRIMARY KEY (`personagem_id`,`magia_id`),
  ADD KEY `magia_id` (`magia_id`);

--
-- Índices de tabela `personagem_mutacoes`
--
ALTER TABLE `personagem_mutacoes`
  ADD PRIMARY KEY (`personagem_id`,`mutacao_id`),
  ADD KEY `mutacao_id` (`mutacao_id`);

--
-- Índices de tabela `personagens`
--
ALTER TABLE `personagens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `escala_id` (`escala_id`),
  ADD KEY `caminho_id` (`caminho_id`),
  ADD KEY `familia_id` (`familia_id`),
  ADD KEY `fk_personagem_usuario` (`usuario_id`),
  ADD KEY `fk_personagem_mesa` (`mesa_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `caminhos`
--
ALTER TABLE `caminhos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `caminho_habilidades`
--
ALTER TABLE `caminho_habilidades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT de tabela `corrompidos`
--
ALTER TABLE `corrompidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `distorcoes`
--
ALTER TABLE `distorcoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `familias`
--
ALTER TABLE `familias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `habilidades`
--
ALTER TABLE `habilidades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=201;

--
-- AUTO_INCREMENT de tabela `magias`
--
ALTER TABLE `magias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `mesas`
--
ALTER TABLE `mesas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `modificadores`
--
ALTER TABLE `modificadores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `mutacoes`
--
ALTER TABLE `mutacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `personagens`
--
ALTER TABLE `personagens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `caminho_habilidades`
--
ALTER TABLE `caminho_habilidades`
  ADD CONSTRAINT `caminho_habilidades_ibfk_1` FOREIGN KEY (`caminho_id`) REFERENCES `caminhos` (`id`),
  ADD CONSTRAINT `caminho_habilidades_ibfk_2` FOREIGN KEY (`habilidade_id`) REFERENCES `habilidades` (`id`),
  ADD CONSTRAINT `caminho_habilidades_ibfk_3` FOREIGN KEY (`escala_id`) REFERENCES `escalas` (`escala_id`);

--
-- Restrições para tabelas `caminho_magias`
--
ALTER TABLE `caminho_magias`
  ADD CONSTRAINT `caminho_magias_ibfk_1` FOREIGN KEY (`caminho_id`) REFERENCES `caminhos` (`id`),
  ADD CONSTRAINT `caminho_magias_ibfk_2` FOREIGN KEY (`magia_id`) REFERENCES `magias` (`id`),
  ADD CONSTRAINT `caminho_magias_ibfk_3` FOREIGN KEY (`escala_id`) REFERENCES `escalas` (`escala_id`);

--
-- Restrições para tabelas `corrompidos`
--
ALTER TABLE `corrompidos`
  ADD CONSTRAINT `corrompidos_ibfk_1` FOREIGN KEY (`familia_id`) REFERENCES `familias` (`id`),
  ADD CONSTRAINT `corrompidos_ibfk_2` FOREIGN KEY (`escala`) REFERENCES `escalas` (`escala_id`);

--
-- Restrições para tabelas `magias`
--
ALTER TABLE `magias`
  ADD CONSTRAINT `magias_ibfk_1` FOREIGN KEY (`escala_requerida`) REFERENCES `escalas` (`escala_id`);

--
-- Restrições para tabelas `mesas`
--
ALTER TABLE `mesas`
  ADD CONSTRAINT `fk_mesa_mestre` FOREIGN KEY (`mestre_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `mesa_membros`
--
ALTER TABLE `mesa_membros`
  ADD CONSTRAINT `fk_membro_mesa` FOREIGN KEY (`mesa_id`) REFERENCES `mesas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_membro_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `personagem_habilidades`
--
ALTER TABLE `personagem_habilidades`
  ADD CONSTRAINT `personagem_habilidades_ibfk_1` FOREIGN KEY (`personagem_id`) REFERENCES `personagens` (`id`),
  ADD CONSTRAINT `personagem_habilidades_ibfk_2` FOREIGN KEY (`habilidade_id`) REFERENCES `habilidades` (`id`);

--
-- Restrições para tabelas `personagem_magias`
--
ALTER TABLE `personagem_magias`
  ADD CONSTRAINT `personagem_magias_ibfk_1` FOREIGN KEY (`personagem_id`) REFERENCES `personagens` (`id`),
  ADD CONSTRAINT `personagem_magias_ibfk_2` FOREIGN KEY (`magia_id`) REFERENCES `magias` (`id`);

--
-- Restrições para tabelas `personagem_mutacoes`
--
ALTER TABLE `personagem_mutacoes`
  ADD CONSTRAINT `personagem_mutacoes_ibfk_1` FOREIGN KEY (`personagem_id`) REFERENCES `personagens` (`id`),
  ADD CONSTRAINT `personagem_mutacoes_ibfk_2` FOREIGN KEY (`mutacao_id`) REFERENCES `mutacoes` (`id`);

--
-- Restrições para tabelas `personagens`
--
ALTER TABLE `personagens`
  ADD CONSTRAINT `fk_personagem_mesa` FOREIGN KEY (`mesa_id`) REFERENCES `mesas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_personagem_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `personagens_ibfk_1` FOREIGN KEY (`escala_id`) REFERENCES `escalas` (`escala_id`),
  ADD CONSTRAINT `personagens_ibfk_2` FOREIGN KEY (`caminho_id`) REFERENCES `caminhos` (`id`),
  ADD CONSTRAINT `personagens_ibfk_3` FOREIGN KEY (`familia_id`) REFERENCES `familias` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
