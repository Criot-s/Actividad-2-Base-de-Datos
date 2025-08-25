CREATE DATABASE  IF NOT EXISTS `act2_bd` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `act2_bd`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: act2_bd
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `empleados`
--

DROP TABLE IF EXISTS `empleados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleados` (
  `id_empleado` int NOT NULL AUTO_INCREMENT,
  `numero_empleado` varchar(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido_paterno` varchar(100) NOT NULL,
  `apellido_materno` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telefono` varchar(15) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `genero` enum('M','F','O') NOT NULL DEFAULT 'M',
  `direccion` text NOT NULL,
  `fecha_ingreso` date NOT NULL DEFAULT (curdate()),
  `estatus` enum('ACTIVO','INACTIVO','SUSPENDIDO','VACACIONES') NOT NULL DEFAULT 'ACTIVO',
  `id_departamento` int NOT NULL,
  `id_puesto` int NOT NULL,
  `salario_base` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_empleado`),
  UNIQUE KEY `numero_empleado` (`numero_empleado`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_empleados_departamento` (`id_departamento`),
  KEY `fk_empleados_puesto` (`id_puesto`),
  CONSTRAINT `fk_empleados_departamento` FOREIGN KEY (`id_departamento`) REFERENCES `departamentos` (`id_departamento`),
  CONSTRAINT `fk_empleados_puesto` FOREIGN KEY (`id_puesto`) REFERENCES `puestos` (`id_puesto`),
  CONSTRAINT `empleados_chk_1` CHECK ((`salario_base` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleados`
--

LOCK TABLES `empleados` WRITE;
/*!40000 ALTER TABLE `empleados` DISABLE KEYS */;
INSERT INTO `empleados` VALUES (6,'EMP001','Demian Kalil','Quiroga','Suárez','demian.quiroga@empresa.com','555-3001','1990-04-12','M','Av.\nFrontend 100','2024-01-15','ACTIVO',1,3,24000.00,'2025-08-24 03:51:04','2025-08-24 03:51:04'),(7,'EMP002','Federico Jesus','Reyes','Avalos','federico.reyes@empresa.com','555-3002','1988-08-25','M','Calle\nBackend 200','2024-01-20','ACTIVO',2,4,26000.00,'2025-08-24 03:51:04','2025-08-24 03:51:04'),(8,'EMP003','Josue David','Murillo','Gomez','josue.murillo@empresa.com','555-3003','1987-12-03','M','Blvd.\nData Science 300','2024-02-01','ACTIVO',3,5,32000.00,'2025-08-24 03:51:04','2025-08-24 03:51:04'),(9,'EMP004','Juan Porfirio','Torres','Rojas','juan.torres@empresa.com','555-3004','1985-03-15','M','Av. Diseño\n400','2024-01-10','ACTIVO',4,3,28000.00,'2025-08-24 03:51:04','2025-08-24 03:51:04'),(10,'EMP005','Jesus Andre','Flores','Garcia','jesus.flores@empresa.com','555-3005','1991-06-30','M','Calle\nSistemas 500','2024-02-15','ACTIVO',5,2,21000.00,'2025-08-24 03:51:04','2025-08-24 03:51:04');
/*!40000 ALTER TABLE `empleados` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-25 14:31:46
