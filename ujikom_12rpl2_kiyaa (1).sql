-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Feb 13, 2026 at 10:06 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ujikom_12rpl2_kiyaa`
--

-- --------------------------------------------------------

--
-- Table structure for table `input-aspirasi`
--

CREATE TABLE `input-aspirasi` (
  `id-pelaporan` int NOT NULL,
  `nis` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `id-kategori` int NOT NULL,
  `lokasi` varchar(50) NOT NULL,
  `ket` varchar(50) NOT NULL,
  `status` enum('menunggu','proses','selesai','') NOT NULL,
  `feedback` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `tanggal` timestamp NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `input-aspirasi`
--

INSERT INTO `input-aspirasi` (`id-pelaporan`, `nis`, `id-kategori`, `lokasi`, `ket`, `status`, `feedback`, `tanggal`) VALUES
(4, '01', 2, 'Lab RPL', 'Keinjek', 'proses', NULL, '0000-00-00 00:00:00'),
(25, '01', 2, 'kantor', 'blablabla', 'proses', NULL, '0000-00-00 00:00:00'),
(26, '01', 2, 'kantor', 'ssss', 'proses', NULL, '0000-00-00 00:00:00'),
(27, '01', 2, 'lab', 'ac rusak', 'proses', NULL, '0000-00-00 00:00:00'),
(28, '01', 2, 'lab', 'hh', 'proses', NULL, '2026-02-12 17:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id-kategori` int NOT NULL,
  `ket-kategori` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id-kategori`, `ket-kategori`) VALUES
(1, 'sarana kelas'),
(2, 'lingkungan'),
(3, 'kantor');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `username` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `password` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `role` enum('admin','siswa') NOT NULL DEFAULT 'siswa',
  `nis` varchar(20) DEFAULT NULL,
  `kelas` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `role`, `nis`, `kelas`) VALUES
(1, 'kiyaa', '12345', 'admin', '01', '12 rpl 2'),
(10, 'juhoon', '$2y$10$t1aM5aZ0BE7dpZz3MkfKv.NCVyUXPjZ944nC1kdW1.IfBDzV9nCsa', 'siswa', '006', '12 rpl 2'),
(11, 'juhoon', '12345', 'siswa', '04', '12 rpl 2'),
(12, 'kim jju', '$2y$10$gX.FNoL9Y2.j/xyJe/..H.3ldv0gf28nOVW8ND4S46U.2tVhSzhQ.', 'siswa', NULL, NULL),
(14, 'juju', '$2y$10$plyQp8MPb1Y2O4mqs9sZdu/hoWaWAaJbOALInT0IhSJpfllmSvmqu', 'siswa', '02', '12 rpl 2');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `input-aspirasi`
--
ALTER TABLE `input-aspirasi`
  ADD PRIMARY KEY (`id-pelaporan`),
  ADD KEY `nis` (`nis`),
  ADD KEY `id-kategori` (`id-kategori`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id-kategori`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nis` (`nis`),
  ADD UNIQUE KEY `nis_2` (`nis`),
  ADD UNIQUE KEY `nis_3` (`nis`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `input-aspirasi`
--
ALTER TABLE `input-aspirasi`
  MODIFY `id-pelaporan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id-kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `input-aspirasi`
--
ALTER TABLE `input-aspirasi`
  ADD CONSTRAINT `input-aspirasi_ibfk_1` FOREIGN KEY (`nis`) REFERENCES `user` (`nis`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `input-aspirasi_ibfk_2` FOREIGN KEY (`id-kategori`) REFERENCES `kategori` (`id-kategori`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
