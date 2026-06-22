-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Apr 03, 2026 at 04:46 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `desa-laravel`
--

-- --------------------------------------------------------

--
-- Table structure for table `agamas`
--

CREATE TABLE `agamas` (
  `id` bigint UNSIGNED NOT NULL,
  `agama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `penganut` int NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `agamas`
--

INSERT INTO `agamas` (`id`, `agama`, `penganut`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Islam', 100, 1, '2025-02-11 03:21:45', '2025-02-11 03:21:45'),
(2, 'Kristen', 0, 1, '2025-02-11 03:21:45', '2026-03-08 14:56:13'),
(3, 'Katolik', 0, 1, '2025-02-11 03:21:45', '2026-03-08 14:56:24'),
(4, 'Hindu', 0, 1, '2025-02-11 03:21:45', '2026-03-08 14:56:34'),
(5, 'Budha', 0, 1, '2025-02-11 03:21:45', '2026-03-08 14:56:47'),
(6, 'Konghucu', 0, 1, '2025-02-11 03:21:45', '2026-03-08 14:56:56');

-- --------------------------------------------------------

--
-- Table structure for table `anggarans`
--

CREATE TABLE `anggarans` (
  `id` bigint UNSIGNED NOT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `gambar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `anggarans`
--

INSERT INTO `anggarans` (`id`, `judul`, `slug`, `keterangan`, `gambar`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Rincian Dana Desa 2024', 'rincian-dana-desa', '<p>Contoh saja</p>', 'img-anggaran//67aaf242796a8.jpeg', 1, '2025-02-11 06:46:26', '2025-02-11 06:46:49'),
(2, 'Rincian 2025', 'rincian-2025', '<p>Contoh Saja</p>', 'img-anggaran//67aaf2a551c24.png', 1, '2025-02-11 06:48:05', '2025-02-11 06:48:05');

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` bigint UNSIGNED NOT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `views` bigint UNSIGNED NOT NULL DEFAULT '0',
  `excerpt` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `isi_pengumuman` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `beritas`
--

CREATE TABLE `beritas` (
  `id` bigint UNSIGNED NOT NULL,
  `gambar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `excerpt` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `views` bigint UNSIGNED NOT NULL DEFAULT '0',
  `body` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `status_id` bigint UNSIGNED NOT NULL,
  `kategori_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `beritas`
--

INSERT INTO `beritas` (`id`, `gambar`, `judul`, `excerpt`, `slug`, `views`, `body`, `user_id`, `status_id`, `kategori_id`, `created_at`, `updated_at`) VALUES
(3, 'img-berita/H8443wh3arczDBVbWbE98gPOH6oB5rbWcL5mi91G.jpg', 'Hujan Es di Desa Riang Bandung', 'BANDUNG, DISWAY.ID - DPRD Kota Bandung mendorong cagar budaya agar menjadi salah satu destinasi pari...', 'hujan-es-di-desa-riang-bandung', 3, '<p><strong>BANDUNG, DISWAY.ID</strong> - DPRD <a href=\"https://disway.id/listtag/37505/kota-bandung\">Kota Bandung</a> mendorong <a href=\"https://disway.id/listtag/46703/cagar-budaya\">cagar budaya</a> agar menjadi salah satu <a href=\"https://disway.id/listtag/534325/destinasi-pariwisata\">destinasi pariwisata</a> di <a href=\"https://disway.id/listtag/37505/kota-bandung\">Kota Bandung</a>.</p><p>Aturan soal itu pun kini tengah dibahas oleh Pansus 4 <a href=\"https://disway.id/listtag/87535/dprd-kota-bandung\">DPRD Kota Bandung</a> berupa Rancangan Peraturan Daerah (Raperda) tentang Pengelolaan Cagar Budaya.</p><p>Perlu diketahui, Pansus 4 DPRD Kota Bandung membahas dua raperda, yakni Raperda tentang Perubahan Kedua Atas Peraturan Daerah (Perda) Nomor 8 Tahun 2016 tentang Pembentukan dan Susunan Perangkat Daerah serta Raperda tentang Pengelolaan Cagar Budaya</p><p>Menurut anggota Pansus 4 DPRD Kota Bandung, Susanto Triyogo Adiputro S.ST.,M.T., dalam upaya mendorong cagar budaya menjadi destinasi wisata&nbsp; maka harus didukung infrastruktur yang memadai</p><p>Selain itu juga perlu adanya kebijakan sistem pengelolaan terpadu yang terintergritas antar SKPD (satuan kerja perangkat daerah) pendukung dan stakeholder&nbsp; lainnya.</p><p>\"Ini masih proses (pembahasan Perda). Mudah-mudahan proses ini dalam rangka Kota Bandung dengan berbagai sejarah, budaya dan juga latar belakang historinya yang sangat kuat sehingga bagaimana beberapa peninggalan-peninggalan sejarah ini bisa kita lestarikan dan support,\" ujarnya.</p><p>Secara garis besar, kata Susanto, ada 5 hal yang dibahas dalam perda ini yakni berkaitan dengan penyelamatan, pengamanan, sistem zonasi, pemeliharaan dan pemugaran.</p><p>Kelima hal ini sangat bekaitan erat dengan pelestarian dan perlindungan cagar budaya.</p><p>\"Di dalam sistem zonasi ini pun dibagi-bagi, ada yang disebut zonasi inti, ada yang disebut zonasi penyangga dan ada zonasi pengembangan, dan atau zonasi penunjang,\" terangnya.</p>', 1, 2, 5, '2025-02-11 06:30:02', '2026-01-12 01:19:08'),
(4, 'img-berita/LRrqx9zzGtiDgF8b96YU28oeqvpL5131Rk8GaVgl.jpg', 'Bhabinkamtibmas Polsek Madang Suku II, Laksanakan Monitoring Pertumbuhan Jagung, Dukung Asta Cita Presiden RI', 'Bhabinkamtibmas Polsek Madang Suku II, Polres Oku Timur, Polda Sumsel, Bripka, Purwanto melaksanakan...', 'bhabinkamtibmas-polsek-madang-suku-ii-laksanakan-monitoring-pertumbuhan-jagung-dukung-asta-cita-presiden-ri', 2, '<p>Bhabinkamtibmas Polsek Madang Suku II, Polres Oku Timur, Polda Sumsel, Bripka, Purwanto melaksanakan kegiatan pengecekan perkembangan pertumbuhan tanaman jagung di lahan binaan dengan luas 1 hektar yang berlokasi di Desa Riang Bandung Ilir Kecamatan Madang Suku II Kabupaten OKU Timur, Kamis (26/02/2026).</p><p>“Kegiatan pengecekan rutin ini dilakukan untuk memastikan tanaman tumbuh dengan baik dan memberikan motivasi kepada petani agar terus semangat dalam mengelola lahan dan kehadiran Bhabinkamtibmas di tengah masyarakat bukan hanya untuk menjaga keamanan, tetapi juga ikut mendorong kegiatan positif yang dapat meningkatkan kesejahteraan warga” ucap Kapolsek Madang Suku II, Iptu, Ario Wibowo, ST.</p><p>Melalui kegiatan pengecekan ini, diharapkan sinergi antara Polri dan masyarakat semakin kuat, serta mampu menjaga ketersediaan bahan pangan di wilayah hukum Polsek Madang Suku II.</p><p>Selanjutnya kata Kapolsek “Kami ingin memastikan bahwa program ketahanan pangan ini benar-benar memberikan manfaat nyata bagi masyarakat, khususnya di desa binaan kami,” tambahnya, tutupnya.</p>', 1, 2, 1, '2026-03-07 18:15:55', '2026-03-07 18:16:39'),
(5, 'img-berita/VtXQKHwc4rHAQgWwNrVnr9Ja5Vd3NU8tBPKpUJZZ.jpg', 'Kapolsek Madang Suku II, Hadiri Evaluasi Pelaksanaan Fasilitasi Intervensi Sumber Daya Pembangunan Desa Di Desa Riang Bandung', 'Kapolsek Madang Suku II, Polres Oku Timur, Polda Sumsel, Iptu, Ario Wibowo, ST. hadiri kegiatan Eval...', 'kapolsek-madang-suku-ii-hadiri-evaluasi-pelaksanaan-fasilitasi-intervensi-sumber-daya-pembangunan-desa-di-desa-riang-bandung', 4, '<p>Kapolsek Madang Suku II, Polres Oku Timur, Polda Sumsel, Iptu, Ario Wibowo, ST. hadiri kegiatan Evaluasi Pelaksanaan Fasilitasi Intervensi Sumber Daya Pembangunan Desa Oleh BNN Kab. OKU Timur di Desa Riang Bandung Kecamatan Madang Suku II, Kab. Oku Timur, Rabu (26/11/2025).</p><p>“Kami Polsek Madang Suku II, tentunya mendukung penuh terhadap kegiatan ini dan Komitmen kuat perang terhadap Narkoba khususnya di wilayah hukum Polsek Madang Suku II ” ucap Kapolsek Madang Suku II, Iptu, Ario Wibowo, ST.&nbsp;</p><p>Kegiatan ini turut dihadiri oleh Kepala BNN Kab. Oku Timur,Perwakilan Bappeda dan Litbang Kab. Oku Timur, Perwakilan Dinas PMD Kab. Oku Timur</p><p>Kapolsek Madang Suku II , Camat Madang Suku II diwakili Kasi PMD ,Staf BNNK Oku Timur, Kanit IK Polsek Madang Suku II, Kepala Desa Riang Bandung, Relawan Anti Narkoba Desa Riang Bandung dan Masyarakat Desa Riang Bandung.</p><p>Terpisah, Kepala BNN Kab. OKU Timur, AKBP, EfriyanntobTambunan, M.M., menegaskan ” Penyalahgunaan narkoba merupakan salah satu kejahatan luar biasa. Sehingga Pemerintah harus bersinergi dengan semua stakeholder dan instansi terkait serta seluruh masyarakat untuk bersatu mengambil langkah-langkah strategis dalam melawan dan memerangi narkoba”tegasnya.&nbsp;</p><p>“Dan Program Desa Bersih Narkoba (Bersinar) merupakan salah satu upaya pencegahan dan penanganan penyalahgunaan narkoba di tingkat desa , yang bertujuan untuk meningkatkan pendampingan masyarakat desa dalam penyelenggaraan fasilitas Desa Bersih Narkoba (Desa Bersinar) yang dikelola secara partisipatif, terpadu, dan berkelanjutan berbasis pendayagunaan sumber daya d iDesa” tutupnya.</p>', 1, 2, 5, '2026-03-07 18:19:15', '2026-04-03 13:31:23');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `berita_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `nama`, `email`, `body`, `berita_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'samsudin', 'samsudin@gmail.com', 'semoga agenda desa bersinar bisa berjalan dengan baik', 5, NULL, '2026-03-10 15:38:01', '2026-03-10 15:38:01');

-- --------------------------------------------------------

--
-- Table structure for table `comment_replies`
--

CREATE TABLE `comment_replies` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `comment_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `galleries`
--

CREATE TABLE `galleries` (
  `id` bigint UNSIGNED NOT NULL,
  `gambar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `galleries`
--

INSERT INTO `galleries` (`id`, `gambar`, `keterangan`, `user_id`, `created_at`, `updated_at`) VALUES
(2, 'img-gallery//69ad8f7116dd1.jpeg', 'Reses', 1, '2025-02-11 06:35:24', '2026-03-08 15:02:09'),
(3, 'img-gallery//69ad8f88c0d58.jpeg', 'Musyarawah', 1, '2025-02-11 06:36:15', '2026-03-08 15:02:32'),
(4, 'img-gallery//69ad8fa0c2ebb.jpeg', 'Sirekap', 1, '2025-02-11 06:36:56', '2026-03-08 15:02:56');

-- --------------------------------------------------------

--
-- Table structure for table `jenis_kelamins`
--

CREATE TABLE `jenis_kelamins` (
  `id` bigint UNSIGNED NOT NULL,
  `jenis_kelamin` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah` int NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jenis_kelamins`
--

INSERT INTO `jenis_kelamins` (`id`, `jenis_kelamin`, `jumlah`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Laki-laki', 1595, 1, '2025-02-11 03:21:45', '2026-03-08 14:58:45'),
(2, 'Perempuan', 1556, 1, '2025-02-11 03:21:45', '2026-03-08 14:59:00');

-- --------------------------------------------------------

--
-- Table structure for table `kategoris`
--

CREATE TABLE `kategoris` (
  `id` bigint UNSIGNED NOT NULL,
  `kategori` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategoris`
--

INSERT INTO `kategoris` (`id`, `kategori`, `slug`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Teknologi', 'teknologi', 1, '2025-02-11 03:21:45', '2025-02-11 03:21:45'),
(2, 'Kesenian', 'kesenian', 1, '2025-02-11 03:21:45', '2025-02-11 03:21:45'),
(3, 'UMKM', 'umkm', 1, '2025-02-11 06:05:44', '2025-02-11 06:05:44'),
(4, 'pariwisata', 'pariwisata', 1, '2025-02-11 06:26:07', '2025-02-11 06:26:07'),
(5, 'kebudayaan', 'hujan-es-di-desa-riang-bandung', 1, '2025-10-21 14:03:29', '2025-10-21 14:03:29');

-- --------------------------------------------------------

--
-- Table structure for table `kontaks`
--

CREATE TABLE `kontaks` (
  `id` bigint UNSIGNED NOT NULL,
  `lokasi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_hp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kontaks`
--

INSERT INTO `kontaks` (`id`, `lokasi`, `email`, `no_hp`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Riang Bandung', 'febrikardi1@gmail.com', '081274909688', 1, '2025-02-11 03:21:45', '2025-09-17 07:02:57');

-- --------------------------------------------------------

--
-- Table structure for table `layanans`
--

CREATE TABLE `layanans` (
  `id` bigint UNSIGNED NOT NULL,
  `layanan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `persyaratan` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `layanans`
--

INSERT INTO `layanans` (`id`, `layanan`, `persyaratan`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Tata Cara Daftar Nikah', '<p><strong>Pendaftaran online (SIMKAH)</strong></p><ol><li>Akses situs <a href=\"https://simkah4.kemenag.go.id/\">simkah4.kemenag.go.id</a>.</li><li>Buat akun Simkah dengan email Anda dan verifikasi melalui kode OTP.</li><li>Masuk Ke akun &nbsp;dan &nbsp;pilih menu “Daftar Nikah”.</li><li>Isi data dan pilih lokasi dan waktu pelaksanaan akad nikah</li><li>masukkan data calon suami, calon istri, orang tua, dan wali nikah.</li><li>Unggah semua dokumen yang diperlukan.</li><li>Cetak Bukti Pendaftaran &nbsp;nikah.</li><li>Setelah Verifikasi oleh KUA, anda dapat mencetak bukti pendaftaran.</li></ol><p><strong>Pendaftaran Langsung di KUA</strong></p><ol><li>MInta surat Pengantar &nbsp;dari ketua RT setempat.</li><li>Bawa Surat pengantar ke kelurahan untuk mendapatkan surat pengantar ke KUA (Model N1, N2, N3, N4.</li><li>Kunjungi KUA dengan Membawa semua persyaratan dokumen.</li><li>Petugas Akan memverifikasi data dan dokumen anda.</li><li>ikuti sesi bimbingan perkawinan jika diwajibkan.</li><li>tentukan hari dan waktu pelaksanaan akad nikah di KUA.</li></ol><p><strong>Persyaratan Dokumen</strong></p><ol><li>Fotokopi Kartu Tanda Penduduk (KTP).</li><li>Fotokopi Kartu Keluarga (KK).</li><li>Fotokopi Akta Lahir.</li><li>Surat Pengantar Nikah dari Desa/Kelurahan.</li><li>Surat Persetujuan mempelai (Model N4).</li><li>Surat Izin Orang Tua (Model N5) Jika dibawah 21 Tahun.</li><li>Pas Foto</li><li>Akta Cerai atau Akta Kematian bagi duda/janda.</li><li>Surat Rekomendasi Nikah Dari KUA Kecamatan setempat jika menikah di luar kota</li><li>Surat Keterangan belum menikah dari kelurahan.</li><li>Surat Pernyataan jejaka/gadis bermaterai Rp. 10.000.</li></ol><p>&nbsp;</p>', 1, '2025-02-11 06:23:03', '2025-10-21 13:09:47'),
(2, 'Pendaftaran KTP', '<p><strong>Datang Langsung ke Kantor Dukcapil/Kelurahan/Kecamatan</strong></p><ol><li><strong>Siapkan dokumen:</strong> Fotokopi Kartu Keluarga (KK) dan dokumen lain yang mungkin diperlukan (seperti akta kelahiran, ijazah, atau buku nikah untuk pemula).&nbsp;</li><li><strong>Datang ke kantor:</strong> Kunjungi kantor Dukcapil, kelurahan, atau kecamatan terdekat. Pastikan Anda datang sendiri karena tidak bisa diwakilkan. <strong>Ambil nomor antrean:</strong> Ambil nomor antrean dan tunggu hingga nama Anda dipanggil petugas.&nbsp;</li><li><strong>Serahkan dokumen:</strong> Petugas akan memeriksa kelengkapan dokumen persyaratan Anda.&nbsp;</li><li><strong>Perekaman data:</strong> Petugas akan melakukan perekaman data biometrik, termasuk foto, sidik jari, dan tanda tangan digital. Anda akan diminta untuk melakukan scan retina mata juga.&nbsp;</li><li><strong>Tanda bukti:</strong> Anda akan mendapatkan tanda bukti penyelesaian perekaman data biometrik.&nbsp;</li><li><strong>Ambil KTP:</strong> Tunggu proses pencetakan selesai. Anda akan diinformasikan untuk mengambil e-KTP fisik Anda yang biasanya membutuhkan waktu beberapa hari kerja.&nbsp;</li></ol><p><strong>Menggunakan Aplikasi Identitas Kependudukan Digital (IKD)</strong></p><p><strong>Unduh aplikasi:</strong></p><p>Unduh aplikasi IKD (Identitas Kependudukan Digital) dari Google Play Store.&nbsp;</p><ol><li><strong>Daftar dan verifikasi data: </strong>Buka aplikasi IKD, masukkan NIK, email, dan nomor ponsel. Lakukan verifikasi data melalui pemadanan \"Face Recognition\" atau verifikasi wajah.&nbsp;</li><li><strong>Scan QR code: </strong>Kunjungi kantor Dukcapil/kecamatan untuk mendapatkan QR code, lalu scan kode tersebut melalui aplikasi IKD.&nbsp;</li><li><strong>Verifikasi email: </strong>Buka email yang Anda daftarkan untuk mendapatkan kode aktivasi.&nbsp;</li><li><strong>Aktivasi IKD: </strong>Masukkan kode aktivasi dan captcha pada aplikasi untuk menyelesaikan proses aktivasi.&nbsp;</li><li><strong>Selesai: </strong>KTP digital Anda telah selesai diaktivasi dan dapat diakses melalui aplikasi dengan PIN yang Anda buat.&nbsp;</li></ol>', 1, '2025-02-11 06:24:18', '2025-10-21 13:15:28'),
(3, 'Pendaftaran Kartu Keluarga (KK)', '<p><strong>Cara daftar KK secara daring</strong></p><ol><li><strong>Akses layanan daring</strong>: Buka situs resmi Disdukcapil di daerah Anda, atau unduh dan buka aplikasi AKU Online atau IKD.&nbsp;</li><li><strong>Daftar atau masuk</strong>: Buat akun baru jika diperlukan, atau masuk menggunakan NIK dan PIN.&nbsp;</li><li><strong>Pilih layanan</strong>: Pilih layanan pembuatan KK baru atau perubahan KK.&nbsp;</li><li><strong>si formulir</strong>: Isi formulir pendaftaran secara daring dengan data yang diperlukan.&nbsp;</li><li><strong>Unggah dokumen</strong>: Unggah dokumen persyaratan yang diminta, seperti surat pengantar RT/RW dan KTP, dengan format dan ukuran tertentu (misalnya, JPG, JPEG, atau PNG dengan ukuran maksimal 1 MB).&nbsp;</li><li><strong>Tunggu verifikasi</strong>: Tunggu proses verifikasi dari petugas Disdukcapil. Status bisa dipantau melalui aplikasi.&nbsp;</li><li><strong>Unduh atau cetak</strong>: Setelah disetujui, Anda bisa mengunduh KK dalam bentuk digital atau mencetaknya langsung di kantor Disdukcapil.&nbsp;</li></ol><p>&nbsp;</p><p><strong>Cara daftar KK secara langsung</strong></p><ol><li><strong>Urus surat pengantar</strong>: Minta surat pengantar dari RT, lalu bawa ke RW untuk mendapatkan stempel.&nbsp;</li><li><strong>Datangi kantor kelurahan/Disdukcapil</strong>: Kunjungi kantor kelurahan atau Disdukcapil setempat untuk mengisi formulir permohonan.&nbsp;</li><li><strong>Lengkapi persyaratan</strong>: Bawa dokumen yang diperlukan, seperti fotokopi KTP dan KK lama, surat keterangan kelahiran (jika ada anggota keluarga baru), fotokopi akta nikah, dan surat pengantar dari RT/RW.&nbsp;</li><li><strong>Tunggu proses</strong>: Petugas akan memproses permohonan Anda. Proses penerbitan KK bisa memakan waktu sekitar tiga hari kerja.&nbsp;</li></ol>', 1, '2025-10-21 13:18:51', '2025-10-21 13:18:51');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2014_10_12_100000_create_password_resets_table', 1),
(4, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2023_09_13_022605_create_sliders_table', 1),
(7, '2023_09_14_134427_create_beritas_table', 1),
(8, '2023_09_14_142413_create_post_statuses_table', 1),
(9, '2023_09_14_223318_create_kategoris_table', 1),
(10, '2023_09_17_091224_create_comments_table', 1),
(11, '2023_09_18_054320_create_comment_replies_table', 1),
(12, '2023_09_18_173129_create_wilayahs_table', 1),
(13, '2023_09_18_203110_create_sejarahs_table', 1),
(14, '2023_09_18_210113_create_visi_misis_table', 1),
(15, '2023_09_19_061945_create_perangkat_desas_table', 1),
(16, '2023_09_21_054915_create_agamas_table', 1),
(17, '2023_09_21_073255_create_jenis_kelamins_table', 1),
(18, '2023_09_21_085821_create_pekerjaans_table', 1),
(19, '2023_09_23_063218_create_petas_table', 1),
(20, '2023_09_24_051908_create_umkms_table', 1),
(21, '2023_09_25_061424_create_kontaks_table', 1),
(22, '2023_09_25_075226_create_video_profils_table', 1),
(23, '2023_09_26_054211_create_situses_table', 1),
(24, '2023_11_29_060538_create_layanans_table', 1),
(25, '2023_11_29_073753_create_galleries_table', 1),
(26, '2023_11_29_164313_create_announcements_table', 1),
(27, '2023_11_29_201150_create_anggarans_table', 1),
(28, '2025_10_22_205406_create_kebudayaans_table', 2),
(29, '2025_10_22_205515_cretae_kebudayaan_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pekerjaans`
--

CREATE TABLE `pekerjaans` (
  `id` bigint UNSIGNED NOT NULL,
  `pekerjaan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah` int NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pekerjaans`
--

INSERT INTO `pekerjaans` (`id`, `pekerjaan`, `jumlah`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Petani', 132, 1, '2025-02-11 03:21:45', '2025-02-11 04:55:09'),
(2, 'Pegawai Negeri', 14, 1, '2025-02-11 03:21:45', '2025-02-11 03:21:45'),
(3, 'Belum/Tidak bekerja', 10, 1, '2025-02-11 03:21:45', '2025-02-11 03:21:45'),
(4, 'Pensiunan', 20, 1, '2025-02-11 03:21:45', '2025-02-11 03:21:45');

-- --------------------------------------------------------

--
-- Table structure for table `perangkat_desas`
--

CREATE TABLE `perangkat_desas` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `perangkat_desas`
--

INSERT INTO `perangkat_desas` (`id`, `nama`, `foto`, `jabatan`, `user_id`, `created_at`, `updated_at`) VALUES
(5, 'Ahmad Yani', 'img-perangkat//69ad860d8bb44.jpeg', 'Kepala Desa', 1, '2026-03-08 14:07:28', '2026-03-08 14:22:05'),
(8, 'Noriki', 'img-perangkat//69ad866cd686a.jpeg', 'Sekretaris Desa', 1, '2026-03-08 14:23:21', '2026-03-08 14:23:40'),
(9, 'Sopuan', 'img-perangkat/69ad86865139a.jpeg', 'Kasi Pemerintah', 1, '2026-03-08 14:24:06', '2026-03-08 14:24:06'),
(10, 'Wahyu Sahboni', 'img-perangkat/69ad86bbb3c7f.jpeg', 'Kasi  Kesejahteraan', 1, '2026-03-08 14:24:59', '2026-03-08 14:24:59'),
(11, 'Dedi Irawan', 'img-perangkat/69ad870324fc4.jpeg', 'Kaur keuangan', 1, '2026-03-08 14:26:11', '2026-03-08 14:26:11'),
(12, 'Ahmad Tohirin', 'img-perangkat/69ad8748004c9.jpeg', 'Kaur Umum  dan Perencanaan', 1, '2026-03-08 14:27:20', '2026-03-08 14:27:20'),
(13, 'Habibi', 'img-perangkat/69ad878f04a34.jpeg', 'Kadus 01', 1, '2026-03-08 14:28:31', '2026-03-08 14:28:31'),
(14, 'Samsuddin', 'img-perangkat/69ad87f69da5f.jpeg', 'Kadus 02', 1, '2026-03-08 14:30:14', '2026-03-08 14:30:14'),
(15, 'Sarbani', 'img-perangkat/69ad8822ced0f.jpeg', 'Kadus 03', 1, '2026-03-08 14:30:58', '2026-03-08 14:30:58'),
(16, 'Herman Bakri', 'img-perangkat/69ad885eb2f11.jpeg', 'Dusun 04', 1, '2026-03-08 14:31:58', '2026-03-08 14:31:58'),
(17, 'Ahmad Sopian', 'img-perangkat/69ad889bceb49.jpeg', 'Kadus 05', 1, '2026-03-08 14:32:59', '2026-03-08 14:32:59'),
(18, 'Muhammad Badri', 'img-perangkat/69ad88e01c4b9.jpeg', 'Kadus 06', 1, '2026-03-08 14:34:08', '2026-03-08 14:34:08'),
(19, 'Edi Kurniawan', 'img-perangkat/69ad8915eb3d8.jpeg', 'RT 01', 1, '2026-03-08 14:35:02', '2026-03-08 14:35:02'),
(20, 'Aminnurrohman', 'img-perangkat/69ad89750e552.jpeg', 'RT 02', 1, '2026-03-08 14:36:37', '2026-03-08 14:36:37'),
(21, 'Anto Dianto', 'img-perangkat/69ad89a4353ba.jpeg', 'RT 03', 1, '2026-03-08 14:37:24', '2026-03-08 14:37:24'),
(22, 'Rahmat Tambatan', 'img-perangkat/69ad89dcabe0c.jpeg', 'RT 04', 1, '2026-03-08 14:38:20', '2026-03-08 14:38:20'),
(23, 'Munawir', 'img-perangkat/69ad8a1d202ce.jpeg', 'RT 05', 1, '2026-03-08 14:39:25', '2026-03-08 14:39:25'),
(24, 'M. Yasin', 'img-perangkat/69ad8a9b847c9.jpeg', 'RT 06', 1, '2026-03-08 14:41:31', '2026-03-08 14:41:31'),
(25, 'Legiman', 'img-perangkat/69ad8ac8816b9.jpeg', 'RT 07', 1, '2026-03-08 14:42:16', '2026-03-08 14:42:16');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `petas`
--

CREATE TABLE `petas` (
  `id` bigint UNSIGNED NOT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `petas`
--

INSERT INTO `petas` (`id`, `judul`, `alamat`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Peta Desa', 'Desa  Riang Bandung', 1, '2025-02-11 03:21:45', '2025-10-21 12:48:16');

-- --------------------------------------------------------

--
-- Table structure for table `post_statuses`
--

CREATE TABLE `post_statuses` (
  `id` bigint UNSIGNED NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `post_statuses`
--

INSERT INTO `post_statuses` (`id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'draft', '2025-02-11 03:21:45', '2025-02-11 03:21:45'),
(2, 'publish', '2025-02-11 03:21:45', '2025-02-11 03:21:45');

-- --------------------------------------------------------

--
-- Table structure for table `sejarahs`
--

CREATE TABLE `sejarahs` (
  `id` bigint UNSIGNED NOT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sejarahs`
--

INSERT INTO `sejarahs` (`id`, `judul`, `body`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Sejarah Desa Riang Bandung', '<p>Desa Riang Bandung memiliki sejarah yang terkait dengan pembentukannya di Kecamatan Madang Suku II, Kabupaten Ogan Komering Ulu Timur, Sumatera Selatan. Pada tahun 2007, Desa Riang Bandung dimekarkan dan salah satu bagiannya menjadi desa baru bernama Riang Bandung Ilir.&nbsp;</p><p>&nbsp;</p><ul><li><strong>Asal Mula</strong>: Desa Riang Bandung adalah desa induk sebelum pemekaran.</li><li><strong>Pembentukan Desa Baru</strong>: Pada tahun 2007, desa ini resmi dipecah untuk membentuk desa baru, yaitu Riang Bandung Ilir.</li><li><strong>Lokasi</strong>: Riang Bandung Ilir kini menjadi bagian dari Kecamatan Madang Suku II di Kabupaten Ogan Komering Ulu Timur, Sumatera Selatan.</li></ul>', 1, '2025-02-11 03:21:45', '2025-10-21 12:45:44');

-- --------------------------------------------------------

--
-- Table structure for table `situses`
--

CREATE TABLE `situses` (
  `id` bigint UNSIGNED NOT NULL,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nm_desa` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kecamatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kabupaten` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provinsi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_pos` int NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `situses`
--

INSERT INTO `situses` (`id`, `logo`, `nm_desa`, `kecamatan`, `kabupaten`, `provinsi`, `kode_pos`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'img-logo//69b2e8bf850a8.png', 'Desa Riang Bandung', 'Madang Suku II', 'Ogan Komering Ulu Timur', 'Sumatera Selatan', 32366, 1, '2025-02-11 03:21:45', '2026-03-12 16:24:31');

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint UNSIGNED NOT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `img_slider` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_btn` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `judul`, `deskripsi`, `img_slider`, `link_btn`, `created_at`, `updated_at`) VALUES
(1, 'Desa Riang Bandung', 'Desa adalah Desa yang terletak di  Kecamatan  Madang Suku II, Kabupaten  Ogan Komering Ulu Timur,  Provinsi  Sumatera Selatan, Kode Pos 32366', 'img-slider//69ad8c8a20c4a.jpeg', '#', '2025-02-11 03:21:45', '2026-03-08 14:49:46'),
(2, 'Sejarah Desa', 'Desa Riang Bandung memiliki sejarah yang terkait dengan pembentukannya di Kecamatan Madang Suku II, Kabupaten Ogan Komering Ulu Timur, Sumatera Selatan. Pada tahun 2007, Desa Riang Bandung dimekarkan dan salah satu bagiannya menjadi desa baru bernama Riang Bandung Ilir.', 'img-slider//69ad8d5f3a63b.jpeg', 'http://portal-desa.test/sejarah', '2025-02-11 03:21:45', '2026-03-08 14:53:19'),
(3, 'Sirekap', 'Pelaksanaan sirekap', 'img-slider//69ad8dbbd8e3d.jpeg', '#', '2025-02-11 03:21:45', '2026-03-08 14:54:51');

-- --------------------------------------------------------

--
-- Table structure for table `umkms`
--

CREATE TABLE `umkms` (
  `id` bigint UNSIGNED NOT NULL,
  `foto` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `produk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga` double NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_hp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `umkms`
--

INSERT INTO `umkms` (`id`, `foto`, `produk`, `slug`, `harga`, `deskripsi`, `no_hp`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'img-produk/67aae72a74e39.jpeg', 'Kerajinan Rajut Eceng Gondok', 'kerajinan-rajut-eceng-gondok', 150000, '<p>KERANJANG MINI ENCENG GONDOK DIMENSI 30X28X10 CM ( UKURAN PAKET )<br>DETAIL SIZE PRODUK : 30X18X10 CM<br>dikarenakan produk merupakan handmade wajar bila ada selisih dengan size yg tertera dideskripsi.<br><br>LANGSUNG PENGRAJIN , BELI DI MALL PASTI 100 LEBIH<br><br>LANGUNS AJA SIS.<br><br>NOTE : SUPAYA TIDAK RUSAK KAMI MENYEDIAKAN KARDUS BERBAYAR HANYA 500 RUPIAH , SILAHKAN CHECK OUT DI ETALASE<br><br>#ENCENGGONDOK #STORAGE #KERANJANGANYAMAN #SEAGRASS</p>', '81212121212', 1, '2025-02-11 05:59:06', '2025-02-11 05:59:06'),
(2, 'img-produk/67aae9ee8b60f.png', 'Pisang Bolen', 'pisang-bolen', 30000, '<p>Perpaduan pisang yang dibalut dengan kulit pastry yang renyah ini jadi camilan khas Bandung. Saat dimakan, kombinasi lembutnya pisang, manis gurihnya cokelat dan keju yang jadi isian rasa dan renyahnya pastry menjadikan camilan ini oleh-oleh khas yang wajib untuk dibeli.</p><p>Kamu bisa mendapatkan pisang bolen ini di Kartika Sari yang sudah memiliki 8 cabang. Gerai pertamanya berada di Jl. Haji Akbar, No. 4 Kebon Kawung yang lokasinya tidak jauh dari Stasiun Bandung. Di sini, pisang bolen disajikan dalam berbagai pilihan rasa, mulai dari Cokelat Keju, Durian Keju, Kacang Hijau, Peuyeum Keju, dan Keju Spesial.</p>', '823343434343', 1, '2025-02-11 06:10:54', '2025-02-11 06:10:54'),
(3, 'img-produk/QaNg89aIsMpmrK5RAmIfbvXknlOshkuPD9l896BN.jpg', 'Kambing', 'Kambing', 15000000, '<p>Dorokdok Pedas Jeruk Brand: Dorokdokcu Rasa: Pedas daun jeruk Netto: 50gr Harga: Rp 10.000 Terbuat dari 100% kulit sapi . Ini enak banget rasanya pedes asin gurih plus ada sedikit rasa khas daun jeruknya, sobi micin dijamin nagih!!</p>', '83434342323', 1, '2025-02-11 06:15:18', '2026-03-09 15:54:34');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `foto` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `video_profils`
--

CREATE TABLE `video_profils` (
  `id` bigint UNSIGNED NOT NULL,
  `url_video` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `video_profils`
--

INSERT INTO `video_profils` (`id`, `url_video`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'https://www.youtube.com/embed/oXYbLXjLyY8', 1, '2025-02-11 03:21:45', '2026-03-07 18:33:43');

-- --------------------------------------------------------

--
-- Table structure for table `visi_misis`
--

CREATE TABLE `visi_misis` (
  `id` bigint UNSIGNED NOT NULL,
  `visi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `misi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `visi_misis`
--

INSERT INTO `visi_misis` (`id`, `visi`, `misi`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Terwujudnya Desa Riang Bandung yang sejahtera, mandiri, dan berbudaya', '- Meningkatkan perekonomian masyarakat melalui pengembangan potensi pertanian, perkebunan, dan pariwisata\r\n                            - Meningkatkan kualitas sumber daya manusia melalui pendidikan dan kesehatan\r\n                            - Meningkatkan kesadaran masyarakat akan pentingnya kelestarian lingkungan', 1, '2025-02-11 03:21:45', '2025-10-21 13:56:34');

-- --------------------------------------------------------

--
-- Table structure for table `wilayahs`
--

CREATE TABLE `wilayahs` (
  `id` bigint UNSIGNED NOT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wilayahs`
--

INSERT INTO `wilayahs` (`id`, `judul`, `body`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Wilayah Desa Riang Bandung', '<ul><li>Desa riang Bandung Berada lanngsung dengan perbatasan kecamatan buay pemuka bangsa raja tepatnya di desa sribunga, kemudia diapit oleh bebarapa desa yaitu desa pandan jaya, desa riang bandung ilir dan desa karang negara.</li></ul>', 1, '2025-02-11 03:21:45', '2026-03-09 15:31:53');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `agamas`
--
ALTER TABLE `agamas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `anggarans`
--
ALTER TABLE `anggarans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `announcements_slug_unique` (`slug`);

--
-- Indexes for table `beritas`
--
ALTER TABLE `beritas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `beritas_slug_unique` (`slug`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comment_replies`
--
ALTER TABLE `comment_replies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `galleries`
--
ALTER TABLE `galleries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jenis_kelamins`
--
ALTER TABLE `jenis_kelamins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kategoris`
--
ALTER TABLE `kategoris`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kontaks`
--
ALTER TABLE `kontaks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `layanans`
--
ALTER TABLE `layanans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `pekerjaans`
--
ALTER TABLE `pekerjaans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `perangkat_desas`
--
ALTER TABLE `perangkat_desas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `petas`
--
ALTER TABLE `petas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `post_statuses`
--
ALTER TABLE `post_statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sejarahs`
--
ALTER TABLE `sejarahs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `situses`
--
ALTER TABLE `situses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `umkms`
--
ALTER TABLE `umkms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `video_profils`
--
ALTER TABLE `video_profils`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `visi_misis`
--
ALTER TABLE `visi_misis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wilayahs`
--
ALTER TABLE `wilayahs`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `agamas`
--
ALTER TABLE `agamas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `anggarans`
--
ALTER TABLE `anggarans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `beritas`
--
ALTER TABLE `beritas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `comment_replies`
--
ALTER TABLE `comment_replies`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `galleries`
--
ALTER TABLE `galleries`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `jenis_kelamins`
--
ALTER TABLE `jenis_kelamins`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `kategoris`
--
ALTER TABLE `kategoris`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `kontaks`
--
ALTER TABLE `kontaks`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `layanans`
--
ALTER TABLE `layanans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `pekerjaans`
--
ALTER TABLE `pekerjaans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `perangkat_desas`
--
ALTER TABLE `perangkat_desas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `petas`
--
ALTER TABLE `petas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `post_statuses`
--
ALTER TABLE `post_statuses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sejarahs`
--
ALTER TABLE `sejarahs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `situses`
--
ALTER TABLE `situses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `umkms`
--
ALTER TABLE `umkms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `video_profils`
--
ALTER TABLE `video_profils`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `visi_misis`
--
ALTER TABLE `visi_misis`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `wilayahs`
--
ALTER TABLE `wilayahs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
