CREATE DATABASE  IF NOT EXISTS `basededatos` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `basededatos`;
-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: basededatos
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `cuenta`
--

DROP TABLE IF EXISTS `cuenta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cuenta` (
  `nroCuenta` int NOT NULL AUTO_INCREMENT,
  `nroCedula` int NOT NULL,
  `nroTarjeta` int NOT NULL,
  `clave` varchar(50) NOT NULL,
  `tipoCuenta` varchar(50) DEFAULT NULL,
  `saldo` double NOT NULL,
  PRIMARY KEY (`nroCuenta`),
  KEY `nroCedula_idx` (`nroCedula`),
  KEY `nroTarjeta_idx` (`nroTarjeta`),
  CONSTRAINT `nroCedula` FOREIGN KEY (`nroCedula`) REFERENCES `usuario` (`nroCedula`),
  CONSTRAINT `nroTarjeta` FOREIGN KEY (`nroTarjeta`) REFERENCES `tarjetacredito` (`nroTarjeta`)
) ENGINE=InnoDB AUTO_INCREMENT=1006 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cuenta`
--

LOCK TABLES `cuenta` WRITE;
/*!40000 ALTER TABLE `cuenta` DISABLE KEYS */;
INSERT INTO `cuenta` VALUES (1000,0,0,'0','none',0),(1001,123456,36888518,'1234','Cuenta de Ahorro',0),(1002,111111,0,'1234','Cuenta de Ahorro',500000);
/*!40000 ALTER TABLE `cuenta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tarjetacredito`
--

DROP TABLE IF EXISTS `tarjetacredito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tarjetacredito` (
  `nroTarjeta` int NOT NULL,
  `fechaExpiracion` varchar(50) NOT NULL,
  `deuda` double NOT NULL,
  `credito` double NOT NULL,
  PRIMARY KEY (`nroTarjeta`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tarjetacredito`
--

LOCK TABLES `tarjetacredito` WRITE;
/*!40000 ALTER TABLE `tarjetacredito` DISABLE KEYS */;
INSERT INTO `tarjetacredito` VALUES (0,'0',0,0),(36888518,'2029-12-16',-100000,1000000);
/*!40000 ALTER TABLE `tarjetacredito` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transaccion`
--

DROP TABLE IF EXISTS `transaccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transaccion` (
  `idTransaccion` int NOT NULL AUTO_INCREMENT,
  `nroCuentaOrigen` int NOT NULL,
  `nroCuentaDestino` int DEFAULT NULL,
  `fecha` varchar(50) NOT NULL,
  `codigoDeServicio` varchar(50) NOT NULL,
  `monto` double NOT NULL,
  `tipoTransaccion` varchar(20) NOT NULL,
  `nroTarjeta` int DEFAULT NULL,
  `metodoPago` varchar(20) NOT NULL,
  PRIMARY KEY (`idTransaccion`),
  KEY `nroCuentaOrigen_idx` (`nroCuentaOrigen`),
  KEY `nroCuentaDestino_idx` (`nroCuentaDestino`),
  KEY `nroTarjeta_idx` (`nroTarjeta`),
  CONSTRAINT `nroCuentaDestino` FOREIGN KEY (`nroCuentaDestino`) REFERENCES `cuenta` (`nroCuenta`),
  CONSTRAINT `nroCuentaOrigen` FOREIGN KEY (`nroCuentaOrigen`) REFERENCES `cuenta` (`nroCuenta`),
  CONSTRAINT `nroTarjetaFK` FOREIGN KEY (`nroTarjeta`) REFERENCES `tarjetacredito` (`nroTarjeta`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transaccion`
--

LOCK TABLES `transaccion` WRITE;
/*!40000 ALTER TABLE `transaccion` DISABLE KEYS */;
INSERT INTO `transaccion` VALUES (18,1001,1000,'2024-12-16T22:31:47.550216300','none',100000,'deposito',0,'none'),(19,1001,1000,'2024-12-16T22:34:59.626282200','none',200000,'deposito',0,'none'),(20,1001,1000,'2024-12-16T22:38:02.054507','none',100000,'deposito',0,'none'),(21,1001,1000,'2024-12-16T23:00:28.836526200','none',100000,'deposito',0,'none'),(22,1001,1000,'2024-12-16T23:10:04.478427600','none',100000,'deposito',0,'none'),(23,1001,1000,'2024-12-16T23:13:09.414131800','none',100000,'deposito',0,'none'),(24,1001,1000,'2024-12-16T23:23:03.378533600','TIGO-TELEFONIA',100000,'pago de servicios',0,'saldo'),(25,1002,1000,'2024-12-16T23:31:45.842849700','none',500000,'deposito',0,'none');
/*!40000 ALTER TABLE `transaccion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `nombre` varchar(50) NOT NULL,
  `edad` int NOT NULL,
  `nroCedula` int NOT NULL,
  `direccion` varchar(50) NOT NULL,
  `telefono` varchar(50) NOT NULL,
  PRIMARY KEY (`nroCedula`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES ('a',0,0,'a','0'),('mauri',20,111111,'capiata','1'),('a',1,123456,'a','1');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-12-16 23:51:12
