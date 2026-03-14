-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 14-03-2026 a las 15:03:48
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
-- Base de datos: `predios_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `predios`
--

CREATE TABLE `predios` (
  `id` int(11) NOT NULL,
  `identificacion` varchar(50) DEFAULT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  `area` int(11) DEFAULT NULL,
  `direccion` varchar(100) DEFAULT NULL,
  `status_activo` varchar(50) DEFAULT NULL,
  `fotografia` varchar(255) DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `avaluo_catastral` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `predios`
--

INSERT INTO `predios` (`id`, `identificacion`, `descripcion`, `area`, `direccion`, `status_activo`, `fotografia`, `observaciones`, `avaluo_catastral`) VALUES
(1, 'PR001', 'Casa de habitación', 120, 'Cartago', 'Activo', 'foto.jpg', 'Ninguna', 250000000.00),
(2, 'PR002', 'Casa de paso', 95, 'Cerritos', 'Activo', 'foto.jpg', 'Pendiente', 140000000.00),
(4, 'PR004', 'Casa Campestre', 250, 'Cerritos', 'Activo', 'foto.jpg', 'Activa', 140000000.00),
(7, 'PR0011', 'Casa mela re mela', 75, 'chigorodo', 'Activo', 'foto.jpg', 'Activa', 35000000.00);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `predios`
--
ALTER TABLE `predios`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `predios`
--
ALTER TABLE `predios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
