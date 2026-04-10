-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 10 Apr 2026 pada 04.26
-- Versi server: 10.4.6-MariaDB
-- Versi PHP: 7.3.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `peminjaman_alat_bayi`
--
CREATE DATABASE IF NOT EXISTS `peminjaman_alat_bayi` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `peminjaman_alat_bayi`;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_aktivitas`
--

CREATE TABLE `tabel_aktivitas` (
  `id_log` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `aksi` varchar(255) DEFAULT NULL,
  `waktu` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tabel_aktivitas`
--

INSERT INTO `tabel_aktivitas` (`id_log`, `id_user`, `aksi`, `waktu`) VALUES
(1, 1, 'Admin Login ke Sistem', '2026-02-16 03:01:33'),
(2, 1, 'Menambahkan data alat baru: Stroller Pliko', '2026-02-16 03:01:33'),
(3, 3, 'Member melihat daftar alat bayi', '2026-02-16 03:01:33'),
(4, 1, 'Mengubah status peminjaman menjadi Dipinjam', '2026-02-16 03:01:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_alat`
--

CREATE TABLE `tabel_alat` (
  `id_alat` int(11) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `nama_alat` varchar(50) NOT NULL,
  `stok` int(11) NOT NULL,
  `harga_sewa` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tabel_alat`
--

INSERT INTO `tabel_alat` (`id_alat`, `id_kategori`, `nama_alat`, `stok`, `harga_sewa`) VALUES
(2, 2, 'Box Bayi Kayu Cocolatte', 2, 100000),
(3, 3, 'Pompa ASI Spectra S1', 10, 150000),
(4, 4, 'Baby Walker Family Musik', 5, 35000),
(5, 5, 'Car Seat Joie Tilt', 3, 75000),
(6, 6, 'High Chair Cocolatte', 8, 45000),
(7, 7, 'Bouncer Sugar Baby', 10, 30000),
(8, 8, 'Sterilizer Baby Safe', 5, 40000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_kategori`
--

CREATE TABLE `tabel_kategori` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tabel_kategori`
--

INSERT INTO `tabel_kategori` (`id_kategori`, `nama_kategori`) VALUES
(1, 'stroller pliko'),
(2, 'Box Bayi'),
(3, 'Pompa ASI'),
(4, 'Baby Walker'),
(5, 'Car Seat'),
(6, 'High Chair'),
(7, 'Bouncer'),
(8, 'Sterilizer');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_peminjaman`
--

CREATE TABLE `tabel_peminjaman` (
  `id_peminjaman` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `id_alat` int(11) DEFAULT NULL,
  `tgl_pinjam` date DEFAULT NULL,
  `tgl_kembali` date DEFAULT NULL,
  `status` enum('Proses','Dipinjam','Kembali') NOT NULL DEFAULT 'Proses'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tabel_peminjaman`
--

INSERT INTO `tabel_peminjaman` (`id_peminjaman`, `id_user`, `id_alat`, `tgl_pinjam`, `tgl_kembali`, `status`) VALUES
(1, 3, 1, '2026-02-10', '2026-02-15', 'Dipinjam'),
(2, 3, 3, '2026-02-16', '2026-02-20', 'Proses'),
(3, 3, 4, '2026-03-12', '2026-03-13', 'Kembali'),
(4, 3, 2, '2026-04-01', '2026-04-02', 'Kembali'),
(5, 3, 2, '2026-04-02', '2026-04-02', 'Kembali');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_pengembalian`
--

CREATE TABLE `tabel_pengembalian` (
  `id_pengembalian` int(11) NOT NULL,
  `id_peminjaman` int(11) DEFAULT NULL,
  `tgl_kembali_asli` date DEFAULT NULL,
  `denda` int(11) DEFAULT 0,
  `kondisi_barang` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tabel_pengembalian`
--

INSERT INTO `tabel_pengembalian` (`id_pengembalian`, `id_peminjaman`, `tgl_kembali_asli`, `denda`, `kondisi_barang`) VALUES
(1, 1, '2026-02-15', 0, 'Mulus, lengkap'),
(2, 2, '2026-02-21', 10000, 'Lecet sedikit di roda');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_user`
--

CREATE TABLE `tabel_user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(15) NOT NULL,
  `password` varchar(15) NOT NULL,
  `nama_lengkap` varchar(20) NOT NULL,
  `level` enum('admin','petugas','peminjaman') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tabel_user`
--

INSERT INTO `tabel_user` (`id_user`, `username`, `password`, `nama_lengkap`, `level`) VALUES
(1, 'admin', '123', 'rere admin', 'admin'),
(2, 'dwi_petugas', '123', 'Dwi Petugas', 'petugas'),
(3, 'dwi_member', '123', 'Dwi Peminjam', 'peminjaman');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tabel_aktivitas`
--
ALTER TABLE `tabel_aktivitas`
  ADD PRIMARY KEY (`id_log`);

--
-- Indeks untuk tabel `tabel_alat`
--
ALTER TABLE `tabel_alat`
  ADD PRIMARY KEY (`id_alat`);

--
-- Indeks untuk tabel `tabel_kategori`
--
ALTER TABLE `tabel_kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indeks untuk tabel `tabel_peminjaman`
--
ALTER TABLE `tabel_peminjaman`
  ADD PRIMARY KEY (`id_peminjaman`);

--
-- Indeks untuk tabel `tabel_pengembalian`
--
ALTER TABLE `tabel_pengembalian`
  ADD PRIMARY KEY (`id_pengembalian`);

--
-- Indeks untuk tabel `tabel_user`
--
ALTER TABLE `tabel_user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tabel_aktivitas`
--
ALTER TABLE `tabel_aktivitas`
  MODIFY `id_log` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tabel_alat`
--
ALTER TABLE `tabel_alat`
  MODIFY `id_alat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `tabel_kategori`
--
ALTER TABLE `tabel_kategori`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `tabel_peminjaman`
--
ALTER TABLE `tabel_peminjaman`
  MODIFY `id_peminjaman` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `tabel_pengembalian`
--
ALTER TABLE `tabel_pengembalian`
  MODIFY `id_pengembalian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tabel_user`
--
ALTER TABLE `tabel_user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
