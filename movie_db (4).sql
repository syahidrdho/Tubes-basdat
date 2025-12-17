-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 17 Des 2025 pada 07.39
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `movie_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `aktor`
--

CREATE TABLE `aktor` (
  `id_aktor` int(11) NOT NULL,
  `nama_aktor` varchar(255) NOT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `aktor`
--

INSERT INTO `aktor` (`id_aktor`, `nama_aktor`, `jenis_kelamin`, `tanggal_lahir`, `email`) VALUES
(1, 'Adipati Dolken', 'L', '1991-08-19', 'adipati@contoh.com'),
(2, 'Mawar Eva de Jongh', 'P', '2001-09-26', 'mawar@contoh.com'),
(3, 'Vonny Cornellya', 'P', '1979-08-14', 'vonny@contoh.com'),
(4, 'Sari Nila', 'P', '1973-12-16', 'sari@contoh.com'),
(5, 'Ivan Leonardy', 'L', '1990-01-01', 'ivan@contoh.com'),
(6, 'Clay Gribble', 'L', '2004-11-02', 'clay@contoh.com'),
(7, 'Sarah Sechan', 'P', '1974-05-09', 'sarah@contoh.com'),
(8, 'Jourdy Pranata', 'L', '1994-01-02', 'jourdy@contoh.com'),
(9, 'Tubagus Ali', 'L', '1999-01-01', 'tubagus@contoh.com'),
(10, 'Ravil Prasetya', 'L', '1990-01-01', 'ravil@contoh.com'),
(11, 'Nagra Kautsar Pakusadewo', 'L', '1990-01-01', 'nagra@contoh.com'),
(12, 'Canti Tachril', 'P', '1994-01-01', 'canti@contoh.com'),
(13, 'Thalia Basir', 'P', '1990-01-01', 'thalia@contoh.com'),
(14, 'Ranty Maria', 'P', '1999-04-26', 'ranty@contoh.com'),
(15, 'Jeff Smith', 'L', '1998-01-04', 'jeff@contoh.com'),
(16, 'Melanie Berentz', 'P', '1999-09-07', 'melanie@contoh.com'),
(17, 'Denira Wiraguna', 'P', '1999-09-09', 'denira@contoh.com'),
(18, 'Melayu Nicole', 'P', '1996-11-14', 'melayu@contoh.com'),
(19, 'Cinta Brian', 'L', '1998-07-27', 'cinta@contoh.com'),
(20, 'Delano Daniel', 'L', '1989-04-24', 'delano@contoh.com'),
(21, 'Denny Weller', 'L', '1989-10-24', 'denny@contoh.com'),
(22, 'Mario Wiericx', 'L', '1999-01-01', 'mario@contoh.com'),
(23, 'Wani Siregar', 'P', '1990-01-01', 'wani@contoh.com'),
(24, 'Gary M. Iskak', 'L', '1973-07-10', 'gary@contoh.com'),
(25, 'Akja Dethan', 'L', '2000-01-01', 'akja@contoh.com'),
(26, 'Ayu Dyah Pasha', 'P', '1964-02-04', 'ayu@contoh.com'),
(27, 'Natasha Wilona', 'P', '1998-12-15', 'natasha@contoh.com'),
(28, 'Ria Ricis', 'P', '1995-07-01', 'ricis@contoh.com'),
(29, 'Al Ghazali', 'L', '1997-09-01', 'alghazali@contoh.com'),
(30, 'Fitria Rasyidi', 'P', '1994-01-01', 'fitria@contoh.com'),
(31, 'Ryma Karimah', 'P', '1995-01-01', 'ryma@contoh.com'),
(32, 'Sonia Alexa', 'P', '1990-01-01', 'sonia@contoh.com'),
(33, 'Asri Welas', 'P', '1979-03-07', 'asri@contoh.com'),
(34, 'Cathrine Wilson', 'P', '1981-02-25', 'cathrine@contoh.com'),
(35, 'Opie Kumis', 'L', '1960-03-17', 'opie@contoh.com'),
(36, 'Adinda Halona', 'P', '1990-01-01', 'adinda@contoh.com'),
(37, 'Elizabeth Christine', 'P', '1990-01-01', 'elizabeth@contoh.com'),
(38, 'Daus Separo', 'L', '1972-02-11', 'daus@contoh.com'),
(39, 'Rita Nurmaliza', 'P', '1995-01-01', 'rita@contoh.com'),
(40, 'Anastasia Adamova', 'P', '1990-01-01', 'anastasia@contoh.com'),
(41, 'Jessica Mila', 'P', '1992-08-03', 'jessica@contoh.com'),
(42, 'Reza Rahadian', 'L', '1987-03-05', 'reza@contoh.com'),
(43, 'Yasmin Napper', 'P', '2003-11-22', 'yasmin@contoh.com'),
(44, 'Karina Suwandhi', 'P', '1973-12-26', 'karina_s@contoh.com'),
(45, 'Dion Wiyoko', 'L', '1984-05-03', 'dion@contoh.com'),
(46, 'Kiki Narendra', 'L', '1979-06-28', 'kiki@contoh.com'),
(47, 'Shareefa Daanish', 'P', '1982-06-21', 'shareefa@contoh.com'),
(48, 'Dewi Irawan', 'P', '1963-06-13', 'dewi@contoh.com'),
(49, 'Ernest Prakasa', 'L', '1982-01-29', 'ernest@contoh.com'),
(50, 'Clara Bernadeth', 'P', '1994-08-30', 'clara@contoh.com'),
(51, 'Karina Nadila', 'P', '1992-08-21', 'karina_n@contoh.com'),
(52, 'Devina Aureel', 'P', '1996-08-25', 'devina@contoh.com'),
(53, 'Kiky Saputri', 'P', '1993-10-22', 'kiky@contoh.com'),
(54, 'Zsazsa Utari', 'P', '2003-04-01', 'zsazsa@contoh.com'),
(55, 'Aci Resti', 'P', '1997-08-12', 'aci@contoh.com'),
(56, 'Tara Basro', 'P', '1990-06-11', 'tara@contoh.com'),
(57, 'Ario Bayu', 'L', '1985-02-06', 'ario@contoh.com'),
(58, 'Marissa Anita', 'P', '1983-03-29', 'marissa@contoh.com'),
(59, 'Christine Hakim', 'P', '1956-12-25', 'christine@contoh.com'),
(60, 'Asmara Abigail', 'P', '1992-04-03', 'asmara@contoh.com'),
(61, 'Zidni Hakim', 'L', '1990-03-30', 'zidni@contoh.com'),
(62, 'Faradina Mufti', 'P', '1989-12-01', 'faradina@contoh.com'),
(63, 'Abdurrahman Arif', 'L', '1987-05-24', 'abdurrahman@contoh.com'),
(64, 'Muhammad Abe Baasyin', 'L', '1990-01-01', 'abe@contoh.com'),
(65, 'Mursiyanto', 'L', '1980-01-01', 'mursiyanto@contoh.com'),
(66, 'Ahmad Ramadhan', 'L', '1990-01-01', 'ahmad@contoh.com'),
(67, 'Aura Agna', 'P', '2010-01-01', 'aura@contoh.com'),
(68, 'Sindris Ogiska G.', 'L', '1990-01-01', 'sindris@contoh.com'),
(69, 'Devona Queeny', 'P', '1990-01-01', 'devona@contoh.com'),
(70, 'Aisha Nurra Datau', 'P', '2004-07-31', 'nurra@contoh.com'),
(71, 'Cok Simbara', 'L', '1953-11-12', 'cok@contoh.com'),
(72, 'Raihan Khan', 'L', '2002-04-26', 'raihan@contoh.com'),
(73, 'Maudy Koesnaedi', 'P', '1975-04-08', 'maudy@contoh.com'),
(74, 'Mike Lucock', 'L', '1986-10-19', 'mike@contoh.com'),
(75, 'Adhitya Putri', 'P', '1989-01-25', 'adhitya@contoh.com'),
(76, 'Elliz Christine', 'P', '1990-01-01', 'elliz@contoh.com'),
(77, 'Ben Kasyafani', 'L', '1983-07-04', 'ben@contoh.com'),
(78, 'Mario Irwinsyah', 'L', '1982-10-30', 'mario_i@contoh.com'),
(79, 'Adityawarman', 'L', '1990-01-01', 'adityawarman@contoh.com'),
(80, 'Azra Mayraina', 'P', '1990-01-01', 'azra@contoh.com'),
(81, 'Aprilya Azzahra', 'P', '1990-01-01', 'aprilya@contoh.com'),
(82, 'Astri Ivo', 'P', '1964-09-21', 'astri@contoh.com'),
(83, 'Meriam Bellina', 'P', '1965-04-10', 'meriam@contoh.com'),
(84, 'Pratiwi Sudarmono', 'P', '1952-07-31', 'pratiwi@contoh.com'),
(85, 'Herjunot Ali', 'L', '1985-10-08', 'junot@contoh.com'),
(86, 'Cinta Laura Kiehl', 'P', '1993-08-17', 'cinta@contoh.com'),
(87, 'Winky Wiryawan', 'L', '1978-12-09', 'winky@contoh.com'),
(88, 'Indra Brasco', 'L', '1974-10-26', 'indra@contoh.com'),
(89, 'Siva Aprilia', 'P', '1995-04-20', 'siva@contoh.com'),
(90, 'Fuad Idris', 'L', '1960-01-01', 'fuad@contoh.com'),
(91, 'Roy Marten', 'L', '1952-03-01', 'roy@contoh.com'),
(92, 'D\'Ratu', 'P', '1990-01-01', 'dratu@contoh.com'),
(93, 'Otig Pakis', 'L', '1960-01-01', 'otig@contoh.com'),
(94, 'Uno Eko', 'L', '1990-01-01', 'uno@contoh.com'),
(95, 'Abah Yongki', 'L', '1990-01-01', 'abah@contoh.com'),
(96, 'Lukman Syah', 'L', '1990-01-01', 'lukman@contoh.com'),
(97, 'Ali Mario', 'L', '1990-01-01', 'alimario@contoh.com'),
(98, 'Goetheng Iku Ahkin', 'L', '1990-01-01', 'goetheng@contoh.com'),
(99, 'Iwan Gardiawan', 'L', '1990-01-01', 'iwan@contoh.com'),
(100, 'Michelle Ziudith', 'P', '1995-01-20', 'michelle@contoh.com'),
(101, 'Fero Walandouw', 'L', '1990-02-04', 'fero@contoh.com'),
(102, 'Nino Ferdez', 'L', '1990-01-01', 'nino@contoh.com'),
(103, 'Jihane Almira', 'P', '2000-02-04', 'jihane@contoh.com'),
(104, 'Roy Sungkono', 'L', '1990-02-16', 'roy_s@contoh.com'),
(105, 'Anjasmara', 'L', '1975-11-13', 'anjasmara@contoh.com'),
(106, 'Nova Eliza', 'P', '1980-06-04', 'nova@contoh.com'),
(107, 'Astrid Tiar', 'P', '1986-07-12', 'astrid@contoh.com'),
(108, 'Josephine Firmstone', 'P', '1998-06-20', 'josephine@contoh.com'),
(109, 'Aura Kasih', 'P', '1987-02-26', 'aura_k@contoh.com'),
(110, 'Morgan Oey', 'L', '1990-05-25', 'morgan@contoh.com'),
(111, 'Olga Lydia', 'P', '1976-12-04', 'olga@contoh.com'),
(112, 'Haydar Salishz', 'L', '1990-01-01', 'haydar@contoh.com'),
(113, 'Tri Sudarsono', 'L', '1990-01-01', 'tri@contoh.com'),
(114, 'Multiyanti', 'P', '1990-01-01', 'multiyanti@contoh.com'),
(115, 'Noel Kevas', 'L', '1990-01-01', 'noel@contoh.com'),
(116, 'Karl D. Guilbert', 'L', '1990-01-01', 'karl@contoh.com'),
(117, 'Siti Fauziah', 'P', '1988-12-19', 'siti@contoh.com'),
(118, 'Acintyaswati Widianing', 'P', '1990-01-01', 'acintyaswati@contoh.com'),
(119, 'Haru Sandra', 'L', '1990-01-01', 'haru@contoh.com'),
(120, 'Briliana Dewi', 'P', '1990-01-01', 'briliana@contoh.com'),
(121, 'Ika Barata', 'P', '1990-01-01', 'ika@contoh.com'),
(122, 'Rukman Rosadi', 'L', '1972-03-15', 'rukman@contoh.com'),
(123, 'Dian Sastrowardoyo', 'P', '1982-03-16', 'dian@contoh.com'),
(124, 'Nicholas Saputra', 'L', '1984-02-24', 'nicholas@contoh.com'),
(125, 'Hannah Al Rashid', 'P', '1986-01-25', 'hannah@contoh.com'),
(126, 'Oka Antara', 'L', '1981-07-08', 'oka@contoh.com'),
(127, 'Muhammad Yusuf H. Abubakar', 'L', '1990-01-01', 'yusuf@contoh.com'),
(128, 'Ayu Azhari', 'P', '1969-11-19', 'ayu_a@contoh.com'),
(129, 'Hamzah Hoesin Baha', 'L', '1990-01-01', 'hamzah@contoh.com'),
(130, 'Dasijem', 'P', '1990-01-01', 'dasijem@contoh.com'),
(131, 'Deddy Mahendra Desta', 'L', '1977-03-15', 'desta@contoh.com'),
(132, 'Yon Gondrong', 'L', '1990-01-01', 'yon@contoh.com'),
(133, 'Irna Jufe', 'P', '1990-01-01', 'irna@contoh.com'),
(134, 'Bu Lis', 'P', '1990-01-01', 'bulis@contoh.com'),
(135, 'Anggun Priambodo', 'L', '1977-01-01', 'anggun@contoh.com'),
(136, 'Adhy Suhindra Rachman', 'L', '1990-01-01', 'adhy@contoh.com'),
(137, 'Bee Maura Roki', 'P', '1990-01-01', 'bee@contoh.com'),
(140, 'Bront Palarae', 'L', '1978-09-27', 'bront@contoh.com'),
(141, 'Endy Arfian', 'L', '2001-05-22', 'endy@contoh.com'),
(142, 'Denny Sumargo', 'L', '1981-10-11', 'densu@contoh.com'),
(143, 'Darius Sinathrya', 'L', '1985-05-21', 'darius@contoh.com'),
(144, 'Sheila Dara Aisha', 'P', '1992-09-24', 'sheila@contoh.com'),
(145, 'Eriska Rein', 'P', '1994-06-03', 'eriska@contoh.com'),
(146, 'Adinia Wirasti', 'P', '1987-01-19', 'adinia@contoh.com'),
(147, 'Laura Basuki', 'P', '1988-01-09', 'laura@contoh.com'),
(148, 'Marthino Lio', 'L', '1989-01-26', 'lio@contoh.com'),
(149, 'Ladya Cheryl', 'P', '1981-04-11', 'ladya@contoh.com'),
(150, 'Pevita Pearce', 'P', '1992-10-06', 'pevita@contoh.com'),
(151, 'Jefri Nichol', 'L', '1999-01-15', 'jefri@contoh.com'),
(152, 'Putri Marino', 'P', '1993-08-04', 'putri@contoh.com'),
(153, 'Raihaanun', 'P', '1988-06-07', 'raihaanun@contoh.com'),
(154, 'Anya Geraldine', 'P', '1995-12-15', 'anya@contoh.com'),
(155, 'Deva Mahenra', 'L', '1990-04-19', 'deva@contoh.com'),
(156, 'Davina Karamoy', 'P', '2002-08-17', 'davina@contoh.com'),
(157, 'Bene Dion Rajagukguk', 'L', '1990-03-02', 'bene@contoh.com'),
(158, 'Oki Rengga', 'L', '1990-06-26', 'oki@contoh.com'),
(159, 'Indra Jegel', 'L', '1989-11-05', 'jegel@contoh.com'),
(160, 'Boris Bokir', 'L', '1988-05-25', 'boris@contoh.com'),
(161, 'Tissa Biani', 'P', '2002-07-24', 'tissa@contoh.com'),
(162, 'Indah Permatasari', 'P', '1997-05-16', 'indah@contoh.com'),
(163, 'Iqbaal Ramadhan', 'L', '1999-12-28', 'iqbaal@contoh.com'),
(164, 'Angga Yunanda', 'L', '2000-05-16', 'angga_y@contoh.com'),
(165, 'Abimana Aryasatya', 'L', '1982-10-24', 'abimana@contoh.com'),
(166, 'Vino G. Bastian', 'L', '1982-03-24', 'vino@contoh.com'),
(167, 'Ringgo Agus Rahman', 'L', '1982-08-12', 'ringgo@contoh.com'),
(168, 'Nirina Zubir', 'P', '1980-03-12', 'nirina@contoh.com'),
(169, 'Raline Shah', 'P', '1985-03-04', 'raline@contoh.com'),
(170, 'Rio Dewanto', 'L', '1987-08-28', 'rio@contoh.com'),
(171, 'Chicco Kurniawan', 'L', '1994-05-16', 'chicco_k@contoh.com'),
(172, 'Shenina Cinnamon', 'P', '1999-02-01', 'shenina@contoh.com'),
(173, 'Yunita Siregar', 'P', '1994-06-19', 'yunita@contoh.com'),
(174, 'Luna Maya', 'P', '1983-08-26', 'luna@contoh.com'),
(175, 'Gading Marten', 'L', '1982-05-08', 'gading@contoh.com'),
(176, 'Bayu Skak', 'L', '1993-11-13', 'bayu@contoh.com'),
(177, 'Ardhito Pramono', 'L', '1995-05-22', 'ardhito@contoh.com'),
(178, 'Sherina Munaf', 'P', '1990-06-11', 'sherina@contoh.com'),
(179, 'Derby Romero', 'L', '1990-06-08', 'derby@contoh.com'),
(180, 'Mikha Tambayong', 'P', '1994-09-15', 'mikha@contoh.com'),
(181, 'Refal Hady', 'L', '1993-10-24', 'refal@contoh.com'),
(182, 'Achmad Megantara', 'L', '1996-12-27', 'achmad.megantara@email.com'),
(183, 'Ari Irham', 'L', '2001-10-24', 'ari.irham@email.com'),
(184, 'Arie Kriting', 'L', '1985-04-13', 'arie.kriting@email.com'),
(185, 'Arswendy Bening Swara', 'L', '1957-11-22', 'arswendy.bening@email.com'),
(186, 'Dwi Sasono', 'L', '1980-03-30', 'dwi.sasono@email.com'),
(187, 'Indro Warkop', 'L', '1958-05-08', 'indro.warkop@email.com'),
(188, 'Slamet Rahardjo', 'L', '1949-01-21', 'slamet.rahardjo@email.com'),
(189, 'Tora Sudiro', 'L', '1973-05-10', 'tora.sudiro@email.com'),
(190, 'Umay Shahab', 'L', '2001-02-16', 'umay.shahab@email.com'),
(214, 'Adhisty Zara', 'P', '2003-06-21', 'adhisty.zara@email.com'),
(215, 'Adinda Thomas', 'P', '1993-08-08', 'adinda.thomas@email.com'),
(216, 'Aghniny Haque', 'P', '1997-03-08', 'aghniny.haque@email.com'),
(217, 'Ayu Laksmi', 'P', '1967-11-25', 'ayu.laksmi@email.com'),
(218, 'Cut Mini', 'P', '1973-12-30', 'cut.mini@email.com'),
(219, 'Gita Bhebhita', 'P', '1987-03-05', 'gita.bhebhita@email.com'),
(220, 'Graciella Abigail', 'P', '2012-12-14', 'graciella.abigail@email.com'),
(221, 'Karina Suwandi', 'P', '1973-10-22', 'karina.suwandi@email.com'),
(222, 'Lulu Tobing', 'P', '1977-11-21', 'lulu.tobing@email.com'),
(223, 'Lutesha', 'P', '1994-06-23', 'lutesha.sadhwa@email.com'),
(224, 'Marsha Timothy', 'P', '1979-01-08', 'marsha.timothy@email.com'),
(225, 'Prilly Latuconsina', 'P', '1996-10-15', 'prilly.latuconsina@email.com'),
(226, 'Rachel Amanda', 'P', '1995-01-01', 'rachel.amanda@email.com'),
(227, 'Sha Ine Febriyanti', 'P', '1976-02-18', 'sha.ine@email.com'),
(228, 'Tika Panggabean', 'P', '1970-10-03', 'tika.panggabean@email.com'),
(229, 'Widuri Puteri', 'P', '2010-06-14', 'widuri.puteri@email.com'),
(255, 'Chelsea Islan', 'P', '1995-06-02', 'chelsea.islan@email.com'),
(256, 'Maudy Ayunda', 'P', '1994-12-19', 'maudy.ayunda@email.com'),
(257, 'Jerome Kurnia', 'L', '1994-02-04', 'jerome.kurnia@email.com'),
(258, 'Della Dartyan', 'P', '1989-12-15', 'della.dartyan@email.com'),
(259, 'Bhisma Mulia', 'L', '1992-12-29', 'bhisma.mulia@email.com'),
(260, 'Ganindra Bimo', 'L', '1988-03-29', 'ganindra.bimo@email.com'),
(261, 'Aurelie Moeremans', 'P', '1993-08-08', 'aurelie.moeremans@email.com'),
(262, 'Mathias Muchus', 'L', '1957-02-15', 'mathias.muchus@email.com'),
(263, 'Lukman Sardi', 'L', '1971-07-14', 'lukman.sardi@email.com'),
(265, 'Isyana Sarasvati', 'P', '1993-05-02', 'isyana.sarasvati@email.com'),
(266, 'Cut Meyriska', 'P', '1993-05-26', 'cut.meyriska@email.com'),
(267, 'Randy Pangalila', 'L', '1990-10-19', 'randy.pangalila@email.com'),
(268, 'Maudy Effrosina', 'P', '1995-11-17', 'maudy.effrosina@email.com'),
(269, 'Ratu Felisha', 'P', '1982-10-16', 'ratu.felisha@email.com'),
(270, 'Sal Priadi', 'L', '1992-04-30', 'sal.priadi@email.com'),
(271, 'Gisellma Firmansyah', 'P', '2005-12-11', 'gisellma.firmansyah@email.com'),
(272, 'Teuku Rifnu Wikana', 'L', '1980-08-03', 'teuku.rifnu@email.com'),
(273, 'Cecep Arif Rahman', 'L', '1972-08-18', 'cecep.arif@email.com'),
(274, 'Joshua Suherman', 'L', '1992-11-03', 'joshua.suherman@email.com'),
(275, 'Brandon Salim', 'L', '1996-09-19', 'brandon.salim@email.com'),
(276, 'Tutus Thomson', 'L', '1992-08-11', 'tutus.thomson@email.com'),
(277, 'Nikita Willy', 'P', '1994-06-29', 'nikita.willy@email.com'),
(278, 'Calvin Jeremy', 'L', '1991-05-06', 'calvin.jeremy@email.com'),
(279, 'Erick Estrada', 'L', '1987-03-17', 'erick.estrada@email.com'),
(280, 'Arya Saloka', 'L', '1991-06-27', 'arya.saloka@email.com'),
(281, 'Tanta Ginting', 'L', '1981-10-16', 'tanta.ginting@email.com'),
(282, 'Ayushita', 'P', '1989-06-09', 'ayushita@email.com'),
(283, 'Fita Anggriani', 'P', '1995-05-11', 'fita.anggriani@email.com'),
(284, 'Verdi Solaiman', 'L', '1975-03-14', 'verdi.solaiman@email.com'),
(285, 'Adriano Qalbi', 'L', '1984-07-26', 'adriano.qalbi@email.com'),
(286, 'Ardit Erwandha', 'L', '1991-10-09', 'ardit.erwandha@email.com'),
(287, 'Randy Danistha', 'L', '1984-10-09', 'randy.danistha@email.com'),
(288, 'Omar Daniel', 'L', '1995-04-09', 'omar.daniel@email.com'),
(289, 'Ibrahim Risyad', 'L', '1993-07-20', 'ibrahim.risyad@email.com'),
(290, 'Zsa Zsa Utari', 'P', '2003-04-01', 'zsa.zsa@email.com'),
(295, 'Ray Sahetapy', 'L', '1957-01-01', 'ray.sahetapy@email.com'),
(296, 'Ariyo Wahab', 'L', '1974-07-01', 'ariyo.wahab@email.com'),
(297, 'Chandra Satria', 'L', '1978-01-01', 'chandra.satria@email.com'),
(298, 'Arifin Putra', 'L', '1987-05-01', 'arifin.putra@email.com');

-- --------------------------------------------------------

--
-- Struktur dari tabel `film`
--

CREATE TABLE `film` (
  `id_film` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `rating` decimal(3,1) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `user_rating` decimal(3,1) DEFAULT NULL,
  `durasi_film` int(11) DEFAULT NULL,
  `votes` int(11) DEFAULT NULL,
  `tahun` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `film`
--

INSERT INTO `film` (`id_film`, `judul`, `rating`, `deskripsi`, `user_rating`, `durasi_film`, `votes`, `tahun`) VALUES
(1, '#FriendButMarried 2', 13.0, 'Ayudia (Mawar De Jongh) is not satisfied enough in enjoying the moment as a wife, but she suddenly becomes pregnant. Her personality changes completely and becomes lazy and super sensitive.', 6.5, 100, 120, 2020),
(2, '4 Mantan', 17.0, 'Sara, Airin, Rachel, and Amara were accidentally brought together after the death of their ex, Alex. All four received a letter saying that there was one killer among them.', 6.4, 80, 8, 2020),
(3, 'Aku Tahu Kapan Kamu Mati', 13.0, 'After apparent death, Siena is able to see signs that people will die. However, her friends did not believe in her abilities. Then, the sign appeared on her and those closest to her.', 5.4, 92, 17, 2020),
(4, 'Imperfect', 13.0, 'Being born fat and has dark skins, it feels like a curse for Rara, especially when she worked at the office that has surrounded by pretty girls. Her boss wants her to lose her weight, but there is a man who loves the way she were.', 7.8, 113, 624, 2019),
(5, 'Impetigore', 17.0, 'Maya with her best friend, Dini, tries to survive in a city without a family. She realized that she might inherit a property from her rich family. Maya returns to the village with Dini and unaware of the danger was waiting for her.', 6.9, 106, 1877, 2019),
(6, 'Iqro: My Universe', 0.0, 'Aqilla has aspirations to become an astronaut, Her grandfather, an astronomer, is a place where Aqilla learned a lot and asked questions. Aqilla\'s hobbies in outer space make her compete ...', 6.6, 101, 8, 2019),
(7, 'Jeritan Malam', 17.0, 'Reza and his three friends tried to explore the history of the dorm they lived. But unfortunately, Reza does a ritual that should not have been done.', 6.5, 119, 35, 2019),
(8, 'Ananta', 13.0, 'Tania (Michelle Ziudith), is anti-social and filled with fantasies that she always pour into her canvas. She is also a type of rebel girl.', 8.0, 91, 52, 2018),
(9, 'Arini', 17.0, 'On the train in Germany, Arini (Aura Kasih), a 38 years old woman, meets a man named Nick (Morgan Oey) who is 15 years younger than her. Nick falls in love and tries to get into Arini\'s life, while Arini no longer believes in love.', 7.5, NULL, 84, 2018),
(10, 'Aruna & Lidahnya', 17.0, 'An epidemiologist tried to satisfy her obsession with food when she was assigned to investigate a bird flu case.', 7.3, 106, 539, 2018),
(11, 'Pengabdi Setan 2: Communion', 17.0, 'Teror ibu kembali menghantui di rumah susun yang menyimpan misteri kelam.', 8.5, 119, 4200, 2022),
(12, 'Perfect Strangers', 17.0, 'Tujuh sahabat yang makan malam terlibat permainan HP yang membongkar rahasia.', 8.9, 127, 3100, 2022),
(13, 'Teka-Teki Tika', 13.0, 'Keluarga bahagia terusik kehadiran wanita misterius bernama Tika.', 6.2, 83, 1100, 2021),
(14, 'Cek Toko Sebelah 2', 13.0, 'Erwin melamar Natalie namun terhalang restu, Koh Afuk mendesak Yohan punya anak.', 8.8, 114, 3800, 2022),
(15, 'Siksa Kubur', 17.0, 'Sita mencari orang paling berdosa untuk membuktikan bahwa siksa kubur tidak ada.', 7.5, 117, 2600, 2024),
(16, 'Seperti Dendam, Rindu Harus Dibayar Tuntas', 17.0, 'Ajo Kawir, jagoan impoten, jatuh cinta pada Iteung, petarung wanita tangguh.', 8.0, 114, 2100, 2021),
(17, 'Sri Asih', 13.0, 'Alana menyadari dirinya adalah titisan Dewi Asih yang harus melawan kejahatan.', 7.2, 135, 3500, 2022),
(18, 'The Architecture of Love', 13.0, 'Penulis yang mencari inspirasi di New York bertemu arsitek misterius.', 8.1, 110, 1400, 2024),
(19, 'Layangan Putus the Movie', 17.0, 'Kinan mencoba menata hidup baru setelah bercerai namun masa lalu kembali.', 6.8, 91, 1200, 2023),
(20, 'Ipar adalah Maut', 17.0, 'Rumah tangga Nisa hancur karena kehadiran adiknya sendiri.', 8.3, 113, 2900, 2024),
(21, 'Sore: Istri dari Masa Depan', 13.0, 'Jonathan kedatangan wanita misterius bernama Sore yang mengaku istrinya dari masa depan.', 8.8, 105, 1250, 2025),
(22, 'Agak Laen', 13.0, 'Empat penjaga rumah hantu berusaha menyembunyikan mayat pengunjung.', 9.1, 119, 3500, 2024),
(23, 'Mencuri Raden Saleh', 13.0, 'Sekelompok mahasiswa berencana mencuri lukisan bersejarah demi uang.', 9.0, 154, 5500, 2022),
(24, 'The Big 4', 17.0, 'Seorang detektif bekerja sama dengan empat mantan pembunuh bayaran.', 7.8, 141, 6200, 2022),
(25, 'Ngeri-Ngeri Sedap', 13.0, 'Pasangan orang tua pura-pura bertengkar hebat agar anak-anaknya pulang dari perantauan.', 8.9, 114, 4100, 2022),
(26, 'KKN di Desa Penari', 17.0, 'Sekelompok mahasiswa mengalami kejadian mistis saat KKN di desa terpencil.', 6.5, 121, 8000, 2022),
(27, 'Dua Garis Biru', 13.0, 'Sepasang kekasih remaja harus menghadapi konsekuensi kehamilan di luar nikah.', 8.5, 113, 5100, 2019),
(28, 'Gundala', 13.0, 'Sancaka mendapatkan kekuatan petir dan harus melawan ketidakadilan di kotanya.', 7.0, 123, 7500, 2019),
(29, 'Keluarga Cemara', 0.0, 'Sebuah keluarga kaya jatuh miskin dan harus beradaptasi dengan kehidupan di desa.', 8.2, 110, 3200, 2018),
(30, 'Miracle in Cell No. 7', 13.0, 'Seorang ayah dengan keterbelakangan mental dituduh melakukan kejahatan yang tidak ia lakukan.', 8.8, 145, 6600, 2022),
(31, 'Orang Kaya Baru', 13.0, 'Keluarga sederhana mendadak kaya raya setelah ayah mereka meninggal dan mewariskan harta.', 7.1, 102, 2100, 2019),
(32, 'Qodrat', 17.0, 'Seorang ustadz ahli ruqyah kembali ke pesantrennya dan menghadapi iblis yang merasuki anaknya.', 7.4, 102, 1900, 2022),
(33, '13 Bom di Jakarta', 17.0, 'Sekelompok teroris mengancam meledakkan 13 bom di Jakarta jika tebusan tidak dibayar.', 8.0, 144, 2300, 2023),
(34, 'Budi Pekerti', 13.0, 'Seorang guru BK viral karena video marah-marahnya dan mendapat kecaman netizen.', 8.6, 111, 1500, 2023),
(35, 'Penyalin Cahaya', 17.0, 'Seorang mahasiswi kehilangan beasiswanya setelah foto mabuknya beredar, ia mencoba mencari kebenaran.', 8.4, 130, 4800, 2021),
(36, 'Ali & Ratu Ratu Queens', 13.0, 'Ali pergi ke New York mencari ibunya dan bertemu dengan empat wanita imigran Indonesia.', 7.6, 100, 3100, 2021),
(37, 'Jalan yang Jauh Jangan Lupa Pulang', 13.0, 'Aurora menjalani kehidupan sulit di London dan menjauh dari keluarganya.', 7.9, 106, 2000, 2023),
(38, 'Home Sweet Loan', 13.0, 'Seorang pekerja kelas menengah berjuang menabung demi membeli rumah impiannya di tengah beban keluarga.', 8.1, 112, 1200, 2024),
(39, 'Jatuh Cinta Seperti di Film-Film', 13.0, 'Seorang penulis skenario diam-diam menulis kisah cintanya sendiri dengan teman masa lalunya.', 9.2, 118, 2500, 2023),
(40, 'Wedding Agreement', 13.0, 'Tari menikah dengan Bian yang ternyata sudah memiliki kekasih dan mengajukan perjanjian pernikahan.', 7.5, 100, 2800, 2019),
(41, 'Suzzanna: Bernapas dalam Kubur', 17.0, 'Suzzanna bangkit dari kubur untuk membalas dendam pada orang yang membunuhnya.', 7.0, 125, 3000, 2018),
(42, 'Sebelum Iblis Menjemput', 17.0, 'Seorang wanita muda mengunjungi vila ayahnya dan membuka rahasia kelam masa lalu.', 6.6, 110, 2500, 2018),
(43, 'Love for Sale', 17.0, 'Richard, pria paruh baya yang kesepian, menyewa pacar kontrak dari aplikasi kencan.', 8.0, 104, 2700, 2018),
(44, 'Yowis Ben', 13.0, 'Bayu membentuk band sekolah demi menarik perhatian gadis yang disukainya.', 7.2, 99, 1800, 2018),
(45, 'Sobat Ambyar', 13.0, 'Kisah cinta pahit manis seorang pemilik kedai kopi yang diiringi lagu-lagu Didi Kempot.', 7.5, 101, 1400, 2021),
(46, 'Terlalu Tampan', 13.0, 'Witing Tresno Jalaran Soko Kulino, seorang remaja yang terlalu tampan hingga hidupnya sulit.', 6.8, 106, 1600, 2019),
(47, 'Losmen Bu Broto', 13.0, 'Drama keluarga yang mengelola losmen tradisional di Yogyakarta dengan segala konfliknya.', 8.2, 109, 1300, 2021),
(48, 'Story of Kale: When Someone\'s in Love', 13.0, 'Kale berusaha menyelamatkan kekasihnya dari hubungan yang toxic, namun ia sendiri menjadi posesif.', 7.8, 77, 2200, 2020),
(49, 'Petualangan Sherina 2', 0.0, 'Sherina dan Sadam bertemu kembali saat dewasa dalam sebuah misi penyelamatan orangutan.', 7.9, 126, 3500, 2023),
(50, 'Sewu Dino', 17.0, 'Sri ditugaskan melakukan ritual pembersihan santet pada seorang gadis yang dikurung di keranda.', 6.8, 121, 4100, 2023);

-- --------------------------------------------------------

--
-- Struktur dari tabel `genre`
--

CREATE TABLE `genre` (
  `id_genre` int(11) NOT NULL,
  `nama_genre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `genre`
--

INSERT INTO `genre` (`id_genre`, `nama_genre`) VALUES
(1, 'Biography'),
(2, 'Thriller'),
(3, 'Horror'),
(4, 'Comedy'),
(5, 'Drama'),
(6, 'Action'),
(7, 'Romance'),
(8, 'Sci-Fi'),
(9, 'Family'),
(10, 'Fantasy'),
(11, 'Mystery');

-- --------------------------------------------------------

--
-- Struktur dari tabel `genre_film`
--

CREATE TABLE `genre_film` (
  `id_film` int(11) NOT NULL,
  `id_genre` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `genre_film`
--

INSERT INTO `genre_film` (`id_film`, `id_genre`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(7, 3),
(8, 4),
(9, 5),
(10, 5),
(11, 3),
(11, 11),
(12, 4),
(12, 5),
(13, 2),
(13, 5),
(13, 11),
(14, 4),
(14, 5),
(14, 9),
(15, 2),
(15, 3),
(16, 5),
(16, 6),
(16, 7),
(17, 6),
(17, 8),
(17, 10),
(18, 5),
(18, 7),
(19, 5),
(19, 7),
(20, 5),
(21, 5),
(21, 7),
(21, 10),
(22, 3),
(22, 4),
(23, 5),
(23, 6),
(24, 4),
(24, 6),
(25, 4),
(25, 5),
(26, 3),
(26, 11),
(27, 5),
(27, 9),
(28, 6),
(28, 10),
(29, 5),
(29, 9),
(30, 4),
(30, 5),
(31, 4),
(31, 9),
(32, 3),
(32, 6),
(33, 2),
(33, 6),
(34, 5),
(35, 5),
(35, 11),
(36, 5),
(37, 5),
(38, 5),
(38, 9),
(39, 4),
(39, 7),
(40, 5),
(40, 7),
(41, 3),
(41, 10),
(42, 2),
(42, 3),
(43, 5),
(43, 7),
(44, 4),
(44, 5),
(45, 5),
(45, 7),
(46, 4),
(47, 5),
(47, 9),
(48, 5),
(48, 7),
(49, 6),
(49, 9),
(50, 3),
(50, 11);

-- --------------------------------------------------------

--
-- Struktur dari tabel `karakter`
--

CREATE TABLE `karakter` (
  `id_film` int(11) NOT NULL,
  `id_aktor` int(11) NOT NULL,
  `nama_karakter` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `karakter`
--

INSERT INTO `karakter` (`id_film`, `id_aktor`, `nama_karakter`) VALUES
(1, 1, 'Ditto Percussion'),
(1, 2, 'Ayudia Bing Slamet'),
(1, 3, 'Ibu Ayu'),
(1, 4, 'Ibu Ditto'),
(1, 5, 'Ayah Ditto'),
(1, 6, 'Diko'),
(1, 7, 'Sarah Sechan'),
(1, 8, 'Joel'),
(1, 9, 'Rio'),
(1, 10, 'Kitut'),
(1, 11, 'Ade'),
(1, 12, 'Zabila'),
(1, 13, 'Jacqueline'),
(2, 14, 'Sara'),
(2, 15, 'Alex'),
(2, 16, 'Airin'),
(2, 17, 'Amara'),
(2, 18, 'Rachel'),
(2, 19, 'Nio'),
(2, 20, 'Marco'),
(2, 21, 'Rayhan'),
(2, 22, 'Devon'),
(2, 23, 'Mama Alex'),
(2, 24, 'Papa Alex'),
(2, 25, 'Alex Kecil'),
(2, 26, 'Mama Nio'),
(3, 27, 'Siena'),
(3, 28, 'Flo'),
(3, 29, 'Brama'),
(3, 30, 'Neni'),
(3, 31, 'Vina'),
(3, 32, 'Denisa'),
(3, 33, 'Ibu Asrama'),
(3, 34, 'Ibu Siena'),
(3, 35, 'Pak Satpam'),
(3, 36, 'Firly'),
(3, 37, 'Meta'),
(3, 38, 'Pak Guru'),
(3, 39, 'Fiona'),
(3, 40, 'Teman Sekolah'),
(4, 41, 'Rara'),
(4, 42, 'Dika'),
(4, 43, 'Lulu'),
(4, 44, 'Debby'),
(4, 45, 'Kelvin'),
(4, 46, 'Hendro'),
(4, 47, 'Fey'),
(4, 48, 'Ratih'),
(4, 49, 'Teddy'),
(4, 50, 'Marsha'),
(4, 51, 'Irene'),
(4, 52, 'Wiwid'),
(4, 53, 'Neti'),
(4, 54, 'Maria'),
(4, 55, 'Prita'),
(5, 46, 'Bambang'),
(5, 56, 'Maya'),
(5, 57, 'Ki Saptadi'),
(5, 58, 'Dini'),
(5, 59, 'Nyi Misni'),
(5, 60, 'Ratih'),
(5, 61, 'Donowongso'),
(5, 62, 'Nyai Shinta'),
(5, 63, 'Supir Bus'),
(5, 64, 'Suryo'),
(5, 65, 'Penduduk Desa 1'),
(5, 66, 'Penduduk Desa 2'),
(5, 67, 'Anak Desa'),
(5, 68, 'Pengawal'),
(5, 69, 'Hantu Kecil'),
(6, 70, 'Aqila'),
(6, 71, 'Opa'),
(6, 72, 'Fauzi'),
(6, 73, 'Mama'),
(6, 74, 'Bang Codet'),
(6, 75, 'Ibu Guru'),
(6, 76, 'Teman Aqila'),
(6, 77, 'Papa'),
(6, 78, 'Pak Guru'),
(6, 79, 'Astronot'),
(6, 80, 'Teman Sekolah'),
(6, 81, 'Teman Sekolah'),
(6, 82, 'Nenek'),
(6, 83, 'Ibu Pejabat'),
(6, 84, 'Ibu Astronot'),
(7, 85, 'Reza'),
(7, 86, 'Wulan'),
(7, 87, 'Indra'),
(7, 88, 'Minto'),
(7, 89, 'Hesti'),
(7, 90, 'Dikin'),
(7, 91, 'Ayah Reza'),
(7, 92, 'Dukun'),
(7, 93, 'Pak Kades'),
(7, 94, 'Warga Desa'),
(7, 95, 'Kuncen'),
(7, 96, 'Hantu'),
(7, 97, 'Teman Kantor'),
(7, 98, 'Kakek'),
(7, 99, 'Supir'),
(8, 33, 'Bi Eha'),
(8, 100, 'Tania'),
(8, 101, 'Pierre'),
(8, 102, 'Ayah Pierre'),
(8, 103, 'Tiara'),
(8, 104, 'Tama'),
(8, 105, 'Ayah Tania'),
(8, 106, 'Ibu Tania'),
(8, 107, 'Bu Guru'),
(8, 108, 'Sukma'),
(9, 109, 'Arini'),
(9, 110, 'Nick'),
(9, 111, 'Ira'),
(9, 112, 'Manager'),
(9, 113, 'Ayah Arini'),
(9, 114, 'Ibu Arini'),
(9, 115, 'Dokter'),
(9, 116, 'Karyawan'),
(9, 117, 'Tetangga'),
(9, 118, 'Resepsionis'),
(9, 119, 'Teman Nick'),
(9, 120, 'Perawat'),
(9, 121, 'Klien'),
(9, 122, 'Bos Besar'),
(10, 123, 'Aruna'),
(10, 124, 'Bono'),
(10, 125, 'Nad'),
(10, 126, 'Farish'),
(10, 127, 'Pak Musa'),
(10, 128, 'Priya'),
(10, 129, 'Supir Taksi'),
(10, 130, 'Penjual Nasi'),
(10, 131, 'Pak Burhan'),
(10, 132, 'Pengunjung'),
(10, 133, 'Pelayan'),
(10, 134, 'Ibu Warung'),
(10, 135, 'Karyawan RS'),
(10, 136, 'Dokter'),
(10, 137, 'Resepsionis'),
(11, 56, 'Rini'),
(11, 60, 'Darminah'),
(11, 140, 'Bapak'),
(11, 141, 'Toni'),
(11, 217, 'Ibu / Mawarni'),
(12, 1, 'Wisnu'),
(12, 41, 'Kezia'),
(12, 50, 'Imelda'),
(12, 142, 'Anjas'),
(12, 143, 'Enrico'),
(13, 45, 'Arnold'),
(13, 49, 'Arga'),
(13, 110, 'Andre'),
(13, 144, 'Tika'),
(13, 145, 'Laura'),
(14, 45, 'Yohan'),
(14, 49, 'Erwin'),
(14, 146, 'Ayu'),
(14, 147, 'Natalie'),
(15, 42, 'Adil'),
(15, 59, 'Nani'),
(15, 62, 'Sita'),
(15, 188, 'Wahyu'),
(16, 42, 'Budi Baik'),
(16, 148, 'Ajo Kawir'),
(16, 149, 'Iteung'),
(16, 269, 'Jelita'),
(16, 270, 'Tokek'),
(17, 42, 'Jatmiko'),
(17, 59, 'Eyang Mariani'),
(17, 150, 'Sri Asih'),
(17, 151, 'Tangguh'),
(18, 103, 'Erin'),
(18, 124, 'River'),
(18, 152, 'Raia'),
(18, 257, 'Aga'),
(18, 288, 'Diaz'),
(18, 298, 'Alam'),
(19, 42, 'Aris'),
(19, 148, 'Andre'),
(19, 153, 'Kinan'),
(19, 154, 'Lydia'),
(19, 220, 'Raya'),
(20, 100, 'Nisa'),
(20, 155, 'Aris'),
(20, 156, 'Rani'),
(21, 45, 'Jonathan'),
(21, 144, 'Sore'),
(22, 157, 'Bene'),
(22, 158, 'Oki'),
(22, 159, 'Jegel'),
(22, 160, 'Boris'),
(22, 161, 'Marlina'),
(22, 162, 'Intan'),
(23, 163, 'Piko'),
(23, 164, 'Ucup'),
(23, 183, 'Tuktuk (The Driver)'),
(23, 190, 'Gofar (The Handyman)'),
(23, 216, 'Sarah (The Brute)'),
(23, 226, 'Fella (The Negotiator)'),
(24, 152, 'Dina'),
(24, 165, 'Topan'),
(24, 184, 'Jenggo'),
(24, 223, 'Alpha'),
(25, 160, 'Domu'),
(25, 161, 'Marlina (Cameo)'),
(25, 185, 'Pak Domu'),
(25, 219, 'Sarma'),
(25, 228, 'Mak Domu'),
(26, 161, 'Nur'),
(26, 182, 'Bima'),
(26, 215, 'Widya'),
(26, 216, 'Ayu'),
(27, 164, 'Bima'),
(27, 214, 'Dara'),
(27, 218, 'Yuni'),
(27, 222, 'Rika'),
(28, 56, 'Wulan'),
(28, 57, 'Ghani Zulham / Ghazul'),
(28, 125, 'Cantika / Camar'),
(28, 140, 'Pengkor'),
(28, 165, 'Sancaka'),
(28, 170, 'Sancaka Ayah'),
(28, 273, 'Swara Batin'),
(29, 167, 'Abah'),
(29, 168, 'Emak'),
(29, 214, 'Euis'),
(29, 229, 'Ara'),
(30, 166, 'Dodo'),
(30, 187, 'Japra'),
(30, 189, 'Jaki'),
(30, 220, 'Kartika (Kecil)'),
(31, 169, 'Tika'),
(31, 179, 'Duta'),
(31, 218, 'Ibu'),
(31, 263, 'Bapak'),
(32, 166, 'Qodrat'),
(32, 224, 'Yasmin'),
(32, 267, 'Zafar'),
(32, 268, 'Asha'),
(32, 273, 'Kyai Rochim'),
(33, 170, 'Arok'),
(33, 171, 'Oscar'),
(33, 177, 'William'),
(33, 223, 'Agnes'),
(34, 164, 'Muklas'),
(34, 186, 'Pak Didit'),
(34, 225, 'Tita'),
(34, 227, 'Bu Prani'),
(35, 171, 'Amin'),
(35, 172, 'Suryani'),
(35, 223, 'Farah'),
(35, 257, 'Tariq'),
(36, 33, 'Biyah'),
(36, 163, 'Ali'),
(36, 168, 'Party'),
(36, 228, 'Ance'),
(37, 144, 'Aurora'),
(37, 170, 'Angkasa'),
(37, 223, 'Honey'),
(37, 257, 'Kit'),
(37, 260, 'Jem'),
(38, 173, 'Kaluna'),
(38, 179, 'Danan'),
(38, 282, 'Tanisha'),
(38, 283, 'Miya'),
(38, 296, 'Kanendra'),
(39, 45, 'Dion'),
(39, 144, 'Cheline'),
(39, 167, 'Bagus'),
(39, 168, 'Hana'),
(40, 162, 'Tari'),
(40, 181, 'Bian'),
(40, 216, 'Sarah'),
(40, 289, 'Rafa'),
(40, 290, 'Ami'),
(41, 85, 'Satria'),
(41, 174, 'Suzzanna'),
(41, 272, 'Umar'),
(41, 284, 'Tokoh Desa'),
(42, 150, 'Maya'),
(42, 221, 'Laksmi'),
(42, 255, 'Alfie'),
(42, 295, 'Lesmana'),
(43, 175, 'Richard'),
(43, 258, 'Arini'),
(43, 284, 'Panji'),
(43, 285, 'Jaka'),
(44, 176, 'Bayu'),
(44, 266, 'Susan'),
(44, 274, 'Doni'),
(44, 275, 'Nando'),
(44, 276, 'Yayan'),
(45, 17, 'Saras'),
(45, 33, 'Welas'),
(45, 259, 'Jatmiko'),
(45, 279, 'Kopet'),
(46, 56, 'Rere'),
(46, 183, 'Mas Kulin'),
(46, 226, 'Rere (Teman)'),
(46, 277, 'Amanda'),
(46, 278, 'Kibo'),
(47, 73, 'Bu Broto'),
(47, 152, 'Mbak Pur'),
(47, 256, 'Jeng Sri'),
(47, 262, 'Pak Broto'),
(48, 177, 'Kale'),
(48, 261, 'Dinda'),
(48, 280, 'Argo'),
(48, 281, 'Tanta'),
(49, 178, 'Sherina'),
(49, 179, 'Sadam'),
(49, 265, 'Ratih'),
(49, 286, 'Aryo'),
(49, 287, 'Dedi'),
(49, 297, 'Syailendra'),
(50, 148, 'Sabdo Kuncoro'),
(50, 170, 'Sugik'),
(50, 180, 'Sri'),
(50, 221, 'Karsa Atmaja'),
(50, 271, 'Dela Atmaja');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sutradara`
--

CREATE TABLE `sutradara` (
  `id_sutradara` int(11) NOT NULL,
  `nama_sutradara` varchar(255) NOT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `sutradara`
--

INSERT INTO `sutradara` (`id_sutradara`, `nama_sutradara`, `jenis_kelamin`, `tanggal_lahir`, `email`) VALUES
(1, 'Rako Prijanto', 'L', '1973-05-04', 'rako@contoh.com'),
(2, 'Hanny R. Saputra', 'L', '1965-05-11', 'hanny@contoh.com'),
(3, 'Hadrah Daeng Ratu', 'P', '1989-11-26', 'hadrah@contoh.com'),
(4, 'Ernest Prakasa', 'L', '1982-01-29', 'ernest@contoh.com'),
(5, 'Joko Anwar', 'L', '1976-01-03', 'joko@contoh.com'),
(6, 'Iqbal Alfajri', 'L', '1980-01-01', 'iqbal@contoh.com'),
(7, 'Rocky Soraya', 'L', '1980-01-01', 'rocky@contoh.com'),
(8, 'Rizki Balki', 'L', '1980-01-01', 'rizki@contoh.com'),
(9, 'Ismail Basbeth', 'L', '1985-06-12', 'ismail@contoh.com'),
(10, 'Edwin', 'L', '1978-04-24', 'edwin@contoh.com'),
(11, 'Upi Avianto', 'P', '1972-01-01', 'upi@contoh.com'),
(12, 'Teddy Soeriaatmadja', 'L', '1975-02-07', 'teddy@contoh.com'),
(13, 'Benni Setiawan', 'L', '1965-09-28', 'benni@contoh.com'),
(14, 'Hanung Bramantyo', 'L', '1975-10-01', 'hanung@contoh.com'),
(15, 'Yandy Laurens', 'L', '1989-04-09', 'yandy@contoh.com'),
(16, 'Muhadkly Acho', 'L', '1983-10-16', 'acho@contoh.com'),
(17, 'Angga Dwimas Sasongko', 'L', '1985-01-11', 'angga@contoh.com'),
(18, 'Timo Tjahjanto', 'L', '1980-09-04', 'timo@contoh.com'),
(19, 'Bene Dion Rajagukguk', 'L', '1990-03-02', 'bene_dir@contoh.com'),
(20, 'Awi Suryadi', 'L', '1977-09-24', 'awi@contoh.com'),
(21, 'Gina S. Noer', 'P', '1985-08-24', 'gina@contoh.com'),
(22, 'Ody C. Harahap', 'L', '1972-04-20', 'ody@contoh.com'),
(23, 'Charles Gozali', 'L', '1970-01-01', 'charles@contoh.com'),
(24, 'Wregas Bhanuteja', 'L', '1992-10-20', 'wregas@contoh.com'),
(25, 'Lucky Kuswandi', 'L', '1980-08-29', 'lucky@contoh.com'),
(26, 'Sabrina Rochelle', 'P', '1992-01-01', 'sabrina@contoh.com'),
(27, 'Archie Hekagery', 'L', '1979-01-01', 'archie@contoh.com'),
(28, 'Andibachtiar Yusuf', 'L', '1974-01-01', 'andi@contoh.com'),
(29, 'Fajar Nugros', 'L', '1979-07-29', 'fajar@contoh.com'),
(30, 'Ifa Isfansyah', 'L', '1979-12-16', 'ifa@contoh.com'),
(31, 'Kimo Stamboel', 'L', '1980-06-26', 'kimo@contoh.com'),
(32, 'Riri Riza', 'L', '1970-10-02', 'riri@contoh.com');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sutradara_film`
--

CREATE TABLE `sutradara_film` (
  `id_film` int(11) NOT NULL,
  `id_sutradara` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `sutradara_film`
--

INSERT INTO `sutradara_film` (`id_film`, `id_sutradara`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 5),
(12, 1),
(13, 4),
(14, 4),
(15, 5),
(16, 10),
(17, 11),
(18, 12),
(19, 13),
(20, 14),
(21, 15),
(22, 16),
(23, 17),
(24, 18),
(25, 19),
(26, 20),
(27, 21),
(28, 5),
(29, 15),
(30, 14),
(31, 22),
(32, 23),
(33, 17),
(34, 24),
(35, 24),
(36, 25),
(37, 17),
(38, 26),
(39, 15),
(40, 27),
(41, 7),
(42, 18),
(43, 28),
(44, 29),
(45, 23),
(46, 26),
(47, 30),
(48, 17),
(49, 32),
(50, 31);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `aktor`
--
ALTER TABLE `aktor`
  ADD PRIMARY KEY (`id_aktor`),
  ADD UNIQUE KEY `unique_nama` (`nama_aktor`);

--
-- Indeks untuk tabel `film`
--
ALTER TABLE `film`
  ADD PRIMARY KEY (`id_film`);

--
-- Indeks untuk tabel `genre`
--
ALTER TABLE `genre`
  ADD PRIMARY KEY (`id_genre`);

--
-- Indeks untuk tabel `genre_film`
--
ALTER TABLE `genre_film`
  ADD PRIMARY KEY (`id_film`,`id_genre`),
  ADD KEY `id_genre` (`id_genre`);

--
-- Indeks untuk tabel `karakter`
--
ALTER TABLE `karakter`
  ADD PRIMARY KEY (`id_film`,`id_aktor`),
  ADD KEY `id_aktor` (`id_aktor`);

--
-- Indeks untuk tabel `sutradara`
--
ALTER TABLE `sutradara`
  ADD PRIMARY KEY (`id_sutradara`),
  ADD UNIQUE KEY `unique_nama_sutradara` (`nama_sutradara`);

--
-- Indeks untuk tabel `sutradara_film`
--
ALTER TABLE `sutradara_film`
  ADD PRIMARY KEY (`id_film`,`id_sutradara`),
  ADD KEY `id_sutradara` (`id_sutradara`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `aktor`
--
ALTER TABLE `aktor`
  MODIFY `id_aktor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=331;

--
-- AUTO_INCREMENT untuk tabel `film`
--
ALTER TABLE `film`
  MODIFY `id_film` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT untuk tabel `genre`
--
ALTER TABLE `genre`
  MODIFY `id_genre` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `sutradara`
--
ALTER TABLE `sutradara`
  MODIFY `id_sutradara` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `genre_film`
--
ALTER TABLE `genre_film`
  ADD CONSTRAINT `genre_film_ibfk_1` FOREIGN KEY (`id_film`) REFERENCES `film` (`id_film`) ON DELETE CASCADE,
  ADD CONSTRAINT `genre_film_ibfk_2` FOREIGN KEY (`id_genre`) REFERENCES `genre` (`id_genre`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `karakter`
--
ALTER TABLE `karakter`
  ADD CONSTRAINT `karakter_ibfk_1` FOREIGN KEY (`id_film`) REFERENCES `film` (`id_film`) ON DELETE CASCADE,
  ADD CONSTRAINT `karakter_ibfk_2` FOREIGN KEY (`id_aktor`) REFERENCES `aktor` (`id_aktor`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `sutradara_film`
--
ALTER TABLE `sutradara_film`
  ADD CONSTRAINT `sutradara_film_ibfk_1` FOREIGN KEY (`id_film`) REFERENCES `film` (`id_film`) ON DELETE CASCADE,
  ADD CONSTRAINT `sutradara_film_ibfk_2` FOREIGN KEY (`id_sutradara`) REFERENCES `sutradara` (`id_sutradara`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
