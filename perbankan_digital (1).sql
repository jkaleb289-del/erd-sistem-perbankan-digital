-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 04, 2026 at 07:06 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `perbankan_digital`
--

-- --------------------------------------------------------

--
-- Table structure for table `angsuran`
--

CREATE TABLE `angsuran` (
  `id_angsuran` int NOT NULL,
  `id_pinjaman` int NOT NULL,
  `angsuran` int NOT NULL,
  `jumlah_bayar` decimal(15,5) NOT NULL,
  `tanggal_bayar` date NOT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `angsuran`
--

INSERT INTO `angsuran` (`id_angsuran`, `id_pinjaman`, `angsuran`, `jumlah_bayar`, `tanggal_bayar`, `status`) VALUES
(1, 1, 1, 437500.00000, '2026-12-04', 'Lunas');

-- --------------------------------------------------------

--
-- Table structure for table `jenis_rekening`
--

CREATE TABLE `jenis_rekening` (
  `id_jenis` int NOT NULL,
  `nama_jenis` varchar(50) NOT NULL,
  `biaya_admin` decimal(15,2) NOT NULL,
  `saldo_minimum` decimal(15,5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jenis_rekening`
--

INSERT INTO `jenis_rekening` (`id_jenis`, `nama_jenis`, `biaya_admin`, `saldo_minimum`) VALUES
(1, 'reguler', 2500.00, 50000.00000);

-- --------------------------------------------------------

--
-- Table structure for table `kartu_atm`
--

CREATE TABLE `kartu_atm` (
  `id_kartu` int NOT NULL,
  `id_rekening` int NOT NULL,
  `nomor_kartu` varchar(20) NOT NULL,
  `tanggal_kadaluarsa` date NOT NULL,
  `status_kartu` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kartu_atm`
--

INSERT INTO `kartu_atm` (`id_kartu`, `id_rekening`, `nomor_kartu`, `tanggal_kadaluarsa`, `status_kartu`) VALUES
(1, 6, '5200123400000002', '2030-12-31', 'Aktif');

-- --------------------------------------------------------

--
-- Table structure for table `mutasi_saldo`
--

CREATE TABLE `mutasi_saldo` (
  `id_mutasi` int NOT NULL,
  `id_rekening` int NOT NULL,
  `id_transaksi` int NOT NULL,
  `jenis_mutasi` varchar(20) NOT NULL,
  `saldo_awal` decimal(15,2) NOT NULL,
  `saldo_akhir` decimal(15,2) NOT NULL,
  `tanggal_mutasi` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `mutasi_saldo`
--

INSERT INTO `mutasi_saldo` (`id_mutasi`, `id_rekening`, `id_transaksi`, `jenis_mutasi`, `saldo_awal`, `saldo_akhir`, `tanggal_mutasi`) VALUES
(1, 6, 1, 'debit', 1500000.00, 1300000.00, '2026-12-04 13:45:22');

-- --------------------------------------------------------

--
-- Table structure for table `nasabah`
--

CREATE TABLE `nasabah` (
  `id_nasabah` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `nik` varchar(20) NOT NULL,
  `alamat` text NOT NULL,
  `no_telepon` varchar(15) NOT NULL,
  `email` varchar(100) NOT NULL,
  `tanggal_lahir` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `nasabah`
--

INSERT INTO `nasabah` (`id_nasabah`, `nama`, `nik`, `alamat`, `no_telepon`, `email`, `tanggal_lahir`) VALUES
(6, 'Andi Pratama', '3374011501990001', 'Surakarta, Jawa Tengah', '081234560001', 'andi.pratama@example.com', '1999-01-15'),
(7, 'Siti Rahmawati', '3374022202000002', 'Sukoharjo, Jawa Tengah', '081234560002', 'siti.rahmawati@example.com', '2000-02-22'),
(8, 'Budi Santoso', '3374031001980003', 'Klaten, Jawa Tengah', '081234560003', 'budi.santoso@example.com', '1998-03-10'),
(9, 'Dewi Lestari', '3374040502010004', 'Karanganyar, Jawa Tengah', '081234560004', 'dewi.lestari@example.com', '2001-04-05'),
(10, 'Rizky Firmansyah', '3374051819970005', 'Boyolali, Jawa Tengah', '081234560005', 'rizky.firmansyah@example.com', '1997-05-18'),
(11, 'Andi Pratama', '3374011501990001', 'Surakarta, Jawa Tengah', '081234560001', 'andi.pratama@example.com', '1999-01-15'),
(12, 'Andi Pratama', '3374011501990001', 'Surakarta, Jawa Tengah', '081234560001', 'andi.pratama@example.com', '1999-01-15');

-- --------------------------------------------------------

--
-- Table structure for table `pinjaman`
--

CREATE TABLE `pinjaman` (
  `id_pinjaman` int NOT NULL,
  `id_nasabah` int NOT NULL,
  `jumlah_pinjaman` decimal(15,2) NOT NULL,
  `bunga` decimal(5,2) NOT NULL,
  `tenor` int NOT NULL,
  `tanggal_pinjaman` date NOT NULL,
  `status_pinjaman` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pinjaman`
--

INSERT INTO `pinjaman` (`id_pinjaman`, `id_nasabah`, `jumlah_pinjaman`, `bunga`, `tenor`, `tanggal_pinjaman`, `status_pinjaman`) VALUES
(1, 6, 5000000.00, 5.00, 12, '2026-10-01', 'disetujui');

-- --------------------------------------------------------

--
-- Table structure for table `rekening`
--

CREATE TABLE `rekening` (
  `id_rekening` int NOT NULL,
  `id_nasabah` int NOT NULL,
  `id_jenis` int NOT NULL,
  `nomer_rekening` varchar(20) NOT NULL,
  `saldo` decimal(15,2) NOT NULL,
  `tanggal_dibuat` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `rekening`
--

INSERT INTO `rekening` (`id_rekening`, `id_nasabah`, `id_jenis`, `nomer_rekening`, `saldo`, `tanggal_dibuat`, `status`) VALUES
(6, 6, 1, '1000000003', 7500000.00, '2026-12-04 13:37:21', 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int NOT NULL,
  `id_rekening` int NOT NULL,
  `jenis_transaksi` varchar(30) NOT NULL,
  `jumlah` decimal(15,2) NOT NULL,
  `tanggal_transaksi` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `keterangan` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `id_rekening`, `jenis_transaksi`, `jumlah`, `tanggal_transaksi`, `keterangan`) VALUES
(1, 6, 'setor', 100000.00, '2026-12-04 13:40:06', 'Setoran tunai');

-- --------------------------------------------------------

--
-- Table structure for table `transfer`
--

CREATE TABLE `transfer` (
  `id_transfer` int NOT NULL,
  `id_transaksi` int NOT NULL,
  `rekening_asal` int NOT NULL,
  `rekening_tujuan` int NOT NULL,
  `biaya_transfer` decimal(15,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `angsuran`
--
ALTER TABLE `angsuran`
  ADD PRIMARY KEY (`id_angsuran`),
  ADD KEY `id_pinjaman` (`id_pinjaman`);

--
-- Indexes for table `jenis_rekening`
--
ALTER TABLE `jenis_rekening`
  ADD PRIMARY KEY (`id_jenis`);

--
-- Indexes for table `kartu_atm`
--
ALTER TABLE `kartu_atm`
  ADD PRIMARY KEY (`id_kartu`),
  ADD KEY `id_rekening` (`id_rekening`);

--
-- Indexes for table `mutasi_saldo`
--
ALTER TABLE `mutasi_saldo`
  ADD PRIMARY KEY (`id_mutasi`),
  ADD KEY `id_rekening` (`id_rekening`),
  ADD KEY `id_transaksi` (`id_transaksi`);

--
-- Indexes for table `nasabah`
--
ALTER TABLE `nasabah`
  ADD PRIMARY KEY (`id_nasabah`);

--
-- Indexes for table `pinjaman`
--
ALTER TABLE `pinjaman`
  ADD PRIMARY KEY (`id_pinjaman`),
  ADD KEY `id_nasabah` (`id_nasabah`);

--
-- Indexes for table `rekening`
--
ALTER TABLE `rekening`
  ADD PRIMARY KEY (`id_rekening`),
  ADD KEY `id_nasabah` (`id_nasabah`),
  ADD KEY `id_jenis` (`id_jenis`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `id_rekening` (`id_rekening`);

--
-- Indexes for table `transfer`
--
ALTER TABLE `transfer`
  ADD PRIMARY KEY (`id_transfer`),
  ADD UNIQUE KEY `id_transaksi` (`id_transaksi`),
  ADD KEY `rekening_asal` (`rekening_asal`),
  ADD KEY `rekening_tujuan` (`rekening_tujuan`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `angsuran`
--
ALTER TABLE `angsuran`
  MODIFY `id_angsuran` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `jenis_rekening`
--
ALTER TABLE `jenis_rekening`
  MODIFY `id_jenis` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `kartu_atm`
--
ALTER TABLE `kartu_atm`
  MODIFY `id_kartu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `mutasi_saldo`
--
ALTER TABLE `mutasi_saldo`
  MODIFY `id_mutasi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `nasabah`
--
ALTER TABLE `nasabah`
  MODIFY `id_nasabah` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pinjaman`
--
ALTER TABLE `pinjaman`
  MODIFY `id_pinjaman` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `rekening`
--
ALTER TABLE `rekening`
  MODIFY `id_rekening` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `transfer`
--
ALTER TABLE `transfer`
  MODIFY `id_transfer` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `angsuran`
--
ALTER TABLE `angsuran`
  ADD CONSTRAINT `angsuran_ibfk_1` FOREIGN KEY (`id_pinjaman`) REFERENCES `pinjaman` (`id_pinjaman`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `kartu_atm`
--
ALTER TABLE `kartu_atm`
  ADD CONSTRAINT `kartu_atm_ibfk_1` FOREIGN KEY (`id_rekening`) REFERENCES `rekening` (`id_rekening`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `mutasi_saldo`
--
ALTER TABLE `mutasi_saldo`
  ADD CONSTRAINT `mutasi_saldo_ibfk_1` FOREIGN KEY (`id_rekening`) REFERENCES `rekening` (`id_rekening`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mutasi_saldo_ibfk_2` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pinjaman`
--
ALTER TABLE `pinjaman`
  ADD CONSTRAINT `pinjaman_ibfk_1` FOREIGN KEY (`id_nasabah`) REFERENCES `nasabah` (`id_nasabah`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `rekening`
--
ALTER TABLE `rekening`
  ADD CONSTRAINT `rekening_ibfk_1` FOREIGN KEY (`id_nasabah`) REFERENCES `nasabah` (`id_nasabah`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `rekening_ibfk_2` FOREIGN KEY (`id_jenis`) REFERENCES `jenis_rekening` (`id_jenis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`id_rekening`) REFERENCES `rekening` (`id_rekening`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transfer`
--
ALTER TABLE `transfer`
  ADD CONSTRAINT `transfer_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `transfer_ibfk_2` FOREIGN KEY (`rekening_asal`) REFERENCES `rekening` (`id_rekening`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `transfer_ibfk_3` FOREIGN KEY (`rekening_tujuan`) REFERENCES `rekening` (`id_rekening`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
