-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 08-10-2025 a las 16:29:00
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
-- Base de datos: `tienda_online`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `apellido` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `ciudad` varchar(50) DEFAULT NULL,
  `fecha_registro` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id_cliente`, `nombre`, `apellido`, `email`, `ciudad`, `fecha_registro`) VALUES
(1, 'Juan', 'Pérez', 'juan.perez@email.com', 'Madrid', '2023-01-15'),
(2, 'Ana', 'Gómez', 'ana.gomez@email.com', 'Barcelona', '2023-02-20'),
(3, 'Luis', 'Martínez', 'luis.m@email.com', 'Valencia', '2023-03-10'),
(4, 'María', 'López', 'maria.l@email.com', 'Sevilla', '2023-04-05'),
(5, 'Carlos', 'Sánchez', 'carlos.s@email.com', 'Bilbao', '2023-05-12'),
(6, 'Laura', 'Fernández', 'laura.f@email.com', 'Málaga', '2023-06-01'),
(7, 'Pedro', 'García', 'pedro.g@email.com', 'Zaragoza', '2023-07-15'),
(8, 'Sofía', 'Díaz', 'sofia.d@email.com', 'Granada', '2023-08-20'),
(9, 'Miguel', 'Ruiz', 'miguel.r@email.com', 'Alicante', '2023-09-10'),
(10, 'Elena', 'Torres', 'elena.t@email.com', 'Murcia', '2023-10-05');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalles_pedidos`
--

CREATE TABLE `detalles_pedidos` (
  `id_detalle` int(11) NOT NULL,
  `id_pedido` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `precio_unitario` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalles_pedidos`
--

INSERT INTO `detalles_pedidos` (`id_detalle`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`) VALUES
(1, NULL, NULL, 1, 599.99),
(2, NULL, NULL, 1, 19.99),
(3, NULL, NULL, 1, 1299.99),
(4, NULL, NULL, 5, 19.99),
(5, NULL, NULL, 1, 79.99),
(6, NULL, NULL, 1, 299.99),
(7, NULL, NULL, 1, 49.99),
(8, NULL, NULL, 1, 29.99),
(9, NULL, NULL, 1, 149.97),
(10, NULL, NULL, 1, 199.99);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id_pedido` int(11) NOT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `fecha_pedido` date DEFAULT NULL,
  `estado` varchar(20) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id_pedido`, `id_cliente`, `fecha_pedido`, `estado`, `total`) VALUES
(1, NULL, '2023-05-01', 'Entregado', 619.98),
(2, NULL, '2023-05-03', 'En proceso', 1299.99),
(3, NULL, '2023-05-10', 'Entregado', 99.97),
(4, NULL, '2023-06-01', 'Cancelado', 79.99),
(5, NULL, '2023-06-15', 'Enviado', 349.98),
(6, NULL, '2023-07-01', 'Entregado', 29.99),
(7, NULL, '2023-07-10', 'En proceso', 149.97),
(8, NULL, '2023-08-01', 'Cancelado', 199.99),
(9, NULL, '2023-08-15', 'Entregado', 649.98),
(10, NULL, '2023-09-01', 'Enviado', 89.99);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `nombre_producto` varchar(100) DEFAULT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre_producto`, `categoria`, `precio`, `stock`) VALUES
(1, 'Smartphone X', 'Electrónica', 599.99, 50),
(2, 'Laptop Pro', 'Electrónica', 1299.99, 20),
(3, 'Camiseta Azul', 'Ropa', 19.99, 100),
(4, 'Zapatillas Run', 'Calzado', 79.99, 30),
(5, 'Auriculares BT', 'Electrónica', 49.99, 80),
(6, 'Sudadera Gris', 'Ropa', 39.99, 60),
(7, 'Tablet 10\"', 'Electrónica', 299.99, 25),
(8, 'Pantalones Vaqueros', 'Ropa', 49.99, 90),
(9, 'Reloj Inteligente', 'Electrónica', 199.99, 40),
(10, 'Mochila Deportiva', 'Accesorios', 29.99, 70);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id_cliente`);

--
-- Indices de la tabla `detalles_pedidos`
--
ALTER TABLE `detalles_pedidos`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `id_pedido` (`id_pedido`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `detalles_pedidos`
--
ALTER TABLE `detalles_pedidos`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalles_pedidos`
--
ALTER TABLE `detalles_pedidos`
  ADD CONSTRAINT `detalles_pedidos_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`),
  ADD CONSTRAINT `detalles_pedidos_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
