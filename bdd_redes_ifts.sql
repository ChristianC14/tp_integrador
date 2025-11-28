-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3307
-- Tiempo de generación: 27-11-2025 a las 01:32:38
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
-- Base de datos: `bdd_redes_ifts`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `followers`
--

CREATE TABLE `followers` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `follower_login` varchar(100) NOT NULL,
  `follower_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `followers`
--

INSERT INTO `followers` (`id`, `username`, `follower_login`, `follower_url`, `created_at`) VALUES
(1, 'SofiDuarte', 'ChristianC14', 'https://github.com/ChristianC14', '2025-11-20 11:41:39'),
(3, 'ChristianC14', 'SofiDuarte', 'https://github.com/SofiDuarte', '2025-11-20 23:53:43'),
(4, 'mouredev', 'cduv', 'https://github.com/cduv', '2025-11-26 23:49:54'),
(5, 'mouredev', 'jrivero', 'https://github.com/jrivero', '2025-11-26 23:49:54'),
(6, 'mouredev', 'jcroot', 'https://github.com/jcroot', '2025-11-26 23:49:54'),
(7, 'mouredev', 'psmatias', 'https://github.com/psmatias', '2025-11-26 23:49:54'),
(8, 'mouredev', 'alearballo', 'https://github.com/alearballo', '2025-11-26 23:49:54'),
(9, 'mouredev', 'wcervini', 'https://github.com/wcervini', '2025-11-26 23:49:54'),
(10, 'mouredev', 'henryqv', 'https://github.com/henryqv', '2025-11-26 23:49:54'),
(11, 'mouredev', 'aquilino', 'https://github.com/aquilino', '2025-11-26 23:49:54'),
(12, 'mouredev', 'esin', 'https://github.com/esin', '2025-11-26 23:49:54'),
(13, 'mouredev', 'guillem', 'https://github.com/guillem', '2025-11-26 23:49:54'),
(14, 'mouredev', 'Tinix', 'https://github.com/Tinix', '2025-11-26 23:49:54'),
(15, 'mouredev', 'nanox', 'https://github.com/nanox', '2025-11-26 23:49:54'),
(16, 'mouredev', 'albestio', 'https://github.com/albestio', '2025-11-26 23:49:54'),
(17, 'mouredev', 'apradoc', 'https://github.com/apradoc', '2025-11-26 23:49:54'),
(18, 'mouredev', 'reina3596', 'https://github.com/reina3596', '2025-11-26 23:49:54'),
(19, 'mouredev', 'tampiko', 'https://github.com/tampiko', '2025-11-26 23:49:54'),
(20, 'mouredev', 'Rodrifer', 'https://github.com/Rodrifer', '2025-11-26 23:49:54'),
(21, 'mouredev', 'phpleo', 'https://github.com/phpleo', '2025-11-26 23:49:54'),
(22, 'mouredev', 'enmanuelmoreira', 'https://github.com/enmanuelmoreira', '2025-11-26 23:49:54'),
(23, 'mouredev', 'drwaky', 'https://github.com/drwaky', '2025-11-26 23:49:54'),
(24, 'mouredev', 'ricdex', 'https://github.com/ricdex', '2025-11-26 23:49:54'),
(25, 'mouredev', 'macagua', 'https://github.com/macagua', '2025-11-26 23:49:54'),
(26, 'mouredev', 'spertegaz', 'https://github.com/spertegaz', '2025-11-26 23:49:54'),
(27, 'mouredev', 'volkan68', 'https://github.com/volkan68', '2025-11-26 23:49:54'),
(28, 'mouredev', 'jruzafa', 'https://github.com/jruzafa', '2025-11-26 23:49:54'),
(29, 'mouredev', 'hdrosales', 'https://github.com/hdrosales', '2025-11-26 23:49:54'),
(30, 'mouredev', 'carlocosr', 'https://github.com/carlocosr', '2025-11-26 23:49:54'),
(31, 'mouredev', 'cmgustavo', 'https://github.com/cmgustavo', '2025-11-26 23:49:54'),
(32, 'mouredev', 'jorgepeiteado', 'https://github.com/jorgepeiteado', '2025-11-26 23:49:54'),
(33, 'mouredev', 'achillar', 'https://github.com/achillar', '2025-11-26 23:49:54');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `repositorios`
--

CREATE TABLE `repositorios` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `repo_name` varchar(255) NOT NULL,
  `repo_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `repositorios`
--

INSERT INTO `repositorios` (`id`, `username`, `repo_name`, `repo_url`, `created_at`) VALUES
(1, 'SofiDuarte', 'IFTS-', 'https://github.com/SofiDuarte/IFTS-', '2025-11-20 11:41:38'),
(2, 'SofiDuarte', 'TallerMecanico', 'https://github.com/SofiDuarte/TallerMecanico', '2025-11-20 11:41:39'),
(7, 'ChristianC14', 'ChristianC14', 'https://github.com/ChristianC14/ChristianC14', '2025-11-20 23:53:43'),
(8, 'ChristianC14', 'IFTS-', 'https://github.com/ChristianC14/IFTS-', '2025-11-20 23:53:43'),
(9, 'ChristianC14', 'Taller_Mecanico_Christian', 'https://github.com/ChristianC14/Taller_Mecanico_Christian', '2025-11-20 23:53:43'),
(10, 'ChristianC14', 'Tarea_1', 'https://github.com/ChristianC14/Tarea_1', '2025-11-20 23:53:43'),
(11, 'mouredev', 'About-SwiftUI', 'https://github.com/mouredev/About-SwiftUI', '2025-11-26 23:49:54'),
(12, 'mouredev', 'adeviento-web', 'https://github.com/mouredev/adeviento-web', '2025-11-26 23:49:54'),
(13, 'mouredev', 'Android-Developer-Roadmap', 'https://github.com/mouredev/Android-Developer-Roadmap', '2025-11-26 23:49:54'),
(14, 'mouredev', 'Apple-Developer-Roadmap', 'https://github.com/mouredev/Apple-Developer-Roadmap', '2025-11-26 23:49:54'),
(15, 'mouredev', 'Code-Challenges', 'https://github.com/mouredev/Code-Challenges', '2025-11-26 23:49:54'),
(16, 'mouredev', 'code-history-day-web', 'https://github.com/mouredev/code-history-day-web', '2025-11-26 23:49:54'),
(17, 'mouredev', 'devs-list', 'https://github.com/mouredev/devs-list', '2025-11-26 23:49:54'),
(18, 'mouredev', 'dia-de-la-programacion-web', 'https://github.com/mouredev/dia-de-la-programacion-web', '2025-11-26 23:49:54'),
(19, 'mouredev', 'free-programming-books', 'https://github.com/mouredev/free-programming-books', '2025-11-26 23:49:54'),
(20, 'mouredev', 'hello-astro', 'https://github.com/mouredev/hello-astro', '2025-11-26 23:49:54'),
(21, 'mouredev', 'hello-bash-shell', 'https://github.com/mouredev/hello-bash-shell', '2025-11-26 23:49:54'),
(22, 'mouredev', 'Hello-Dynamic-Island', 'https://github.com/mouredev/Hello-Dynamic-Island', '2025-11-26 23:49:54'),
(23, 'mouredev', 'hello-git', 'https://github.com/mouredev/hello-git', '2025-11-26 23:49:54'),
(24, 'mouredev', 'hello-java', 'https://github.com/mouredev/hello-java', '2025-11-26 23:49:54'),
(25, 'mouredev', 'hello-javascript', 'https://github.com/mouredev/hello-javascript', '2025-11-26 23:49:54'),
(26, 'mouredev', 'Hello-Python', 'https://github.com/mouredev/Hello-Python', '2025-11-26 23:49:54'),
(27, 'mouredev', 'hello-sql', 'https://github.com/mouredev/hello-sql', '2025-11-26 23:49:54'),
(28, 'mouredev', 'hola-mundo-day-web', 'https://github.com/mouredev/hola-mundo-day-web', '2025-11-26 23:49:54'),
(29, 'mouredev', 'iOS12Calculator', 'https://github.com/mouredev/iOS12Calculator', '2025-11-26 23:49:54'),
(30, 'mouredev', 'iOSDevDirectory', 'https://github.com/mouredev/iOSDevDirectory', '2025-11-26 23:49:54'),
(31, 'mouredev', 'KotlinDesdeCero', 'https://github.com/mouredev/KotlinDesdeCero', '2025-11-26 23:49:54'),
(32, 'mouredev', 'KotlinDesdeCeroNivelMedio', 'https://github.com/mouredev/KotlinDesdeCeroNivelMedio', '2025-11-26 23:49:54'),
(33, 'mouredev', 'logica-aplicada', 'https://github.com/mouredev/logica-aplicada', '2025-11-26 23:49:54'),
(34, 'mouredev', 'LottieTwitterLikeAndroidTutorial', 'https://github.com/mouredev/LottieTwitterLikeAndroidTutorial', '2025-11-26 23:49:54'),
(35, 'mouredev', 'Memory-Game', 'https://github.com/mouredev/Memory-Game', '2025-11-26 23:49:54'),
(36, 'mouredev', 'Monthly-App-Challenge-2022', 'https://github.com/mouredev/Monthly-App-Challenge-2022', '2025-11-26 23:49:54'),
(37, 'mouredev', 'mouredev', 'https://github.com/mouredev/mouredev', '2025-11-26 23:49:54'),
(38, 'mouredev', 'MyAndroidWebView', 'https://github.com/mouredev/MyAndroidWebView', '2025-11-26 23:49:54'),
(39, 'mouredev', 'MyWKWebView', 'https://github.com/mouredev/MyWKWebView', '2025-11-26 23:49:54'),
(40, 'mouredev', 'nerdeame-ios', 'https://github.com/mouredev/nerdeame-ios', '2025-11-26 23:49:54');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `followers`
--
ALTER TABLE `followers`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `repositorios`
--
ALTER TABLE `repositorios`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `followers`
--
ALTER TABLE `followers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de la tabla `repositorios`
--
ALTER TABLE `repositorios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
