-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 28/11/2026 às 19:47
-- Versão do servidor: 10.11.19-MariaDB
-- Versão do PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `ravia_db`
--

DELIMITER $$
--
-- Funções
--
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_estoque` (`p_produto_id` INT) RETURNS INT(11) READS SQL DATA BEGIN
    DECLARE v_entradas INT DEFAULT 0;
    DECLARE v_saidas INT DEFAULT 0;
    DECLARE v_acertos INT DEFAULT 0;

    -- Entradas de estoque
    SELECT COALESCE(SUM(quantidade), 0)
    INTO v_entradas
    FROM entrada_estoque
    WHERE produto_id = p_produto_id;

    -- Saídas somente de vendas ativas
    SELECT COALESCE(SUM(iv.quantidade), 0)
    INTO v_saidas
    FROM item_venda iv
    INNER JOIN venda v
        ON v.num_venda = iv.num_venda
    WHERE iv.num_produto = p_produto_id
      AND v.situacao = 'ATIVA';

    -- Acertos de estoque
    SELECT COALESCE(SUM(quantidade), 0)
    INTO v_acertos
    FROM acerto_estoque_item
    WHERE produto_id = p_produto_id;

    RETURN v_entradas + v_acertos - v_saidas;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `acerto_estoque`
--

CREATE TABLE `acerto_estoque` (
  `id` int(11) NOT NULL,
  `data_emissao` date NOT NULL,
  `usuario_id` varchar(128) DEFAULT NULL,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `acerto_estoque`
--

INSERT INTO `acerto_estoque` (`id`, `data_emissao`, `usuario_id`, `criado_em`) VALUES
(4, '2026-11-28', 'xBW3E0jhAec0iBvwGX3nlLHRluw2', '2026-11-28 12:30:22');

-- --------------------------------------------------------

--
-- Estrutura para tabela `acerto_estoque_item`
--

CREATE TABLE `acerto_estoque_item` (
  `id` int(11) NOT NULL,
  `acerto_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `acerto_estoque_item`
--

INSERT INTO `acerto_estoque_item` (`id`, `acerto_id`, `produto_id`, `quantidade`) VALUES
(4, 4, 45, 2);

-- --------------------------------------------------------

--
-- Estrutura para tabela `categoria`
--

CREATE TABLE `categoria` (
  `codigo` int(11) NOT NULL,
  `descricao` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `categoria`
--

INSERT INTO `categoria` (`codigo`, `descricao`) VALUES
(1, 'Calcinhas'),
(6, 'Camisolas'),
(3, 'Conjuntos'),
(4, 'Cuecas'),
(5, 'Pijamas'),
(2, 'Sutiãs');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cliente`
--

CREATE TABLE `cliente` (
  `codigo` int(11) NOT NULL,
  `nome` varchar(60) NOT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  `cpf` varchar(14) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `cep` varchar(9) DEFAULT NULL,
  `endereco` varchar(100) DEFAULT NULL,
  `numero` varchar(10) DEFAULT NULL,
  `bairro` varchar(60) DEFAULT NULL,
  `cidade` varchar(60) DEFAULT NULL,
  `usuario_id` varchar(128) DEFAULT NULL COMMENT 'UID do usuário do Firebase que cadastrou',
  `ativo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cliente`
--

INSERT INTO `cliente` (`codigo`, `nome`, `telefone`, `cpf`, `email`, `cep`, `endereco`, `numero`, `bairro`, `cidade`, `usuario_id`, `ativo`) VALUES
(1, 'Ana Almeida Lima', '(44) 90000-1000', '56088547308', 'cliente.teste001@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 0),
(2, 'Bruno Barbosa Oliveira', '(44) 90000-1001', '79285115764', 'cliente.teste002@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(3, 'Camila Cardoso Santos', '(44) 90000-1002', '40457309237', 'cliente.teste003@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(4, 'Daniel Dias Barbosa', '(44) 90000-1003', '94816602224', 'cliente.teste004@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(5, 'Eduarda Esteves Esteves', '(44) 90000-1004', '98663417047', 'cliente.teste005@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(6, 'Felipe Ferreira Lima', '(44) 90000-1005', '10378092200', 'cliente.teste006@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 1),
(7, 'Gabriela Gomes Oliveira', '(44) 90000-1006', '93677503663', 'cliente.teste007@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(8, 'Henrique Lima Santos', '(44) 90000-1007', '46016311227', 'cliente.teste008@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(9, 'Isabela Martins Barbosa', '(44) 90000-1008', '52085239498', 'cliente.teste009@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(10, 'João Nascimento Esteves', '(44) 90000-1009', '85143482569', 'cliente.teste010@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(11, 'Karina Oliveira Lima', '(44) 90000-1010', '26801903519', 'cliente.teste011@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 0),
(12, 'Lucas Pereira Oliveira', '(44) 90000-1011', '11069453102', 'cliente.teste012@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(13, 'Mariana Ribeiro Santos', '(44) 90000-1012', '76593195740', 'cliente.teste013@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(14, 'Nicolas Santos Barbosa', '(44) 90000-1013', '84715750198', 'cliente.teste014@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(15, 'Olívia Vieira Esteves', '(44) 90000-1014', '83574398700', 'cliente.teste015@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(16, 'Paulo Almeida Lima', '(44) 90000-1015', '62569599735', 'cliente.teste016@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 1),
(17, 'Rafaela Barbosa Oliveira', '(44) 90000-1016', '93854191294', 'cliente.teste017@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(18, 'Sofia Cardoso Santos', '(44) 90000-1017', '58917510205', 'cliente.teste018@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(19, 'Thiago Dias Barbosa', '(44) 90000-1018', '29581434143', 'cliente.teste019@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(20, 'Victória Esteves Esteves', '(44) 90000-1019', '38074328503', 'cliente.teste020@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(21, 'Ana Gomes Lima', '(44) 90000-1020', '77386502656', 'cliente.teste021@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 0),
(22, 'Bruno Lima Oliveira', '(44) 90000-1021', '87303603905', 'cliente.teste022@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(23, 'Camila Martins Santos', '(44) 90000-1022', '94872114620', 'cliente.teste023@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(24, 'Daniel Nascimento Barbosa', '(44) 90000-1023', '73119459763', 'cliente.teste024@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(25, 'Eduarda Oliveira Esteves', '(44) 90000-1024', '29043285218', 'cliente.teste025@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(26, 'Felipe Pereira Lima', '(44) 90000-1025', '26123173251', 'cliente.teste026@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 1),
(27, 'Gabriela Ribeiro Oliveira', '(44) 90000-1026', '56466426122', 'cliente.teste027@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(28, 'Henrique Santos Santos', '(44) 90000-1027', '63946267750', 'cliente.teste028@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(29, 'Isabela Vieira Barbosa', '(44) 90000-1028', '13618669771', 'cliente.teste029@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(30, 'João Almeida Esteves', '(44) 90000-1029', '71880559986', 'cliente.teste030@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(31, 'Karina Barbosa Lima', '(44) 90000-1030', '27720913175', 'cliente.teste031@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 0),
(32, 'Lucas Cardoso Oliveira', '(44) 90000-1031', '90667515097', 'cliente.teste032@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(33, 'Mariana Dias Santos', '(44) 90000-1032', '16363048346', 'cliente.teste033@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(34, 'Nicolas Esteves Barbosa', '(44) 90000-1033', '73097055649', 'cliente.teste034@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(35, 'Olívia Ferreira Esteves', '(44) 90000-1034', '77165471863', 'cliente.teste035@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(36, 'Paulo Gomes Lima', '(44) 90000-1035', '22482162971', 'cliente.teste036@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 1),
(37, 'Rafaela Lima Oliveira', '(44) 90000-1036', '22472039301', 'cliente.teste037@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(38, 'Sofia Martins Santos', '(44) 90000-1037', '49181485905', 'cliente.teste038@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(39, 'Thiago Nascimento Barbosa', '(44) 90000-1038', '86100708167', 'cliente.teste039@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(40, 'Victória Oliveira Esteves', '(44) 90000-1039', '57948209000', 'cliente.teste040@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(41, 'Ana Ribeiro Lima', '(44) 90000-1040', '90194744728', 'cliente.teste041@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 0),
(42, 'Bruno Santos Oliveira', '(44) 90000-1041', '84853055231', 'cliente.teste042@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(43, 'Camila Vieira Santos', '(44) 90000-1042', '36444914884', 'cliente.teste043@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(44, 'Daniel Almeida Barbosa', '(44) 90000-1043', '30260158062', 'cliente.teste044@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(45, 'Eduarda Barbosa Esteves', '(44) 90000-1044', '40380778963', 'cliente.teste045@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(46, 'Felipe Cardoso Lima', '(44) 90000-1045', '00516886380', 'cliente.teste046@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 1),
(47, 'Gabriela Dias Oliveira', '(44) 90000-1046', '97276459250', 'cliente.teste047@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(48, 'Henrique Esteves Santos', '(44) 90000-1047', '60735878803', 'cliente.teste048@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(49, 'Isabela Ferreira Barbosa', '(44) 90000-1048', '19199207907', 'cliente.teste049@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(50, 'João Gomes Esteves', '(44) 90000-1049', '75750728102', 'cliente.teste050@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(51, 'Karina Lima Lima', '(44) 90000-1050', '93771361214', 'cliente.teste051@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 0),
(52, 'Lucas Martins Oliveira', '(44) 90000-1051', '39565193021', 'cliente.teste052@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(53, 'Mariana Nascimento Santos', '(44) 90000-1052', '41171950268', 'cliente.teste053@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(54, 'Nicolas Oliveira Barbosa', '(44) 90000-1053', '84951978474', 'cliente.teste054@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(55, 'Olívia Pereira Esteves', '(44) 90000-1054', '48476534086', 'cliente.teste055@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(56, 'Paulo Ribeiro Lima', '(44) 90000-1055', '72077909536', 'cliente.teste056@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 1),
(57, 'Rafaela Santos Oliveira', '(44) 90000-1056', '85160226508', 'cliente.teste057@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(58, 'Sofia Vieira Santos', '(44) 90000-1057', '56602009907', 'cliente.teste058@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(59, 'Thiago Almeida Barbosa', '(44) 90000-1058', '86090964751', 'cliente.teste059@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(60, 'Victória Barbosa Esteves', '(44) 90000-1059', '77740011584', 'cliente.teste060@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(61, 'Ana Dias Lima', '(44) 90000-1060', '27060649433', 'cliente.teste061@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 0),
(62, 'Bruno Esteves Oliveira', '(44) 90000-1061', '28621074338', 'cliente.teste062@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(63, 'Camila Ferreira Santos', '(44) 90000-1062', '95286009999', 'cliente.teste063@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(64, 'Daniel Gomes Barbosa', '(44) 90000-1063', '53067906152', 'cliente.teste064@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(65, 'Eduarda Lima Esteves', '(44) 90000-1064', '26333834912', 'cliente.teste065@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(66, 'Felipe Martins Lima', '(44) 90000-1065', '33944019164', 'cliente.teste066@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 1),
(67, 'Gabriela Nascimento Oliveira', '(44) 90000-1066', '15450116560', 'cliente.teste067@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(68, 'Henrique Oliveira Santos', '(44) 90000-1067', '51718419775', 'cliente.teste068@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(69, 'Isabela Pereira Barbosa', '(44) 90000-1068', '28547455400', 'cliente.teste069@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(70, 'João Ribeiro Esteves', '(44) 90000-1069', '41772722219', 'cliente.teste070@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(71, 'Karina Santos Lima', '(44) 90000-1070', '34314089741', 'cliente.teste071@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 0),
(72, 'Lucas Vieira Oliveira', '(44) 90000-1071', '20999386441', 'cliente.teste072@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(73, 'Mariana Almeida Santos', '(44) 90000-1072', '52452233099', 'cliente.teste073@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(74, 'Nicolas Barbosa Barbosa', '(44) 90000-1073', '72299425942', 'cliente.teste074@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(75, 'Olívia Cardoso Esteves', '(44) 90000-1074', '86894522227', 'cliente.teste075@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(76, 'Paulo Dias Lima', '(44) 90000-1075', '49721546089', 'cliente.teste076@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 1),
(77, 'Rafaela Esteves Oliveira', '(44) 90000-1076', '78277807414', 'cliente.teste077@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(78, 'Sofia Ferreira Santos', '(44) 90000-1077', '99261966918', 'cliente.teste078@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(79, 'Thiago Gomes Barbosa', '(44) 90000-1078', '49140354997', 'cliente.teste079@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(80, 'Victória Lima Esteves', '(44) 90000-1079', '81994468971', 'cliente.teste080@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(81, 'Aurora Moda Ltda', '(44) 90000-1080', '06688844000153', 'cliente.teste081@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 0),
(82, 'Bella Essência Ltda', '(44) 90000-1081', '86145794000105', 'cliente.teste082@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(83, 'Vila Serena Ltda', '(44) 90000-1082', '49171841000150', 'cliente.teste083@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(84, 'Flor de Seda Ltda', '(44) 90000-1083', '89499088000141', 'cliente.teste084@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(85, 'Luna Boutique Ltda', '(44) 90000-1084', '38788805000114', 'cliente.teste085@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(86, 'Casa Amora Ltda', '(44) 90000-1085', '71652352000170', 'cliente.teste086@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 1),
(87, 'Estilo Nobre Ltda', '(44) 90000-1086', '31621036000116', 'cliente.teste087@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(88, 'Ateliê Primavera Ltda', '(44) 90000-1087', '72444385000197', 'cliente.teste088@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(89, 'Encanto Feminino Ltda', '(44) 90000-1088', '28481975000106', 'cliente.teste089@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(90, 'Rosa do Vale Ltda', '(44) 90000-1089', '19423994000187', 'cliente.teste090@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(91, 'Sol de Algodão Ltda', '(44) 90000-1090', '62705281000135', 'cliente.teste091@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 0),
(92, 'Brisa Moda Ltda', '(44) 90000-1091', '01903198000186', 'cliente.teste092@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(93, 'Jardim Íntimo Ltda', '(44) 90000-1092', '87572253000118', 'cliente.teste093@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(94, 'Viva Estilo Ltda', '(44) 90000-1093', '51263165000197', 'cliente.teste094@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 1),
(95, 'Ponto Elegante Ltda', '(44) 90000-1094', '97173419000187', 'cliente.teste095@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 1),
(96, 'Essência Urbana Ltda', '(44) 90000-1095', '65021900000160', 'cliente.teste096@example.invalid', NULL, NULL, NULL, NULL, 'Cianorte', NULL, 1),
(97, 'Lua Clara Ltda', '(44) 90000-1096', '00385594000104', 'cliente.teste097@example.invalid', NULL, NULL, NULL, NULL, 'Maringá', NULL, 1),
(98, 'Mar de Rosas Ltda', '(44) 90000-1097', '71337340000150', 'cliente.teste098@example.invalid', NULL, NULL, NULL, NULL, 'Umuarama', NULL, 1),
(99, 'Nova Trama Ltda', '(44) 90000-1098', '07773881000122', 'cliente.teste099@example.invalid', NULL, NULL, NULL, NULL, 'Campo Mourão', NULL, 0),
(100, 'Dalia Comercio Ltda', '(44) 90000-1099', '28357584000176', 'cliente.teste100@example.invalid', NULL, NULL, NULL, NULL, 'Paranavaí', NULL, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `configuracao_sistema`
--

CREATE TABLE `configuracao_sistema` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `cliente_padrao_codigo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `configuracao_sistema`
--

INSERT INTO `configuracao_sistema` (`id`, `cliente_padrao_codigo`) VALUES
(1, 99);

-- --------------------------------------------------------

--
-- Estrutura para tabela `entrada_estoque`
--

CREATE TABLE `entrada_estoque` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `data_entrada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `entrada_estoque`
--

INSERT INTO `entrada_estoque` (`id`, `produto_id`, `quantidade`, `data_entrada`) VALUES
(271, 1, 15, '2026-11-28 12:24:22'),
(272, 2, 20, '2026-11-28 12:24:22'),
(273, 3, 25, '2026-11-28 12:24:22'),
(274, 4, 30, '2026-11-28 12:24:22'),
(275, 5, 15, '2026-11-28 12:24:22'),
(276, 6, 20, '2026-11-28 12:24:22'),
(277, 7, 25, '2026-11-28 12:24:22'),
(278, 8, 30, '2026-11-28 12:24:22'),
(279, 9, 15, '2026-11-28 12:24:22'),
(280, 10, 20, '2026-11-28 12:24:22'),
(281, 11, 25, '2026-11-28 12:24:22'),
(282, 12, 30, '2026-11-28 12:24:22'),
(283, 13, 15, '2026-11-28 12:24:22'),
(284, 14, 20, '2026-11-28 12:24:22'),
(285, 15, 25, '2026-11-28 12:24:22'),
(286, 16, 30, '2026-11-28 12:24:22'),
(287, 17, 15, '2026-11-28 12:24:22'),
(288, 18, 20, '2026-11-28 12:24:22'),
(289, 19, 25, '2026-11-28 12:24:22'),
(290, 20, 30, '2026-11-28 12:24:22'),
(291, 21, 15, '2026-11-28 12:24:22'),
(292, 22, 20, '2026-11-28 12:24:22'),
(293, 23, 25, '2026-11-28 12:24:22'),
(294, 24, 30, '2026-11-28 12:24:22'),
(295, 25, 15, '2026-11-28 12:24:22'),
(296, 26, 20, '2026-11-28 12:24:22'),
(297, 27, 25, '2026-11-28 12:24:22'),
(298, 28, 30, '2026-11-28 12:24:22'),
(299, 29, 15, '2026-11-28 12:24:22'),
(300, 30, 20, '2026-11-28 12:24:22'),
(301, 31, 25, '2026-11-28 12:24:22'),
(302, 32, 30, '2026-11-28 12:24:22'),
(303, 33, 15, '2026-11-28 12:24:22'),
(304, 34, 20, '2026-11-28 12:24:22'),
(305, 35, 25, '2026-11-28 12:24:22'),
(306, 36, 30, '2026-11-28 12:24:22'),
(307, 37, 15, '2026-11-28 12:24:22'),
(308, 38, 20, '2026-11-28 12:24:22'),
(309, 39, 25, '2026-11-28 12:24:22'),
(310, 40, 30, '2026-11-28 12:24:22'),
(311, 41, 15, '2026-11-28 12:24:22'),
(312, 42, 20, '2026-11-28 12:24:22'),
(313, 43, 25, '2026-11-28 12:24:22'),
(314, 44, 30, '2026-11-28 12:24:22'),
(315, 45, 15, '2026-11-28 12:24:22');

-- --------------------------------------------------------

--
-- Estrutura para tabela `funcionario`
--

CREATE TABLE `funcionario` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `cpf` varchar(14) DEFAULT NULL,
  `cargo` varchar(60) DEFAULT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `data_admissao` date DEFAULT NULL,
  `salario` decimal(10,2) NOT NULL DEFAULT 0.00,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `usuario_id` varchar(128) DEFAULT NULL COMMENT 'UID do usuário do Firebase que cadastrou',
  `cep` varchar(10) DEFAULT NULL,
  `endereco` varchar(200) DEFAULT NULL,
  `numero` varchar(10) DEFAULT NULL,
  `bairro` varchar(100) DEFAULT NULL,
  `cidade` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `funcionario`
--

INSERT INTO `funcionario` (`id`, `nome`, `cpf`, `cargo`, `telefone`, `email`, `data_admissao`, `salario`, `ativo`, `criado_em`, `usuario_id`, `cep`, `endereco`, `numero`, `bairro`, `cidade`) VALUES
(1, 'Lucas Martins Pereira', '111.222.333-44', 'Gerente', '(44) 99111-2233', 'lucas.pereira@ravia.com', '2024-03-04', 4500.00, 1, '2026-10-20 23:27:50', NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'Mariana Alves Costa', '222.333.444-55', 'Vendedora', '(44) 98822-3344', 'mariana.costa@ravia.com', '2024-08-12', 2200.00, 1, '2026-10-20 23:27:50', NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Thiago Ramos Silva', '333.444.555-66', 'Vendedor', '(44) 99933-4455', 'thiago.silva@ravia.com', '2025-01-20', 2200.00, 1, '2026-10-20 23:27:50', NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'Camila Rodrigues Lopes', '13801502996', 'Caixa', '44987445566', 'camila.lopes@ravia.com', '2025-06-02', 1950.00, 0, '2026-10-20 23:27:50', NULL, '', '', '', '', ''),
(5, 'Eduardo Santos Barros', '555.666.777-88', 'Estoquista', '(44) 99655-6677', 'eduardo.barros@ravia.com', '2025-11-17', 1850.00, 0, '2026-10-20 23:27:50', NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `item_venda`
--

CREATE TABLE `item_venda` (
  `num_venda` int(11) NOT NULL,
  `num_produto` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `desconto_valor` decimal(10,2) NOT NULL DEFAULT 0.00,
  `desconto_percentual` decimal(5,2) NOT NULL DEFAULT 0.00,
  `acrescimo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `subtotal_item` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Acionadores `item_venda`
--
DELIMITER $$
CREATE TRIGGER `trg_item_venda_baixa_estoque` BEFORE INSERT ON `item_venda` FOR EACH ROW BEGIN
 DECLARE v_id INT DEFAULT NULL;
 DECLARE v_saldo INT DEFAULT 0;
 IF NEW.quantidade<=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Quantidade deve ser maior que zero'; END IF;
 SELECT id INTO v_id FROM produto WHERE id=NEW.num_produto FOR UPDATE;
 IF v_id IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Produto inexistente'; END IF;
 SET v_saldo=fn_estoque(NEW.num_produto);
 IF v_saldo<NEW.quantidade THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Estoque insuficiente'; END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `movimento_estoque`
--

CREATE TABLE `movimento_estoque` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `tipo` enum('E','S') NOT NULL,
  `quantidade` int(11) NOT NULL,
  `origem` varchar(30) NOT NULL,
  `referencia_id` int(11) DEFAULT NULL,
  `data_movimento` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `movimento_financeiro`
--

CREATE TABLE `movimento_financeiro` (
  `id` int(11) NOT NULL,
  `num_venda` int(11) NOT NULL,
  `tipo` enum('ENTRADA','SAIDA') NOT NULL,
  `forma_pagamento` enum('DINHEIRO','PIX','CARTAO_DEBITO','CARTAO_CREDITO') NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_movimento` date NOT NULL,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produto`
--

CREATE TABLE `produto` (
  `id` int(11) NOT NULL,
  `nome` varchar(150) NOT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `valor_custo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `valor_venda` decimal(10,2) NOT NULL DEFAULT 0.00,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `usuario_id` varchar(128) DEFAULT NULL COMMENT 'UID do usuário do Firebase que cadastrou',
  `ativo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produto`
--

INSERT INTO `produto` (`id`, `nome`, `descricao`, `categoria`, `valor_custo`, `valor_venda`, `criado_em`, `usuario_id`, `ativo`) VALUES
(1, 'Calcinha de Algodão Preta P', 'Algodão confortável para uso diário', 'Calcinhas', 8.00, 19.90, '2026-11-28 15:24:22', NULL, 1),
(2, 'Calcinha de Algodão Preta M', 'Algodão confortável para uso diário', 'Calcinhas', 8.00, 19.90, '2026-11-28 15:24:22', NULL, 1),
(3, 'Calcinha de Algodão Preta G', 'Algodão confortável para uso diário', 'Calcinhas', 8.00, 19.90, '2026-11-28 15:24:22', NULL, 1),
(4, 'Calcinha de Algodão Bege P', 'Algodão confortável para uso diário', 'Calcinhas', 8.00, 19.90, '2026-11-28 15:24:22', NULL, 1),
(5, 'Calcinha de Algodão Bege M', 'Algodão confortável para uso diário', 'Calcinhas', 8.00, 19.90, '2026-11-28 15:24:22', NULL, 1),
(6, 'Calcinha de Algodão Bege G', 'Algodão confortável para uso diário', 'Calcinhas', 8.00, 19.90, '2026-11-28 15:24:22', NULL, 1),
(7, 'Calcinha de Renda Preta P', 'Renda macia com forro de algodão', 'Calcinhas', 12.00, 29.90, '2026-11-28 15:24:22', NULL, 1),
(8, 'Calcinha de Renda Preta M', 'Renda macia com forro de algodão', 'Calcinhas', 12.00, 29.90, '2026-11-28 15:24:22', NULL, 1),
(9, 'Calcinha de Renda Preta G', 'Renda macia com forro de algodão', 'Calcinhas', 12.00, 29.90, '2026-11-28 15:24:22', NULL, 1),
(10, 'Calcinha de Renda Vermelha P', 'Renda macia com forro de algodão', 'Calcinhas', 12.00, 29.90, '2026-11-28 15:24:22', NULL, 1),
(11, 'Calcinha de Renda Vermelha M', 'Renda macia com forro de algodão', 'Calcinhas', 12.00, 29.90, '2026-11-28 15:24:22', NULL, 1),
(12, 'Calcinha de Renda Vermelha G', 'Renda macia com forro de algodão', 'Calcinhas', 12.00, 29.90, '2026-11-28 15:24:22', NULL, 1),
(13, 'Calcinha Sem Costura Bege P', 'Microfibra sem costura', 'Calcinhas', 10.00, 24.90, '2026-11-28 15:24:22', NULL, 1),
(14, 'Calcinha Sem Costura Bege M', 'Microfibra sem costura', 'Calcinhas', 10.00, 24.90, '2026-11-28 15:24:22', NULL, 1),
(15, 'Calcinha Sem Costura Bege G', 'Microfibra sem costura', 'Calcinhas', 10.00, 24.90, '2026-11-28 15:24:22', NULL, 1),
(16, 'Sutiã com Bojo Preto P', 'Bojo e alças reguláveis', 'Sutiãs', 24.00, 59.90, '2026-11-28 15:24:22', NULL, 1),
(17, 'Sutiã com Bojo Preto M', 'Bojo e alças reguláveis', 'Sutiãs', 24.00, 59.90, '2026-11-28 15:24:22', NULL, 1),
(18, 'Sutiã com Bojo Preto G', 'Bojo e alças reguláveis', 'Sutiãs', 24.00, 59.90, '2026-11-28 15:24:22', NULL, 1),
(19, 'Sutiã com Bojo Bege P', 'Bojo e alças reguláveis', 'Sutiãs', 24.00, 59.90, '2026-11-28 15:24:22', NULL, 1),
(20, 'Sutiã com Bojo Bege M', 'Bojo e alças reguláveis', 'Sutiãs', 24.00, 59.90, '2026-11-28 15:24:22', NULL, 1),
(21, 'Sutiã com Bojo Bege G', 'Bojo e alças reguláveis', 'Sutiãs', 24.00, 59.90, '2026-11-28 15:24:22', NULL, 1),
(22, 'Sutiã sem Bojo Branco P', 'Modelo leve sem bojo', 'Sutiãs', 19.00, 44.90, '2026-11-28 15:24:22', NULL, 1),
(23, 'Sutiã sem Bojo Branco M', 'Modelo leve sem bojo', 'Sutiãs', 19.00, 44.90, '2026-11-28 15:24:22', NULL, 1),
(24, 'Sutiã sem Bojo Branco G', 'Modelo leve sem bojo', 'Sutiãs', 19.00, 44.90, '2026-11-28 15:24:22', NULL, 1),
(25, 'Conjunto de Lingerie Preto P', 'Sutiã e calcinha em renda', 'Conjuntos', 35.00, 89.90, '2026-11-28 15:24:22', NULL, 1),
(26, 'Conjunto de Lingerie Preto M', 'Sutiã e calcinha em renda', 'Conjuntos', 35.00, 89.90, '2026-11-28 15:24:22', NULL, 1),
(27, 'Conjunto de Lingerie Preto G', 'Sutiã e calcinha em renda', 'Conjuntos', 35.00, 89.90, '2026-11-28 15:24:22', NULL, 1),
(28, 'Conjunto de Lingerie Rosa P', 'Sutiã e calcinha em renda', 'Conjuntos', 35.00, 89.90, '2026-11-28 15:24:22', NULL, 1),
(29, 'Conjunto de Lingerie Rosa M', 'Sutiã e calcinha em renda', 'Conjuntos', 35.00, 89.90, '2026-11-28 15:24:22', NULL, 1),
(30, 'Conjunto de Lingerie Rosa G', 'Sutiã e calcinha em renda', 'Conjuntos', 35.00, 89.90, '2026-11-28 15:24:22', NULL, 1),
(31, 'Cueca Boxer Preta P', 'Algodão com elastano', 'Cuecas', 13.00, 32.90, '2026-11-28 15:24:22', NULL, 1),
(32, 'Cueca Boxer Preta M', 'Algodão com elastano', 'Cuecas', 13.00, 32.90, '2026-11-28 15:24:22', NULL, 1),
(33, 'Cueca Boxer Preta G', 'Algodão com elastano', 'Cuecas', 13.00, 32.90, '2026-11-28 15:24:22', NULL, 1),
(34, 'Cueca Boxer Cinza P', 'Algodão com elastano', 'Cuecas', 13.00, 32.90, '2026-11-28 15:24:22', NULL, 1),
(35, 'Cueca Boxer Cinza M', 'Algodão com elastano', 'Cuecas', 13.00, 32.90, '2026-11-28 15:24:22', NULL, 1),
(36, 'Cueca Boxer Cinza G', 'Algodão com elastano', 'Cuecas', 13.00, 32.90, '2026-11-28 15:24:22', NULL, 1),
(37, 'Cueca Slip Azul P', 'Algodão com elástico confortável', 'Cuecas', 9.00, 22.90, '2026-11-28 15:24:22', NULL, 1),
(38, 'Cueca Slip Azul M', 'Algodão com elástico confortável', 'Cuecas', 9.00, 22.90, '2026-11-28 15:24:22', NULL, 1),
(39, 'Cueca Slip Azul G', 'Algodão com elástico confortável', 'Cuecas', 9.00, 22.90, '2026-11-28 15:24:22', NULL, 1),
(40, 'Pijama Feminino Curto Rosa P', 'Conjunto de camiseta e short', 'Pijamas', 32.00, 79.90, '2026-11-28 15:24:22', NULL, 1),
(41, 'Pijama Feminino Curto Rosa M', 'Conjunto de camiseta e short', 'Pijamas', 32.00, 79.90, '2026-11-28 15:24:22', NULL, 1),
(42, 'Pijama Feminino Curto Rosa G', 'Conjunto de camiseta e short', 'Pijamas', 32.00, 79.90, '2026-11-28 15:24:22', NULL, 1),
(43, 'Camisola de Cetim Preta P', 'Cetim leve com alças reguláveis', 'Camisolas', 29.00, 69.90, '2026-11-28 15:24:22', NULL, 0),
(44, 'Camisola de Cetim Preta M', 'Cetim leve com alças reguláveis', 'Calcinhas', 32.32, 69.90, '2026-11-28 15:24:22', NULL, 0),
(45, 'Camisola de Cetim Preta G', 'Cetim leve com alças reguláveis', 'Camisolas', 29.00, 69.90, '2026-11-28 15:24:22', NULL, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario`
--

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuario`
--

INSERT INTO `usuario` (`id`, `nome`, `email`, `senha`, `criado_em`) VALUES
(1, 'Usuário Teste', 'teste@ravia.com', '$2y$10$BtZezl2WfoHdYpmKWMghMOfx6.Oi7bFZ9cswOHfVI5aeA7PoJNCMa', '2026-10-20 23:27:50');

-- --------------------------------------------------------

--
-- Estrutura para tabela `venda`
--

CREATE TABLE `venda` (
  `num_venda` int(11) NOT NULL,
  `data_venda` datetime NOT NULL DEFAULT current_timestamp(),
  `num_cliente` int(11) DEFAULT NULL,
  `num_funcionario` int(11) DEFAULT NULL,
  `desconto_valor` decimal(10,2) NOT NULL DEFAULT 0.00,
  `desconto_percentual` decimal(5,2) NOT NULL DEFAULT 0.00,
  `acrescimo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `valor_total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `observacao` varchar(500) DEFAULT NULL,
  `situacao` enum('ATIVA','CANCELADA') NOT NULL DEFAULT 'ATIVA',
  `cancelada_em` datetime DEFAULT NULL,
  `cancelada_por` varchar(128) DEFAULT NULL,
  `motivo_cancelamento` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `acerto_estoque`
--
ALTER TABLE `acerto_estoque`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_acerto_data` (`data_emissao`);

--
-- Índices de tabela `acerto_estoque_item`
--
ALTER TABLE `acerto_estoque_item`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_acerto_item_acerto` (`acerto_id`),
  ADD KEY `idx_acerto_produto` (`produto_id`);

--
-- Índices de tabela `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`codigo`),
  ADD UNIQUE KEY `descricao` (`descricao`);

--
-- Índices de tabela `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`codigo`),
  ADD KEY `idx_cliente_usuario` (`usuario_id`);

--
-- Índices de tabela `configuracao_sistema`
--
ALTER TABLE `configuracao_sistema`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `entrada_estoque`
--
ALTER TABLE `entrada_estoque`
  ADD PRIMARY KEY (`id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `funcionario`
--
ALTER TABLE `funcionario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_funcionario_cpf` (`cpf`),
  ADD KEY `idx_funcionario_usuario` (`usuario_id`);

--
-- Índices de tabela `item_venda`
--
ALTER TABLE `item_venda`
  ADD PRIMARY KEY (`num_venda`,`num_produto`),
  ADD KEY `fk_item_venda_produto` (`num_produto`);

--
-- Índices de tabela `movimento_estoque`
--
ALTER TABLE `movimento_estoque`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_movimento_produto` (`produto_id`);

--
-- Índices de tabela `movimento_financeiro`
--
ALTER TABLE `movimento_financeiro`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_financeiro_data` (`data_movimento`),
  ADD KEY `idx_financeiro_venda` (`num_venda`);

--
-- Índices de tabela `produto`
--
ALTER TABLE `produto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_produto_usuario` (`usuario_id`);

--
-- Índices de tabela `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `venda`
--
ALTER TABLE `venda`
  ADD PRIMARY KEY (`num_venda`),
  ADD KEY `fk_venda_cliente` (`num_cliente`),
  ADD KEY `idx_venda_funcionario` (`num_funcionario`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `acerto_estoque`
--
ALTER TABLE `acerto_estoque`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `acerto_estoque_item`
--
ALTER TABLE `acerto_estoque_item`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `categoria`
--
ALTER TABLE `categoria`
  MODIFY `codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `cliente`
--
ALTER TABLE `cliente`
  MODIFY `codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT de tabela `entrada_estoque`
--
ALTER TABLE `entrada_estoque`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=316;

--
-- AUTO_INCREMENT de tabela `funcionario`
--
ALTER TABLE `funcionario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `movimento_estoque`
--
ALTER TABLE `movimento_estoque`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `movimento_financeiro`
--
ALTER TABLE `movimento_financeiro`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produto`
--
ALTER TABLE `produto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=271;

--
-- AUTO_INCREMENT de tabela `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `venda`
--
ALTER TABLE `venda`
  MODIFY `num_venda` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `acerto_estoque_item`
--
ALTER TABLE `acerto_estoque_item`
  ADD CONSTRAINT `fk_acerto_item_acerto` FOREIGN KEY (`acerto_id`) REFERENCES `acerto_estoque` (`id`),
  ADD CONSTRAINT `fk_acerto_item_produto` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`);

--
-- Restrições para tabelas `entrada_estoque`
--
ALTER TABLE `entrada_estoque`
  ADD CONSTRAINT `entrada_estoque_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`);

--
-- Restrições para tabelas `item_venda`
--
ALTER TABLE `item_venda`
  ADD CONSTRAINT `fk_item_venda_produto` FOREIGN KEY (`num_produto`) REFERENCES `produto` (`id`),
  ADD CONSTRAINT `fk_item_venda_venda` FOREIGN KEY (`num_venda`) REFERENCES `venda` (`num_venda`) ON DELETE CASCADE;

--
-- Restrições para tabelas `movimento_estoque`
--
ALTER TABLE `movimento_estoque`
  ADD CONSTRAINT `fk_movimento_produto` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`);

--
-- Restrições para tabelas `movimento_financeiro`
--
ALTER TABLE `movimento_financeiro`
  ADD CONSTRAINT `fk_financeiro_venda` FOREIGN KEY (`num_venda`) REFERENCES `venda` (`num_venda`);

--
-- Restrições para tabelas `venda`
--
ALTER TABLE `venda`
  ADD CONSTRAINT `fk_venda_cliente` FOREIGN KEY (`num_cliente`) REFERENCES `cliente` (`codigo`),
  ADD CONSTRAINT `fk_venda_funcionario` FOREIGN KEY (`num_funcionario`) REFERENCES `funcionario` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
