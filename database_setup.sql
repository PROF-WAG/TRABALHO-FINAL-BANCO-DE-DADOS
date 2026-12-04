-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Tempo de geração: 04/12/2026 às 09:53
-- Versão do servidor: 10.11.10-MariaDB-log
-- Versão do PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `wagner`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL,
  `nome` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nome`) VALUES
(3, 'Áudio'),
(4, 'Monitores'),
(2, 'Notebooks'),
(1, 'Smartphones'),
(5, 'Smartwatches'),
(6, 'Tablets');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cliente`
--

CREATE TABLE `cliente` (
  `cpf` char(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  `data_nascimento` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cliente`
--

INSERT INTO `cliente` (`cpf`, `nome`, `email`, `telefone`, `data_nascimento`) VALUES
('11122233344', 'Ana Laura Silva', 'ana@email.com', NULL, '1990-05-14'),
('12312312399', 'Roberto Alves', 'roberto@email.com', NULL, '1993-09-30'),
('22233344455', 'Fernanda Lima', 'fernanda@email.com', NULL, '2001-07-19'),
('44455566677', 'Daniel Oliveira', 'daniel@email.com', NULL, '1979-12-01'),
('45645645688', 'Lucas Pereira', 'lucas@email.com', NULL, '1995-02-25'),
('55566677788', 'Carlos Costa', 'carlos@email.com', NULL, '1985-10-22'),
('78978978977', 'Juliana Castro', 'juliana@email.com', NULL, '1982-08-04'),
('98798798711', 'Camila Martins', 'camila@email.com', NULL, '1988-11-12'),
('99988877766', 'Beatriz Souza', 'beatriz@email.com', NULL, '1998-03-08');

-- --------------------------------------------------------

--
-- Estrutura para tabela `endereco`
--

CREATE TABLE `endereco` (
  `cpf_cliente` char(11) NOT NULL,
  `rotulo` varchar(30) NOT NULL,
  `rua` varchar(100) NOT NULL,
  `numero` varchar(10) NOT NULL,
  `bairro` varchar(60) DEFAULT NULL,
  `cidade` varchar(60) NOT NULL,
  `uf` char(2) NOT NULL,
  `cep` char(9) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `endereco`
--

INSERT INTO `endereco` (`cpf_cliente`, `rotulo`, `rua`, `numero`, `bairro`, `cidade`, `uf`, `cep`) VALUES
('11122233344', 'Casa', 'Rua das Flores', '123', NULL, 'Três Rios', 'RJ', '25800-000'),
('11122233344', 'Trabalho', 'Av. Rio Novo', '500', NULL, 'Três Rios', 'RJ', '25810-000'),
('12312312399', 'Apto', 'Av. Rio Branco', '156', NULL, 'Rio de Janeiro', 'RJ', '20040-002'),
('22233344455', 'Casa', 'Av. Borges', '800', NULL, 'Porto Alegre', 'RS', '90010-001'),
('44455566677', 'Sítio', 'Estr. da Prata', '10', NULL, 'Curitiba', 'PR', '80020-310'),
('45645645688', 'Casa', 'Av. Sete', '2000', NULL, 'Curitiba', 'PR', '80240-031'),
('55566677788', 'Casa', 'Av. Paulista', '1000', NULL, 'São Paulo', 'SP', '01000-000'),
('78978978977', 'Trabalho', 'Av. Carlos Gomes', '400', NULL, 'Porto Alegre', 'RS', '90480-000'),
('98798798711', 'Casa', 'Rua Tapajós', '55', NULL, 'Contagem', 'MG', '32210-000'),
('99988877766', 'Casa', 'Rua da Bahia', '500', NULL, 'Belo Horizonte', 'MG', '30140-071');

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_pedido`
--

CREATE TABLE `itens_pedido` (
  `id_pedido` int(11) NOT NULL,
  `id_produto` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL
) ;

--
-- Despejando dados para a tabela `itens_pedido`
--

INSERT INTO `itens_pedido` (`id_pedido`, `id_produto`, `quantidade`, `preco_unitario`) VALUES
(1001, 101, 1, 7299.00),
(1002, 201, 1, 15499.00),
(1002, 302, 1, 1099.00),
(1003, 301, 2, 2199.00),
(1004, 502, 1, 9599.00),
(1005, 501, 1, 3299.00),
(1006, 602, 1, 1799.00),
(1006, 605, 2, 2199.00),
(1007, 703, 1, 8199.00),
(1008, 202, 1, 10599.00),
(1008, 705, 1, 14599.00),
(1009, 601, 1, 3999.00),
(1010, 303, 3, 2599.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `marca`
--

CREATE TABLE `marca` (
  `id_marca` int(11) NOT NULL,
  `nome` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `marca`
--

INSERT INTO `marca` (`id_marca`, `nome`) VALUES
(1, 'Apple'),
(3, 'Asus'),
(4, 'Dell'),
(8, 'Garmin'),
(7, 'JBL'),
(5, 'LG'),
(2, 'Samsung'),
(6, 'Sony');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedido`
--

CREATE TABLE `pedido` (
  `id_pedido` int(11) NOT NULL,
  `data_pedido` datetime NOT NULL DEFAULT current_timestamp(),
  `cpf_cliente` char(11) NOT NULL,
  `rotulo_entrega` varchar(30) NOT NULL,
  `situacao` varchar(20) NOT NULL DEFAULT 'Pendente'
) ;

--
-- Despejando dados para a tabela `pedido`
--

INSERT INTO `pedido` (`id_pedido`, `data_pedido`, `cpf_cliente`, `rotulo_entrega`, `situacao`) VALUES
(1001, '2026-11-01 00:00:00', '11122233344', 'Casa', 'Concluída'),
(1002, '2026-11-02 00:00:00', '55566677788', 'Casa', 'Enviado'),
(1003, '2026-11-03 00:00:00', '99988877766', 'Casa', 'Concluída'),
(1004, '2026-11-03 00:00:00', '44455566677', 'Sítio', 'Pendente'),
(1005, '2026-11-04 00:00:00', '22233344455', 'Casa', 'Concluída'),
(1006, '2026-11-04 00:00:00', '12312312399', 'Apto', 'Enviado'),
(1007, '2026-11-05 00:00:00', '98798798711', 'Casa', 'Concluída'),
(1008, '2026-11-05 00:00:00', '45645645688', 'Casa', 'Processando'),
(1009, '2026-11-06 00:00:00', '78978978977', 'Trabalho', 'Concluída'),
(1010, '2026-11-06 00:00:00', '11122233344', 'Trabalho', 'Pendente');

-- --------------------------------------------------------

--
-- Estrutura para tabela `produto`
--

CREATE TABLE `produto` (
  `id_produto` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `preco` decimal(10,2) NOT NULL,
  `estoque` int(11) NOT NULL DEFAULT 0,
  `id_categoria` int(11) NOT NULL,
  `id_marca` int(11) NOT NULL
) ;

--
-- Despejando dados para a tabela `produto`
--

INSERT INTO `produto` (`id_produto`, `nome`, `preco`, `estoque`, `id_categoria`, `id_marca`) VALUES
(101, 'iPhone 15 Pro', 7299.00, 15, 1, 1),
(102, 'iPhone 14', 4599.00, 20, 1, 1),
(103, 'Galaxy S24 Ultra', 8199.00, 10, 1, 2),
(104, 'Galaxy Z Fold 5', 11999.00, 5, 1, 2),
(105, 'Zenfone 10', 3899.00, 8, 1, 3),
(201, 'MacBook Pro M3', 15499.00, 8, 2, 1),
(202, 'Dell XPS 13', 10599.00, 10, 2, 4),
(203, 'ROG Zephyrus G14', 12999.00, 6, 2, 3),
(204, 'LG Gram 15', 8599.00, 14, 2, 5),
(205, 'Dell Inspiron 15', 3499.00, 30, 2, 4),
(301, 'AirPods Pro 2', 2199.00, 25, 3, 1),
(302, 'Galaxy Buds 2 Pro', 1099.00, 30, 3, 2),
(303, 'Sony WH-1000XM5', 2599.00, 18, 3, 6),
(304, 'JBL Flip 6', 599.00, 40, 3, 7),
(305, 'Charge 5 Essential', 899.00, 28, 3, 7),
(501, 'Monitor UltraSharp 27\"', 3299.00, 12, 4, 4),
(502, 'Odyssey G9', 9599.00, 5, 4, 2),
(503, 'UltraGear 27\" 144Hz', 1899.00, 18, 4, 5),
(504, 'Pro Display XDR', 45999.00, 2, 4, 1),
(505, 'Smart Monitor M8', 2599.00, 15, 4, 2),
(601, 'Apple Watch Series 9', 3999.00, 20, 5, 1),
(602, 'Galaxy Watch 6', 1799.00, 25, 5, 2),
(603, 'Forerunner 265', 3599.00, 12, 5, 8),
(604, 'Fenix 7 Pro', 6599.00, 7, 5, 8),
(605, 'Apple Watch SE', 2199.00, 22, 5, 1),
(701, 'iPad Pro 12.9\"', 9599.00, 10, 6, 1),
(702, 'iPad Air 5', 5499.00, 15, 6, 1),
(703, 'Galaxy Tab S9 Ultra', 8199.00, 8, 6, 2),
(704, 'Galaxy Tab A8', 1299.00, 35, 6, 2),
(705, 'ROG Flow Z13', 14599.00, 4, 6, 3);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`),
  ADD UNIQUE KEY `uq_categoria_nome` (`nome`);

--
-- Índices de tabela `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`cpf`),
  ADD UNIQUE KEY `uq_cliente_email` (`email`);

--
-- Índices de tabela `endereco`
--
ALTER TABLE `endereco`
  ADD PRIMARY KEY (`cpf_cliente`,`rotulo`);

--
-- Índices de tabela `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD PRIMARY KEY (`id_pedido`,`id_produto`),
  ADD KEY `fk_itens_produto` (`id_produto`);

--
-- Índices de tabela `marca`
--
ALTER TABLE `marca`
  ADD PRIMARY KEY (`id_marca`),
  ADD UNIQUE KEY `uq_marca_nome` (`nome`);

--
-- Índices de tabela `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `fk_pedido_endereco` (`cpf_cliente`,`rotulo_entrega`);

--
-- Índices de tabela `produto`
--
ALTER TABLE `produto`
  ADD PRIMARY KEY (`id_produto`),
  ADD KEY `fk_produto_categoria` (`id_categoria`),
  ADD KEY `fk_produto_marca` (`id_marca`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `marca`
--
ALTER TABLE `marca`
  MODIFY `id_marca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `pedido`
--
ALTER TABLE `pedido`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `endereco`
--
ALTER TABLE `endereco`
  ADD CONSTRAINT `fk_endereco_cliente` FOREIGN KEY (`cpf_cliente`) REFERENCES `cliente` (`cpf`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD CONSTRAINT `fk_itens_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_itens_produto` FOREIGN KEY (`id_produto`) REFERENCES `produto` (`id_produto`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `pedido`
--
ALTER TABLE `pedido`
  ADD CONSTRAINT `fk_pedido_cliente` FOREIGN KEY (`cpf_cliente`) REFERENCES `cliente` (`cpf`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pedido_endereco` FOREIGN KEY (`cpf_cliente`,`rotulo_entrega`) REFERENCES `endereco` (`cpf_cliente`, `rotulo`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `produto`
--
ALTER TABLE `produto`
  ADD CONSTRAINT `fk_produto_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_produto_marca` FOREIGN KEY (`id_marca`) REFERENCES `marca` (`id_marca`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
