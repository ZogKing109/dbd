CREATE DATABASE  IF NOT EXISTS `pronatecclube` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `pronatecclube`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: pronatecclube
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `socio`
--

DROP TABLE IF EXISTS `socio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `socio` (
  `idSocio` int unsigned NOT NULL AUTO_INCREMENT,
  `Profissoes_idProfissoes` int unsigned NOT NULL,
  `Nome_Socio` varchar(45) NOT NULL,
  `Rua_Socio` varchar(45) DEFAULT NULL,
  `Numero_Socio` varchar(10) DEFAULT NULL,
  `Complem_Socio` varchar(20) DEFAULT NULL,
  `Bairro_Socio` varchar(20) DEFAULT NULL,
  `Cidade_Socio` varchar(45) DEFAULT NULL,
  `Estado_Socio` varchar(2) DEFAULT NULL,
  `Cep_Socio` varchar(9) DEFAULT NULL,
  `DataNasc_Socio` date NOT NULL,
  `Sexo_Socio` enum('M','F') DEFAULT NULL,
  `EstCivil_Socio` varchar(15) NOT NULL,
  `CPF_Socio` varchar(14) NOT NULL,
  `Email_Socio` varchar(45) DEFAULT NULL,
  `Celular_Socio` varchar(15) NOT NULL,
  PRIMARY KEY (`idSocio`),
  KEY `Socio_FKIndex1` (`Profissoes_idProfissoes`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `socio`
--

LOCK TABLES `socio` WRITE;
/*!40000 ALTER TABLE `socio` DISABLE KEYS */;
INSERT INTO `socio` VALUES (1,1,'Joao dos Anzois','Rua das alegrias','1234','Fundos','São cristovão','Chapecó','SC','8902-123','1998-10-25','M','Solteiro','123,456,789-12','umemail@dominio.com.br','(49)98765-4321'),(2,2,'Marcos','Rua do Lago','4321','Fundo','São Benedito','Xaxim','SC','0010-019','2000-09-12','M','Casado','414,761,009-09','dosmail@dominio.com.br','(54)92311-7910'),(3,3,'Marilene','Rua das Luas','5512','Fundos','Zanchinz','Joaçaba','SC','1982-109','1999-01-01','F','Divorciada','111,109,999-00','hnzinz@dominio.com.br','(55)00110-8888'),(4,4,'Joana','Rua Vansas','0090','Fundos','Jankelin','Zania','SC','9910-777','2001-12-01','F','Viuva','010,331,562-22','candidize@dominio.com.br','(47)91988-1919'),(5,6,'Marilda Cleide','Rua Afonso Pinto','9657','Trais','Esplanada','Chapecó','SC','7542-456','2000-05-29','F','Casada','123,456,789-12','email3email@dominio.com.br','(49)94002-8922'),(6,7,'Joao dos Anzois','Rua das alegrias','1234','Fundos','São cristovão','Chapecó','SC','8902-123','1998-10-25','M','Solteiro','123,456,789-12','umemail@dominio.com.br','(49)98765-4321');
/*!40000 ALTER TABLE `socio` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-03-26 21:20:46
