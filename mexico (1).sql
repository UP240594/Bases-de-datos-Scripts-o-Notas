-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 10-10-2025 a las 16:31:34
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `mexico`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ciudadesymd`
--

CREATE TABLE `ciudadesymd` (
  `IdCiudad` int(2) DEFAULT NULL,
  `Abr` varchar(5) DEFAULT NULL,
  `Nombre` varchar(19) DEFAULT NULL,
  `Capital` varchar(16) DEFAULT NULL,
  `Lada` varchar(3) DEFAULT NULL,
  `Tot_mun` int(3) DEFAULT NULL,
  `Hombres` int(7) DEFAULT NULL,
  `Mujeres` int(7) DEFAULT NULL,
  `Gobernador` varchar(36) DEFAULT NULL,
  `Sexo` varchar(6) DEFAULT NULL,
  `Partido` varchar(10) DEFAULT NULL,
  `Inicio` varchar(10) DEFAULT NULL,
  `Fin` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `ciudadesymd`
--

INSERT INTO `ciudadesymd` (`IdCiudad`, `Abr`, `Nombre`, `Capital`, `Lada`, `Tot_mun`, `Hombres`, `Mujeres`, `Gobernador`, `Sexo`, `Partido`, `Inicio`, `Fin`) VALUES
(1, 'Ags', 'AGUASCALIENTES', 'AGUASCALIENTES', '449', 11, 696683, 728924, 'Mart?n Orozco Sandoval', '1', 'PAN', '2016-12-01', '2021-09-30'),
(2, 'BC', 'BAJA CALIFORNIA', 'MEXICALI', '686', 5, 1900589, 1868431, 'Jaime Bonilla Valdez', '1', 'MORENA', '2019-11-01', '2021-10-31'),
(3, 'BCS', 'BAJA CALIFORNIA SUR', 'LA PAZ', '612', 5, 405879, 392568, 'Carlos Mendoza Davis', '1', 'PAN', '2015-09-10', '2021-09-09'),
(4, 'Camp', 'CAMPECHE', 'CAMPECHE', '981', 11, 456939, 471424, 'Carlos Miguel Aysa Gonz?lez', '1', 'PRI', '2019-06-13', '2021-09-15'),
(5, 'Coah', 'COAHUILA', 'SALTILLO', '844', 38, 1563669, 1583102, 'Rutilio Escand?n,1', 'MORENA', '2018-12-08', '2024-12-07', NULL),
(6, 'Col', 'COLIMA', 'COLIMA', '312', 10, 360622, 370769, 'Javier Corral Jurado', '1', 'PAN', '2016-10-04', '2021-09-07'),
(7, 'Chis', 'CHIAPAS', 'TUXTLA GUTIERREZ', '961', 118, 2705947, 2837881, 'Claudia Sheinbaum', '0', 'MORENA', '2018-12-05', '2024-12-04'),
(8, 'Chih', 'CHIHUAHUA', 'CHIHUAHUA', '614', 67, 1853822, 1888047, 'Miguel ?ngel Riquelme Sol?s,1', 'PRI', '2017-12-01', '2023-11-30', NULL),
(9, 'DF', 'DISTRITO FEDERAL', '', '55', 16, 4404927, 4805017, 'Jos? Ignacio Peralta', '1', 'PRI', '2016-02-11', '2021-10-31'),
(10, 'Dgo', 'DURANGO', 'DURANGO', '674', 39, 904866, 927784, 'Jos? Rosas Aispuro', '1', 'PAN', '2016-09-15', '2022-09-14'),
(11, 'Gto', 'GUANAJUATO', 'GUANAJUATO', '473', 46, 2996454, 3170480, 'Diego Sinhu? Rodr?guez Vallejo', '1', 'PAN', '2018-09-26', '2024-09-25'),
(12, 'Gro', 'GUERRERO', 'CHILPANCINGO.', '747', 81, 1700612, 1840073, 'H?ctor Astudillo Flores', '1', 'PRI', '2015-10-27', '2021-10-26'),
(13, 'Hgo', 'HIDALGO', 'PACHUCA', '771', 84, 1481379, 1601462, 'Omar Fayad', '1', 'PRI', '2016-09-05', '2022-09-04'),
(14, 'Jal', 'JALISCO', 'GUADALAJARA', '33', 125, 4098455, 4249696, 'Enrique Alfaro Ram?rez', '1', 'MC', '2018-12-06', '2024-12-05'),
(15, 'Mex', 'MEXICO', 'TOLUCA', '722', 125, 8251295, 8741123, 'Alfredo del Mazo Maza', '1', 'PRI', '2017-09-15', '2023-09-14'),
(16, 'Mich', 'MICHOACAN', 'MORELIA', '443', 113, 2306341, 2442505, 'Silvano Aureoles Conejo', '1', 'PRD', '2015-10-01', '2021-09-30'),
(17, 'Mor', 'MORELOS', 'CUERNAVACA', '777', 33, 950847, 1020673, 'Cuauht?moc Blanco', '1', 'ES', '2018-10-01', '2024-09-30'),
(18, 'Nay', 'NAYARIT', 'TEPIC', '311', 20, 612278, 623178, 'Antonio Echevarr?a Garc?a,1', 'PAN', '2017-09-19', '2021-09-18', NULL),
(19, 'NL', 'NUEVO LEON', 'MONTERREY', '81', 51, 2890950, 2893492, 'Jaime Rodr?guez Calder?n,1', 'IND', '2015-10-04', '2021-10-03', NULL),
(20, 'Oax', 'OAXACA', 'OAXACA', '951', 570, 1974843, 2157305, 'Alejandro Murat Hinojosa', '1', 'PRI', '2016-12-01', '2022-11-30'),
(21, 'Pue', 'PUEBLA', 'PUEBLA', '', 217, 3160115, 3423163, 'Miguel Barbosa Huerta', '1', 'MORENA', '2019-08-01', '2024-12-01'),
(22, 'Qro', 'QUERETARO', 'QUERETARO', '', 18, 1156820, 1211647, 'Francisco Dom?nguez Servi?n,1', 'PAN', '2015-10-01', '2021-09-30', NULL),
(23, 'QRoo', 'QUINTANA ROO', 'CHETUMAL.', '', 8, 936779, 921206, 'Carlos Joaqu?n Gonz?lez', '1', 'PRD', '2016-09-25', '2022-09-24'),
(24, 'SLP', 'SAN LUIS POTOSI', 'SAN LUIS POTOSI', '444', 58, 1372451, 1449804, 'Juan Manuel Carreras', '1', 'PRI', '2015-09-26', '2021-09-25'),
(25, 'Sin', 'SINALOA', 'CULIACAN', '667', 18, 1494815, 1532128, 'Quirino Ordaz Coppel', '1', 'PRI', '2017-01-01', '2022-12-31'),
(26, 'Son', 'SONORA', 'HERMOSILLO', '662', 72, 1472197, 1472643, 'Claudia Pavlovich Arellano', '0', 'PRI', '2015-09-13', '2021-09-12'),
(27, 'Tab', 'TABASCO', 'VILLAHERMOSA.', '', 17, 1173671, 1228927, 'Ad?n Augusto L?pez Hern?ndez', '1', 'MORENA', '2019-01-01', '2024-09-30'),
(28, 'Tamps', 'TAMAULIPAS', 'CIUDAD VICTORIA.', '', 43, 1736140, 1791595, 'Francisco Javier Garc?a Cabeza de Va', '1', 'PAN', '2016-10-01', '2021-09-30'),
(29, 'Tlax', 'TLAXCALA', 'TLAXCALA', '246', 60, 649894, 693083, 'Marco Antonio Mena Rodr?guez', '1', 'PRI', '2017-01-01', '2021-08-30'),
(30, 'Ver', 'VERACRUZ', 'XALAPA', '228', 212, 3871774, 4190805, 'Cuitl?huac Garc?a Jim?nez', '1', 'MORENA', '2018-12-01', '2024-11-30'),
(31, 'Yuc', 'YUCATAN', 'MERIDA', '999', 106, 1140279, 1180619, 'Mauricio Vila Dosal', '1', 'PAN', '2018-10-01', '2024-09-30'),
(32, 'Zac', 'ZACATECAS', 'ZACATECAS', '492', 58, 791058, 831080, 'Alejandro Tello Cristerna', '1', 'PRI', '2016-09-12', '2021-09-11');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
