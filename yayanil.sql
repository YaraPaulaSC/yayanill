-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 19/11/2025 às 00:02
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `yayanil`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `bairro`
--

CREATE TABLE `bairro` (
  `Id_Bairro` int(11) NOT NULL,
  `NomeBairro` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cantor`
--

CREATE TABLE `cantor` (
  `Id_Cantor` int(11) NOT NULL,
  `NomeCantor` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cep`
--

CREATE TABLE `cep` (
  `Id_CEP` int(11) NOT NULL,
  `NúmeroCEP` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cidade`
--

CREATE TABLE `cidade` (
  `Id_Cidade` int(11) NOT NULL,
  `NomeCidade` varchar(100) NOT NULL,
  `Id_CEP` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `disco`
--

CREATE TABLE `disco` (
  `Id_Disco` int(11) NOT NULL,
  `Nome` varchar(100) NOT NULL,
  `Preço` varchar(50) DEFAULT NULL,
  `Estoque` int(11) DEFAULT NULL,
  `Id_Cantor` int(11) DEFAULT NULL,
  `Id_Genêro` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `endereço`
--

CREATE TABLE `endereço` (
  `Id_Endereço` int(11) NOT NULL,
  `Id_Estado` int(11) DEFAULT NULL,
  `Id_Bairro` int(11) DEFAULT NULL,
  `Id_TipoLogradouro` int(11) DEFAULT NULL,
  `Id_CEP` int(11) DEFAULT NULL,
  `Id_Logradouro` int(11) DEFAULT NULL,
  `Id_Cidade` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `estado`
--

CREATE TABLE `estado` (
  `Id_Estado` int(11) NOT NULL,
  `SiglaEstado` varchar(2) NOT NULL,
  `NomeEstado` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `genêro`
--

CREATE TABLE `genêro` (
  `Id_Genêro` int(11) NOT NULL,
  `NomeGenêro` varchar(50) DEFAULT NULL,
  `Id_Cantor` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `logradouro`
--

CREATE TABLE `logradouro` (
  `Id_Logradouro` int(11) NOT NULL,
  `NomeLogradouro` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tipologradouro`
--

CREATE TABLE `tipologradouro` (
  `Id_TipoLogradouro` int(11) NOT NULL,
  `Tipo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuário`
--

CREATE TABLE `usuário` (
  `Id_Usuário` int(11) NOT NULL,
  `Email` varchar(50) DEFAULT NULL,
  `Senha` varchar(50) NOT NULL,
  `Telefone` int(11) NOT NULL,
  `CPF` int(11) NOT NULL,
  `Id_Endereço` int(11) DEFAULT NULL,
  `nome` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuário`
--

INSERT INTO `usuário` (`Id_Usuário`, `Email`, `Senha`, `Telefone`, `CPF`, `Id_Endereço`, `nome`) VALUES
(1, 'carlosgay@gmail.com', 'Deus123', 0, 0, NULL, NULL),
(2, 'Tuntavo@gmail.com', 'sougay', 669969696, 2147483647, NULL, 'Gustavo');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `bairro`
--
ALTER TABLE `bairro`
  ADD PRIMARY KEY (`Id_Bairro`),
  ADD UNIQUE KEY `NomeBairro` (`NomeBairro`);

--
-- Índices de tabela `cantor`
--
ALTER TABLE `cantor`
  ADD PRIMARY KEY (`Id_Cantor`);

--
-- Índices de tabela `cep`
--
ALTER TABLE `cep`
  ADD PRIMARY KEY (`Id_CEP`),
  ADD UNIQUE KEY `NúmeroCEP` (`NúmeroCEP`);

--
-- Índices de tabela `cidade`
--
ALTER TABLE `cidade`
  ADD PRIMARY KEY (`Id_Cidade`),
  ADD KEY `Id_CEP` (`Id_CEP`);

--
-- Índices de tabela `disco`
--
ALTER TABLE `disco`
  ADD PRIMARY KEY (`Id_Disco`),
  ADD KEY `Id_Cantor` (`Id_Cantor`),
  ADD KEY `Id_Genêro` (`Id_Genêro`);

--
-- Índices de tabela `endereço`
--
ALTER TABLE `endereço`
  ADD PRIMARY KEY (`Id_Endereço`),
  ADD KEY `Id_Estado` (`Id_Estado`),
  ADD KEY `Id_Bairro` (`Id_Bairro`),
  ADD KEY `Id_TipoLogradouro` (`Id_TipoLogradouro`),
  ADD KEY `Id_CEP` (`Id_CEP`),
  ADD KEY `Id_Logradouro` (`Id_Logradouro`),
  ADD KEY `Id_Cidade` (`Id_Cidade`);

--
-- Índices de tabela `estado`
--
ALTER TABLE `estado`
  ADD PRIMARY KEY (`Id_Estado`),
  ADD UNIQUE KEY `SiglaEstado` (`SiglaEstado`,`NomeEstado`);

--
-- Índices de tabela `genêro`
--
ALTER TABLE `genêro`
  ADD PRIMARY KEY (`Id_Genêro`);

--
-- Índices de tabela `logradouro`
--
ALTER TABLE `logradouro`
  ADD PRIMARY KEY (`Id_Logradouro`),
  ADD UNIQUE KEY `NomeLogradouro` (`NomeLogradouro`);

--
-- Índices de tabela `tipologradouro`
--
ALTER TABLE `tipologradouro`
  ADD PRIMARY KEY (`Id_TipoLogradouro`),
  ADD UNIQUE KEY `Tipo` (`Tipo`);

--
-- Índices de tabela `usuário`
--
ALTER TABLE `usuário`
  ADD PRIMARY KEY (`Id_Usuário`),
  ADD UNIQUE KEY `Telefone` (`Telefone`,`CPF`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `bairro`
--
ALTER TABLE `bairro`
  MODIFY `Id_Bairro` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cantor`
--
ALTER TABLE `cantor`
  MODIFY `Id_Cantor` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cep`
--
ALTER TABLE `cep`
  MODIFY `Id_CEP` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cidade`
--
ALTER TABLE `cidade`
  MODIFY `Id_Cidade` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `disco`
--
ALTER TABLE `disco`
  MODIFY `Id_Disco` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `endereço`
--
ALTER TABLE `endereço`
  MODIFY `Id_Endereço` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `estado`
--
ALTER TABLE `estado`
  MODIFY `Id_Estado` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `genêro`
--
ALTER TABLE `genêro`
  MODIFY `Id_Genêro` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `logradouro`
--
ALTER TABLE `logradouro`
  MODIFY `Id_Logradouro` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tipologradouro`
--
ALTER TABLE `tipologradouro`
  MODIFY `Id_TipoLogradouro` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usuário`
--
ALTER TABLE `usuário`
  MODIFY `Id_Usuário` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `cidade`
--
ALTER TABLE `cidade`
  ADD CONSTRAINT `cidade_ibfk_1` FOREIGN KEY (`Id_CEP`) REFERENCES `cep` (`Id_CEP`);

--
-- Restrições para tabelas `disco`
--
ALTER TABLE `disco`
  ADD CONSTRAINT `disco_ibfk_1` FOREIGN KEY (`Id_Cantor`) REFERENCES `cantor` (`Id_Cantor`),
  ADD CONSTRAINT `disco_ibfk_2` FOREIGN KEY (`Id_Genêro`) REFERENCES `genêro` (`Id_Genêro`);

--
-- Restrições para tabelas `endereço`
--
ALTER TABLE `endereço`
  ADD CONSTRAINT `endereço_ibfk_1` FOREIGN KEY (`Id_Estado`) REFERENCES `estado` (`Id_Estado`),
  ADD CONSTRAINT `endereço_ibfk_2` FOREIGN KEY (`Id_Bairro`) REFERENCES `bairro` (`Id_Bairro`),
  ADD CONSTRAINT `endereço_ibfk_3` FOREIGN KEY (`Id_TipoLogradouro`) REFERENCES `tipologradouro` (`Id_TipoLogradouro`),
  ADD CONSTRAINT `endereço_ibfk_4` FOREIGN KEY (`Id_CEP`) REFERENCES `cep` (`Id_CEP`),
  ADD CONSTRAINT `endereço_ibfk_5` FOREIGN KEY (`Id_Logradouro`) REFERENCES `logradouro` (`Id_Logradouro`),
  ADD CONSTRAINT `endereço_ibfk_6` FOREIGN KEY (`Id_Cidade`) REFERENCES `cidade` (`Id_Cidade`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
