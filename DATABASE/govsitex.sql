-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2025 at 03:28 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `govsitex`
--

-- --------------------------------------------------------

--
-- Table structure for table `agenda`
--

CREATE TABLE `agenda` (
  `id_agenda` int(5) NOT NULL,
  `tema` varchar(100) NOT NULL,
  `tema_seo` varchar(100) NOT NULL,
  `isi_agenda` text NOT NULL,
  `tempat` varchar(100) NOT NULL,
  `pengirim` varchar(100) NOT NULL,
  `gambar` varchar(100) NOT NULL,
  `tgl_mulai` date NOT NULL,
  `tgl_selesai` date NOT NULL,
  `tgl_posting` date NOT NULL,
  `jam` varchar(50) NOT NULL,
  `dibaca` int(5) NOT NULL DEFAULT 1,
  `username` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;

--
-- Dumping data for table `agenda`
--

INSERT INTO `agenda` (`id_agenda`, `tema`, `tema_seo`, `isi_agenda`, `tempat`, `pengirim`, `gambar`, `tgl_mulai`, `tgl_selesai`, `tgl_posting`, `jam`, `dibaca`, `username`) VALUES
(70, 'Upcoming Concert The Neighbourhood', 'upcoming-concert-the-neighbourhood', '<p>Most recent setlist (from 11/15/2025):</p>\r\n\r\n<ol>\r\n	<li>Hula Girl</li>\r\n	<li>OMG</li>\r\n	<li>Lovebomb</li>\r\n	<li>Private</li>\r\n	<li>Sweater Weather</li>\r\n	<li>Daddy Issues</li>\r\n</ol>\r\n', 'Jakarta, Jakarta, Indonesia', '', 'download1.jpg', '2025-12-15', '2025-12-15', '2025-12-15', '13:15', 1, 'admin'),
(71, 'Upcoming Concert My Chemical Romance', 'upcoming-concert-my-chemical-romance', '<p><strong>Alternative Rock, Emo, Emo Pop, Hard Rock, Indie Rock, Pop Punk, Post-Hardcore, Post-Punk Revival, Power Pop, Punk, Punk Rock, Rock, Rock Opera, Alternative, Modern Rock, and Pov: Indie.</strong></p>\r\n\r\n<p>Most recent setlist (from 09/20/2025):</p>\r\n\r\n<ol>\r\n	<li>Tonight You Belong to Me</li>\r\n	<li>Over Fields (The National Anthem of Draag)</li>\r\n	<li>The End.</li>\r\n	<li>Dead!</li>\r\n	<li>This Is How I Disappear</li>\r\n	<li>The Sharpest Lives</li>\r\n	<li>Welcome to the Black Parade</li>\r\n	<li>I Don&#39;t Love You</li>\r\n	<li>House of Wolves</li>\r\n	<li>Cancer</li>\r\n	<li>Mama</li>\r\n	<li>Sleep</li>\r\n	<li>Teenagers</li>\r\n	<li>Disenchanted</li>\r\n	<li>Famous Last Words</li>\r\n	<li>The End.</li>\r\n	<li>Blood</li>\r\n	<li>I&#39;m Not Okay (I Promise)</li>\r\n	<li>Na Na Na (Na Na Na Na Na Na Na Na Na)</li>\r\n	<li>Boy Division</li>\r\n	<li>Helena</li>\r\n	<li>It&#39;s Over</li>\r\n</ol>\r\n', 'Jakarta, Jakarta, Indonesia', '', 'download_(1).jpg', '2025-12-15', '2025-12-15', '2025-12-15', '13:15', 1, 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `album`
--

CREATE TABLE `album` (
  `id_album` int(5) NOT NULL,
  `jdl_album` varchar(100) NOT NULL,
  `album_seo` varchar(100) NOT NULL,
  `keterangan` text NOT NULL,
  `gbr_album` varchar(100) NOT NULL,
  `aktif` enum('Y','N') NOT NULL DEFAULT 'Y',
  `hits_album` int(5) NOT NULL DEFAULT 1,
  `tgl_posting` date NOT NULL,
  `jam` time NOT NULL,
  `hari` varchar(20) NOT NULL,
  `username` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;

--
-- Dumping data for table `album`
--

INSERT INTO `album` (`id_album`, `jdl_album`, `album_seo`, `keterangan`, `gbr_album`, `aktif`, `hits_album`, `tgl_posting`, `jam`, `hari`, `username`) VALUES
(51, 'City Infrastructure Development', 'city-infrastructure-development', '<p>This album documents ongoing infrastructure development projects aimed at improving public facilities and urban mobility.</p>\r\n', 'sf1.jpg', 'Y', 2, '2025-12-15', '03:33:42', 'Senin', 'admin'),
(52, 'Community & Public Activities', 'community--public-activities', '<p>This album highlights community participation in public programs and civic activities organized by the city government.</p>\r\n', 'download1.jpg', 'Y', 8, '2025-12-15', '03:34:26', 'Senin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `background`
--

CREATE TABLE `background` (
  `id_background` int(5) NOT NULL,
  `gambar` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `background`
--

INSERT INTO `background` (`id_background`, `gambar`) VALUES
(1, 'purple');

-- --------------------------------------------------------

--
-- Table structure for table `banner`
--

CREATE TABLE `banner` (
  `id_banner` int(5) NOT NULL,
  `judul` varchar(100) NOT NULL,
  `url` varchar(100) NOT NULL,
  `gambar` varchar(100) NOT NULL,
  `tgl_posting` date NOT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;

--
-- Dumping data for table `banner`
--

INSERT INTO `banner` (`id_banner`, `judul`, `url`, `gambar`, `tgl_posting`, `deskripsi`) VALUES
(19, 'Together for Sustainable Urban Development', '', 'anoof-c--VRT2sBQK9c-unsplash.jpg', '2025-12-15', 'Supporting sustainable development initiatives through technology, collaboration, and community participation.'),
(20, 'Integrated Public Services Platform', 'http://www.lokomedia.web.id', 'erik-mclean-C1wiFOegks4-unsplash.jpg', '2025-12-15', 'Access essential public services through a centralized, user-friendly digital system designed for everyone.'),
(21, 'Transparent Information, Trusted Governance', 'http://www.lokomedia.web.id', 'hartono-creative-studio-v9xYKxe5wok-unsplash.jpg', '2025-12-15', 'Providing accurate, timely, and accessible public information to strengthen trust between citizens and government.'),
(22, 'Building a Smarter Digital Government', 'http://www.lokomedia.web.id', 'chuttersnap-q31W8pxJt9s-unsplash.jpg', '2025-12-15', 'Modern Public Services for a Connected City- Empowering government institutions with secure, efficient, and transparent digital platforms for better public engagement.');

-- --------------------------------------------------------

--
-- Table structure for table `berita`
--

CREATE TABLE `berita` (
  `id_berita` int(5) NOT NULL,
  `id_kategori` int(5) NOT NULL,
  `username` varchar(30) NOT NULL,
  `judul` varchar(100) NOT NULL,
  `sub_judul` varchar(255) NOT NULL,
  `youtube` varchar(100) NOT NULL,
  `judul_seo` varchar(100) NOT NULL,
  `headline` enum('Y','N') NOT NULL DEFAULT 'Y',
  `aktif` enum('Y','N') NOT NULL DEFAULT 'N',
  `utama` enum('Y','N') NOT NULL DEFAULT 'Y',
  `isi_berita` longtext CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `keterangan_gambar` text NOT NULL,
  `hari` varchar(20) NOT NULL,
  `tanggal` date NOT NULL,
  `jam` time NOT NULL,
  `gambar` varchar(100) NOT NULL,
  `dibaca` int(5) NOT NULL DEFAULT 1,
  `tag` varchar(100) NOT NULL,
  `status` enum('Y','N') NOT NULL DEFAULT 'Y'
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;

--
-- Dumping data for table `berita`
--

INSERT INTO `berita` (`id_berita`, `id_kategori`, `username`, `judul`, `sub_judul`, `youtube`, `judul_seo`, `headline`, `aktif`, `utama`, `isi_berita`, `keterangan_gambar`, `hari`, `tanggal`, `jam`, `gambar`, `dibaca`, `tag`, `status`) VALUES
(720, 63, 'admin', 'Local Artists Display Works at Public Art Expo', 'Creative Installations Enhance City Culture', '', 'local-artists-display-works-at-public-art-expo', 'Y', 'Y', 'Y', '<p>Dozens of local artists presented their artwork at a public expo, enriching Surabaya&rsquo;s cultural landscape with vibrant installations.</p>\r\n', '', 'Jumat', '2025-12-12', '21:57:53', 'mitchell-soeharsono-Azx0713Yfos-unsplash1.jpg', 0, '', 'Y'),
(711, 62, 'admin', 'Public Works Office Introduces Smart Drain Sensors', 'Real-Time Flood Detection for High-Risk Zones', '', 'public-works-office-introduces-smart-drain-sensors', 'Y', 'Y', 'Y', '<p>The Public Works Office deployed smart water-level sensors in vulnerable drainage points to monitor and prevent flooding more effectively.</p>\r\n', '', 'Jumat', '2025-12-12', '22:05:11', 'download_(6).jpg', 1, '', 'Y'),
(712, 62, 'admin', 'Education Office Expands Digital Literacy Training', 'Programs Target Students and Local Teachers', '', 'education-office-expands-digital-literacy-training', 'Y', 'Y', 'Y', '<p>Digital literacy programs have been expanded to train thousands of students and teachers, focusing on cybersecurity and online learning skills.</p>\r\n', '', 'Jumat', '2025-12-12', '22:04:47', 'download1.png', 0, '', 'Y'),
(713, 62, 'admin', 'Environmental Office Deploys Air Quality Stations', 'New Sensors Monitor Pollution Across Surabaya', '', 'environmental-office-deploys-air-quality-stations', 'Y', 'Y', 'Y', '<p>Several new air quality monitoring stations were installed to gather real-time data and support cleaner environmental policies.</p>\r\n', '', 'Jumat', '2025-12-12', '22:04:09', 'download_(5).jpg', 0, '', 'Y'),
(714, 62, 'admin', 'Health Office Conducts Citywide Vaccination Drive', 'Mobile Clinics Reach Remote Neighborhoods', '', 'health-office-conducts-citywide-vaccination-drive', 'Y', 'Y', 'Y', '<p>The Health Office launched a vaccination drive using mobile clinics to ensure wider access to essential healthcare services.</p>\r\n', '', 'Jumat', '2025-12-12', '22:03:24', 'download_(4).jpg', 0, '', 'Y'),
(715, 62, 'admin', 'Tourism Office Launches Surabaya Night Tour', 'Promoting Local Attractions After Dark', '', 'tourism-office-launches-surabaya-night-tour', 'Y', 'Y', 'Y', '<p>The Tourism Office introduced Surabaya Night Tour routes highlighting culinary spots, historic monuments, and cultural districts.</p>\r\n', '', 'Jumat', '2025-12-12', '22:02:42', 'download_(3).jpg', 0, '', 'Y'),
(716, 63, 'admin', 'Surabaya Entrepreneurs Hold Local Business Summit', 'Discussing Innovation and Economic Growth', '', 'surabaya-entrepreneurs-hold-local-business-summit', 'Y', 'Y', 'Y', '<p>Local entrepreneurs gathered at the annual business summit to discuss innovation, digital transformation, and regional economic opportunities.</p>\r\n', '', 'Jumat', '2025-12-12', '22:02:16', 'download_(2).jpg', 0, '', 'Y'),
(717, 63, 'admin', 'Youth Communities Organize Technology Bootcamp', 'Training Focused on Coding and Startup Skills', '', 'youth-communities-organize-technology-bootcamp', 'Y', 'Y', 'Y', '<p>A citywide tech bootcamp attracted hundreds of youths eager to learn coding, product design, and startup development.</p>\r\n', '', 'Jumat', '2025-12-12', '22:01:40', 'download_(1).jpg', 0, '', 'Y'),
(718, 63, 'admin', 'Surabaya Hosts Annual Food Festival', 'Celebrating Culinary Diversity and Local Chefs', '', 'surabaya-hosts-annual-food-festival', 'Y', 'Y', 'Y', '<p>The Surabaya Food Festival showcased hundreds of local food vendors and culinary innovators, drawing large crowds.</p>\r\n', '', 'Jumat', '2025-12-12', '22:00:28', 'download1.jpg', 1, '', 'Y'),
(719, 63, 'admin', 'Volunteer Groups Plant Thousands of Trees', 'Citizen Movement Supports Greener Surabaya', '', 'volunteer-groups-plant-thousands-of-trees', 'Y', 'Y', 'Y', '<p>A coordinated volunteer movement planted more than 5,000 trees across parks and public spaces to support reforestation efforts.</p>\r\n', '', 'Jumat', '2025-12-12', '21:59:18', 'marc-pell-prs-5J2Vgyk-unsplash.jpg', 0, '', 'Y'),
(704, 63, 'admin', 'Public Libraries Launch Free Digital Access', 'E-Books and Online Journals Now Available', '', '', 'Y', 'Y', 'Y', 'Surabaya public libraries now provide free digital access to e-books and online journals, encouraging reading habits among citizens.', '', 'Tuesday', '2025-02-04', '12:30:00', '', 1, '', 'Y'),
(705, 63, 'admin', 'Citywide Clean-Up Movement Gains Momentum', 'Volunteers Collaborate to Maintain City Cleanliness', '', '', 'Y', 'Y', 'Y', 'A citywide clean-up initiative saw strong community participation, with thousands of volunteers working together to maintain a cleaner Surabaya.', '', 'Wednesday', '2025-02-05', '09:10:00', '', 1, '', 'Y'),
(707, 61, 'admin', 'Surabaya Upgrades Public WiFi Network Coverage', 'Free Internet Access Now Reaches More Communities', '', 'surabaya-upgrades-public-wifi-network-coverage', 'Y', 'Y', 'Y', '<p>To support digital inclusion, Surabaya expanded its free public WiFi network to cover additional neighborhoods and community centers.</p>\r\n', '', 'Jumat', '2025-12-12', '22:09:26', 'download4.jpg', 0, '', 'Y'),
(708, 61, 'admin', 'New Coastal Protection Project Begins Construction', 'Strengthening Shoreline Resilience Against Climate Change', '', 'new-coastal-protection-project-begins-construction', 'Y', 'Y', 'Y', '<p>The city has begun constructing new coastal protection barriers to combat erosion and improve long-term climate resilience.</p>\r\n', '', 'Jumat', '2025-12-12', '22:08:53', 'download3.jpg', 0, '', 'Y'),
(709, 61, 'admin', 'Surabaya Enhances City Lighting System', 'LED Smart Lights Installed Across Major Roads', '', 'surabaya-enhances-city-lighting-system', 'Y', 'Y', 'Y', '<p>Modern LED smart lighting systems have been installed to reduce energy consumption and improve nighttime visibility across the city.</p>\r\n', '', 'Jumat', '2025-12-12', '22:07:48', 'download2.jpg', 0, '', 'Y'),
(710, 61, 'admin', 'Urban Farming Program Gains Strong Participation', 'Local Communities Support Sustainable Food Production', '', 'urban-farming-program-gains-strong-participation', 'Y', 'Y', 'Y', '<p>Surabaya&rsquo;s urban farming initiative now includes over 300 community gardens, promoting food security and environmental awareness.</p>\r\n', '', 'Jumat', '2025-12-12', '22:06:40', 'download_(7).jpg', 1, '', 'Y'),
(701, 63, 'admin', 'Surabaya Residents Celebrate Cultural Festival', 'Annual Event Draws Thousands of Visitors', '', '', 'Y', 'Y', 'Y', 'Surabaya’s annual cultural festival gathered thousands of residents showcasing traditional performances, culinary exhibitions, and local art installations.', '', 'Saturday', '2025-02-01', '18:00:00', '', 1, '', 'Y'),
(702, 63, 'admin', 'Tech Communities Gather for Innovation Expo', 'Local Startups Present Smart Solutions', '', '', 'Y', 'Y', 'Y', 'Surabaya hosted a large-scale innovation expo featuring local startups demonstrating new digital solutions across various sectors.', '', 'Sunday', '2025-02-02', '10:45:00', '', 1, '', 'Y'),
(703, 63, 'admin', 'Surabaya Marathon Attracts International Runners', 'Sports Event Boosts Tourism and Local Economy', '', '', 'Y', 'Y', 'Y', 'The Surabaya Marathon welcomed runners from multiple countries, contributing to the city’s tourism growth and promoting a healthy lifestyle.', '', 'Monday', '2025-02-03', '07:00:00', '', 1, '', 'Y'),
(691, 61, 'admin', 'Surabaya Launches New Waterfront Revitalization Program', 'City Government Strengthens Urban Tourism and Public Spaces', '', '', 'Y', 'Y', 'Y', 'The Surabaya City Government has officially launched a new waterfront revitalization program along the Kalimas River. The project aims to enhance public spaces, promote tourism, and support sustainable urban development.', '', 'Monday', '2025-01-12', '09:30:00', '', 1, '', 'Y'),
(692, 61, 'admin', 'Surabaya Expands Smart City Infrastructure', 'Fiber Network and IoT Sensors Deployment Continues', '', '', 'Y', 'Y', 'Y', 'The municipal government continues to expand its smart city ecosystem by deploying new IoT sensors, traffic monitoring systems, and high-speed fiber infrastructure throughout the city.', '', 'Tuesday', '2025-01-14', '10:15:00', '', 1, '', 'Y'),
(693, 61, 'admin', 'Public Transportation Modernization Accelerates', 'New Electric Bus Routes Now Active', '', '', 'Y', 'Y', 'Y', 'Surabaya introduces additional electric bus routes to increase eco-friendly mobility options and reduce carbon emissions across urban corridors.', '', 'Wednesday', '2025-01-15', '08:45:00', '', 1, '', 'Y'),
(694, 61, 'admin', 'Surabaya Strengthens Disaster Preparedness', 'Integrated Response System Launched', '', '', 'Y', 'Y', 'Y', 'A new integrated disaster response system has been launched to improve early warning capabilities and streamline emergency coordination between local agencies.', '', 'Thursday', '2025-01-16', '11:20:00', '', 1, '', 'Y'),
(695, 61, 'admin', 'Community-Based Waste Management Program Expanded', 'New Recycling Hubs Opened Across Districts', '', '', 'Y', 'Y', 'Y', 'To boost environmental sustainability, Surabaya opens new recycling hubs across several districts, engaging local communities in waste reduction initiatives.', '', 'Friday', '2025-01-17', '14:00:00', '', 1, '', 'Y'),
(696, 62, 'admin', 'Surabaya Health Office Introduces Digital Medical Records', 'Improving Healthcare Accuracy and Accessibility', '', '', 'Y', 'Y', 'Y', 'The Surabaya Health Office has officially implemented its digital medical records system across city hospitals to streamline patient services and improve data accuracy.', '', 'Monday', '2025-01-20', '09:00:00', '', 1, '', 'Y'),
(697, 62, 'admin', 'Transportation Office Enhances Road Safety Measures', 'AI-Based Traffic Monitoring Activated', '', '', 'Y', 'Y', 'Y', 'The Transportation Office has activated AI-enabled traffic monitoring at several intersections to reduce accidents and optimize traffic flow.', '', 'Tuesday', '2025-01-21', '10:40:00', '', 1, '', 'Y'),
(698, 62, 'admin', 'Education Office Launches Digital Learning Platform', 'Supporting Students With Smart Education Tools', '', '', 'Y', 'Y', 'Y', 'Surabaya’s Education Office unveiled a new digital learning platform to support online classes, interactive modules, and real-time assessments for students.', '', 'Wednesday', '2025-01-22', '13:15:00', '', 1, '', 'Y'),
(699, 62, 'admin', 'Public Works Office Begins Drainage System Upgrade', 'Flood Prevention Measures Strengthened', '', '', 'Y', 'Y', 'Y', 'The Public Works Office has started upgrading drainage infrastructure in several vulnerable areas as part of the city’s flood prevention strategy.', '', 'Thursday', '2025-01-23', '15:00:00', '', 1, '', 'Y'),
(700, 62, 'admin', 'Tourism Office Promotes Heritage Trail Initiative', 'Highlighting Historical Landmarks Across Surabaya', '', '', 'Y', 'Y', 'Y', 'The Tourism Office introduced a new Heritage Trail campaign to promote Surabaya’s historical sites and improve visitor engagement.', '', 'Friday', '2025-01-24', '16:20:00', '', 1, '', 'Y'),
(706, 61, 'admin', 'Surabaya Expands Green Corridor Initiative', 'More Urban Parks to Improve City Air Quality', '', 'surabaya-expands-green-corridor-initiative', 'Y', 'Y', 'Y', '<p>The City Government announced the expansion of the Green Corridor Initiative by adding new pocket parks and pedestrian-friendly pathways across central districts.</p>\r\n', '', 'Jumat', '2025-12-12', '22:10:07', 'download5.jpg', 0, '', 'Y');
<div class="alert alert-danger" role="alert"><h1>Error</h1><p><strong>SQL query:</strong>  <a href="#" class="copyQueryBtn" data-text="SET SQL_QUOTE_SHOW_CREATE = 1">Copy</a>
<a href="index.php?route=/database/sql&sql_query=SET+SQL_QUOTE_SHOW_CREATE+%3D+1&show_query=1&db=govsitex"><span class="text-nowrap"><img src="themes/dot.gif" title="Edit" alt="Edit" class="icon ic_b_edit">&nbsp;Edit</span></a>    </p>
<p>
<code class="sql"><pre>
SET SQL_QUOTE_SHOW_CREATE = 1
</pre></code>
</p>
<p>
    <strong>MySQL said: </strong><a href="./url.php?url=https%3A%2F%2Fdev.mysql.com%2Fdoc%2Frefman%2F8.0%2Fen%2Fserver-error-reference.html" target="mysql_doc"><img src="themes/dot.gif" title="Documentation" alt="Documentation" class="icon ic_b_help"></a>
</p>
<code>#2006 - MySQL server has gone away</code><br></div>