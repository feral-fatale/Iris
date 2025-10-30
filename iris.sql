-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 12, 2020 at 10:24 PM
-- Server version: 10.3.16-MariaDB
-- PHP Version: 7.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `iris`
--

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `cost` decimal(6,2) NOT NULL,
  `type` varchar(255) DEFAULT NULL,
  `created_on` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`id`, `name`, `description`, `cost`, `type`, `created_on`) VALUES
(1, 'Etsy Fees', NULL, '5.50', NULL, '2019-12-03 16:17:22'),
(2, 'Shipping Costs', NULL, '5.00', NULL, '2019-12-03 16:17:22');

-- --------------------------------------------------------

--
-- Table structure for table `images`
--

CREATE TABLE `images` (
  `id` int(11) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_path_thumbnail` varchar(500) DEFAULT NULL,
  `jewelry_id` int(11) NOT NULL,
  `is_primary` tinyint(1) DEFAULT NULL,
  `created_on` datetime NOT NULL DEFAULT current_timestamp(),
  `deleted_on` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `images`
--

INSERT INTO `images` (`id`, `file_path`, `file_path_thumbnail`, `jewelry_id`, `is_primary`, `created_on`, `deleted_on`) VALUES
(1, '1-1.jpg', NULL, 1, 1, '2020-01-09 13:36:25', NULL),
(2, '2-1.jpg', NULL, 2, 1, '2020-01-09 13:36:25', NULL),
(3, '3-1.jpg', NULL, 3, 1, '2020-01-09 13:39:17', NULL),
(4, '3-2.jpg', NULL, 3, NULL, '2020-01-09 13:39:17', NULL),
(5, '7-1.jpg', NULL, 7, 1, '2020-01-09 13:39:17', NULL),
(6, '7-2.jpg', NULL, 7, NULL, '2020-01-09 13:39:17', NULL),
(7, '8-1.jpg', NULL, 8, 1, '2020-01-09 13:39:17', NULL),
(8, '8-2.jpg', NULL, 8, NULL, '2020-01-09 13:39:17', NULL),
(9, '11-1.jpg', NULL, 11, 1, '2020-01-09 13:39:17', NULL),
(10, '11-2.jpg', NULL, 11, NULL, '2020-01-09 13:39:17', NULL),
(11, '12-1.jpg', NULL, 12, 1, '2020-01-09 13:39:17', NULL),
(12, '14-1.jpg', NULL, 14, 1, '2020-01-09 13:39:17', NULL),
(13, '14-2.jpg', NULL, 14, NULL, '2020-01-09 13:47:19', NULL),
(14, '15-1.jpg', NULL, 15, 1, '2020-01-09 13:47:19', NULL),
(15, '15-2.jpg', NULL, 15, NULL, '2020-01-09 13:47:19', NULL),
(16, '16-1.jpg', NULL, 16, 1, '2020-01-09 13:47:19', NULL),
(17, '16-2.jpg', NULL, 16, NULL, '2020-01-09 13:47:19', NULL),
(18, '17-1.jpg', NULL, 17, 1, '2020-01-09 13:47:19', NULL),
(19, '18-1.jpg', NULL, 18, 1, '2020-01-09 13:47:19', NULL),
(20, '20-1.jpg', NULL, 20, 1, '2020-01-09 13:47:19', NULL),
(22, '21-1.jpg', NULL, 21, 1, '2020-01-09 13:47:19', NULL),
(23, '21-2.jpg', NULL, 21, NULL, '2020-01-09 13:47:19', NULL),
(24, '22-1.jpg', NULL, 22, 1, '2020-01-09 13:47:19', NULL),
(25, '22-2.jpg', NULL, 22, NULL, '2020-01-09 13:47:19', NULL),
(26, '22-3.jpg', NULL, 22, NULL, '2020-01-09 13:47:19', NULL),
(27, '23-1.jpg', NULL, 23, 1, '2020-01-09 13:47:19', NULL),
(28, '23-2.jpg', NULL, 23, NULL, '2020-01-09 13:47:19', NULL),
(29, '24-1.jpg', NULL, 24, 1, '2020-01-09 13:47:19', NULL),
(30, '24-2.jpg', NULL, 24, NULL, '2020-01-09 13:47:19', NULL),
(31, '24-3.jpg', NULL, 24, NULL, '2020-01-09 13:47:19', NULL),
(32, '25-1.jpg', NULL, 25, 1, '2020-01-09 13:47:19', NULL),
(33, '26-1.jpg', NULL, 26, 1, '2020-01-09 13:48:21', NULL),
(34, '27-1.jpg', NULL, 27, 1, '2020-01-09 13:48:21', NULL),
(35, '28-1.jpg', NULL, 28, 1, '2020-01-09 13:48:21', NULL),
(36, '28-2.jpg', NULL, 28, NULL, '2020-01-09 13:48:21', NULL),
(37, '29-1.jpg', NULL, 29, 1, '2020-01-09 13:48:21', NULL),
(38, '18-2.jpg', NULL, 18, NULL, '2020-01-09 14:44:28', NULL),
(39, '20-2.jpg', NULL, 20, NULL, '2020-01-09 16:18:15', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `jewelry`
--

CREATE TABLE `jewelry` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(800) NOT NULL,
  `wire_length` int(3) NOT NULL,
  `is_listed` tinyint(1) DEFAULT 1,
  `seo_terms` varchar(800) DEFAULT NULL,
  `created_on` datetime NOT NULL,
  `updated_on` datetime DEFAULT NULL,
  `deleted_on` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `jewelry`
--

INSERT INTO `jewelry` (`id`, `name`, `description`, `wire_length`, `is_listed`, `seo_terms`, `created_on`, `updated_on`, `deleted_on`) VALUES
(1, 'Arc Threader', 'Elegant arc threaders draw the eye with a clean line of gold or silver. This simple design takes the easy elegance of hoop earrings to a new, interesting level. In 14k Gold Fill, Rose Gold Filled or brilliant Argentium Silver. This fine piece is light as a feather, and very comfortable.\r\n\r\nLength: 2 3/4 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings.\r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 130, 1, 'Arc Ear Threader Earrings | 14K Gold Filled Argentium Silver Nickle Free | Minimal Open Hoop Earrings gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 12:02:29', NULL, NULL),
(2, 'Double Bar Threader', 'Simple and elegant, the double bar earring is perfect for an everyday look with a twist as the ear jacket provides a second layer of depth. In 14k Gold Fill, Rose Gold Filled or Argentium Silver.\r\n\r\nLength: 1 1/4 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings.\r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 75, 1, 'gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free, chic earrings, nickel free', '2020-01-09 00:00:00', NULL, NULL),
(3, 'Asym double drop', 'Minimalist and on trend, these handmade drop earrings feature a staggered bar design that threads through the ear for an effortless style statement. In 14k Gold Fill, 14K Rose Gold Filled or Argentium Silver.\r\n\r\nSold as a pair of two earrings.\r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 65, 1, 'Bar Drop Threader Earring | Asymmetrical Minimalist Earrings | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 12:06:58', NULL, NULL),
(4, 'Ear cuff', 'Criss Cross Ear Cuff Faux Piercing Fake Conch or Septum Ring fake lip Clip On Cuff Faux Ring Argentium Silver Ear Cuff\r\n\r\nVery Sturdy hardened 20 gauge criss cross ear cuff, 14kt gold filled or 14kt rose gold filled, or brilliant Argentium Silver. This style of Single Ear Cuff can be worn on the right or left ear. Ear cuffs do not require you to have piercings to have some sparkle on your ears, but can be worn with piercings too! They wrap around the outside of your ear and rest inside the ridge of cartilage comfortably.\r\n\r\nSold as ONE single earring. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 60, NULL, 'Cartilage Ear Cuff Fake Piercing | Conch Ear Cuff | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 12:15:14', NULL, NULL),
(5, 'Cat Ring', 'Adjustable Cat Ring with elegant spiral tail - 14k gold filled or argentium silver wire ring with a minimal cat design. This charming cat ring is truly a unique gift for cat lovers. This handmade ring offers a subtle and unique statement for feline lovers. All rings have an open back in order to remain adjustable for all size fingers! \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.\r\n \r\nPackaging is also made to order, and made to fit the individual jewelry piece. The geometric design will be consistent with the packaging pictured, but the size may be adjusted to fit the piece purchased. This makes a great gift box and travel container for your jewelry. Each box is 3d printed using PLA, a biodegradable plastic derived from plant detritus. ', 125, NULL, 'Cat Ring | Cat Ears Ring | Simple Gold Silver Adjustable Ring | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 12:15:14', NULL, NULL),
(6, 'Circle Stud', 'Open Circle Stud Earrings. Dainty, Delicate, Classic with a modern twist. In 14k Gold Fill or Argentium Silver. A Simple, Everyday go-to earring you\'ll reach for all the time.\r\n\r\nLength: 1/2 inch from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 55, NULL, 'Minimal Circle Stud Earrings | Simple Minimalist Design | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 12:19:18', NULL, NULL),
(7, 'Circle Large with Long Drop', 'Modern, Geometric Earrings that will give you a timeless and modern look. In 14k Gold Fill, Rose Gold Filled or Argentium Silver. Feather-light and so comfortable you may forget you\'re even wearing earrings at all. \r\n\r\nLength: 2 1/4 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 165, 1, 'Circle Large Hoop Threader with Bar Drop | Large Hoop Threader Back Ear Jacket Earrings | 14K Gold Filled Argentium Silver Minimal Hoops gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 12:19:18', NULL, NULL),
(8, 'Circle with Back Drop', 'A Minimal, Simple, And Modern Design Ear Jacket that would certainly get attention everywhere you go. In 14k Gold Fill or brilliant Argentium Silver. Great for everyday wear or for a night on the town.\r\n\r\nLength: 1 1/2 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 80, 1, 'Minimal Circle Stud Ear Jacket | Circular Stud Long Bar Back Earrings | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 12:25:04', NULL, NULL),
(9, 'Circle Trio', 'Minimal Wire Stud Earrings. Simple Earrings in 14k Gold Filled, 14k Rose Gold Filled, Copper or Argentium Silver. Well made, timeless, easy to wear simple studs! Your new staple earrings. \r\n\r\nSold as 3 pairs of earrings, 6 total. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 100, NULL, 'Circle Stud Set Earrings | Helix Piercing | Multiple Piercing | Circle Sets gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 12:25:04', NULL, NULL),
(10, 'Ear Climber with Open Hoop', 'Ear climbers are an exciting new field for jewelers, but what many lack is the eye-catching drop at the earlobe of a traditional earring. Combining an ear climber with a simple, elegant hoop in one long, continuous threader design is the unique look you\'ve been longing for. In 14k Gold Fill, Rose Gold Filled or brilliant Argentium Silver. \r\n\r\nLength: 1 1/4 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 95, NULL, 'Ear Climber with Open Hoop Earrings | Ear Climber Threader Drop Hoop Circle | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 12:25:04', NULL, NULL),
(11, 'Offset Circle', 'These geometric delicate circle threader earrings are elegant and very versatile! Perfect for dressing up an everyday look or toning down a busy outfit.  In 14k Gold Fill, Rose Gold Filled or Argentium Silver.\r\n\r\nLength: 2 1/4 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 210, 1, 'Open Hoop Geometric Threader with Double Circle | Elegant Open Hoop Earrings | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 12:30:10', NULL, NULL),
(12, 'Double Helix', 'Delicate and Simple with a corkscrew twist, our Minimal take on the classic Double Helix gives an intellectual twist to fabulous earrings. In 14k Gold Fill or brilliant Argentium Silver.\r\n\r\nLength: 2 3/4 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 200, 1, 'Gold Spiral Earrings | Twist Corkscrew Double Helix Earrings | Geometric Wire | Everyday Science Earrings | 14K Gold Filled Argentium Silver gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 12:30:10', NULL, NULL),
(13, 'Fibonacci Hoops', 'Delicate long earrings curled in a fibonacci spiral with a subtle pearl dangling from the heart of the spiral.\r\n\r\nOur signature, Iris Jewelers original earring. The fibonacci spiral, or golden ratio, is an elegant spiral appearing throughout mathematics, architecture, and nature. It\'s seen in the curve of an ocean wave, an unfurling fern, the spiral of seashells and even our milky way galaxy. This perfect spiraling form adds a feminine, intellectual touch to what may first appear to be simple hoop earrings. In 14k Gold Fill, Rose Gold Filled or Argentium Silver.\r\n\r\nLength: 3 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 178, NULL, 'Minimal Spiral Earrings | Fibonacci Spiral Open Hoop | Golden ratio long hoop earrings | Minimal Open Hoop Spiral Earrings gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:26:47', NULL, NULL),
(14, 'G Threader Large', 'Hoop earrings are a wardrobe staple and make you feel instantly polished and put together. In 14k Gold Fill or brilliant Argentium Silver. With a modern twist in this geometric design, this thin and lightweight open hoop won\'t weigh your ears down yet is sturdy enough for years to come.\r\n\r\nLength: 2 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings.\r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 200, 1, 'Minimal Large Open Hoops with Bar Line | Elegant Open Hoop Threader Earrings | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:26:47', NULL, NULL),
(15, 'G Hoop Threader', 'Thin, Medium Hoop Earrings with a Modern Design, these are lightweight, comfortable, and easily transition from day to night and outfit to outfit seamlessly. In 14k Gold Fill, Rose Gold Filled or brilliant Argentium Silver. Truly a girl\'s best friend and wardrobe staple.\r\n\r\nLength: 1 1/4 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 110, 1, 'Minimal Open Hoop Threader with Bar Line | Elegant Open Hoop Earrings | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:29:44', NULL, NULL),
(16, 'Half Moon', 'These minimalist moon earrings are ultra lightweight, making them perfect for everyday wear.  Simple Earrings in 14k Gold Filled, 14k Rose Gold Filled, Copper or Argentium Silver. Well made, timeless, easy to wear hoops! \r\n\r\nSold as a pair of two earrings.\r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 80, 1, 'Half Moon Open Hoop Earrings | Half Circle Hoops | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:29:44', NULL, NULL),
(17, 'Horseshoe Threader', 'Minimalistic open hoop earrings. Delicate, yet strong with a modern twist that will pair easily with any outfit. Can\'t decide on a stud, a hoop or a dangle? Solve your dilemma with the simple arc earrings. They\'re your perfect everyday go-to pair. In 14k Gold Fill, Rose Gold Filled or brilliant Argentium Silver. \r\n\r\nArc earrings are not purely a hoop, a threader, a drop, or a dangle. Instead, they unify all these styles into one ultra minimal silhouette. \r\n\r\nLength: 3/4 inch from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 60, 1, 'Horseshoe Earrings | Tiny Minimalist Gold Arc | Silver Arc | Wishbone Earrings | Minimal Curved Earring | 14K Gold Filled Argentium Silver gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:31:27', NULL, NULL),
(18, 'Infinity Stud', 'Minimal Infinity Symbol stud earrings. Simple Earrings in 14k Gold Filled, 14k Rose Gold Filled, Copper or Argentium Silver. Well made, timeless, easy to wear simple studs! They look perfectly understated as a primary earring or worn paired with other earrings.  \r\n\r\nSold as a pair of two earrings with earrings backs. Square ear jacket sold separately here (https://www.etsy.com/listing/661150930/square-ear-jacket-earrings-geometric?ref=shop_home_active_2) and teardrop ear jacket earrings sold separately here (https://www.etsy.com/listing/661161144/teardrop-circle-ear-jacket-earrings?ref=shop_home_active_1).\r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 50, 1, 'Infinity Earrings | Infinity Stud Earrings | Bridesmaid Earrings | 14K Gold Filled Argentium Silver Minimal Nickle Free', '2019-12-03 13:31:27', NULL, NULL),
(19, 'Heart Stud', 'Minimalist and simple, this heart shaped earring is perfect for wearing every day. It has a slight asymmetry, with a shape that follows the curve of your ear in a fun, yet elegant way. \r\n\r\nPictured in our bright, Argentium silver, this earring also comes in 14k Gold Filled, 14k Rose Gold, or pure copper. \r\n\r\nLength: 1/2 inch from top of heart to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 65, NULL, 'Large Open Heart Stud Earring | Solid Argentium Silver 14k Gold Filled Asymmetrical Heart Earrings | Minimalist Heart Earrings gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:38:36', NULL, NULL),
(20, 'Leaf', 'A natural twist on elegant minimalism. \r\n\r\nChic, minimal gold earrings in a delicate leaf shape.\r\n\r\nThis pair of exquisite earrings features a sleek line of gold or bright argentium silver in a minimal leaf design. The contemporary earrings offer a modern, delicate curvature for a unique and feminine touch. In 14k Gold Fill, Rose Gold Filled or Argentium Silver.\r\n\r\nLength: 2 1/4 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 155, 1, 'Minimal Threader Leaf Earrings | Open Hoop Leaf Botanical Earrings | Organic Design | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:38:36', NULL, NULL),
(21, 'Square Threader', 'Our classic, hammered square hoop earrings. Simple Earrings in 14k Gold Filled, 14k Rose Gold Filled, Copper or Argentium Silver. \r\n\r\nSold as a pair of two earrings.\r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.\r\n\r\nPackaging is also made to order, and made to fit the individual jewelry piece. The geometric design will be consistent with the packaging pictured, but the size may be adjusted to fit the piece purchased. This makes a great gift box and travel container for your jewelry. Each box is 3d printed using PLA, a biodegradable plastic derived from plant detritus. ', 105, 1, 'Square Open Hoop Earrings | Square Threader Hoops | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:41:52', NULL, NULL),
(22, 'Square Ear Jacket', 'A stunning ear jacket that gives a unique look of depth and geometric character, while remaining minimal and understated enough to wear everyday. These earrings are all one piece, made from delicately threaded ear wire that is comfortable enough to completely forget you\'re wearing them, while maintaining the strength needed to keep it\'s gorgeous shape. In 14k Gold Fill, Rose Gold Filled or Argentium Silver.\r\n\r\nInfinity Stud shown in pictures is not included.\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 110, 1, 'Square Ear Jacket Earrings | Geometric Threader Minimal Stacked Diamond | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:41:52', NULL, NULL),
(23, 'Diamond with Bar Drop', 'Minimal square ear jacket with delicate bar drop. Simple Earrings in 14k Gold Filled, 14k Rose Gold Filled, Copper or Argentium Silver. These earrings are dainty, light and delicate. \r\n\r\nSold as a pair of two earrings.\r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 180, 1, 'Geometric Square with Long Bar Drop | Elegant Threader Earrings | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:45:01', NULL, NULL),
(24, 'Teardrop Ear Jacket', 'A delicate teardrop shaped ear jacket that gives a unique look of depth and geometric character, while remaining minimal and understated enough to wear everyday. These earrings are all one piece, made from delicately threaded ear wire that is comfortable enough to completely forget you\'re wearing them, while maintaining the strength needed to keep it\'s gorgeous shape. In 14k Gold Fill, Rose Gold Filled or Argentium Silver.\r\n\r\nInfinity Stud shown in pictures is not included.\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 180, 1, 'Teardrop Circle Ear Jacket Earrings | Geometric Double Sided Minimal Stacked Threader | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:45:01', NULL, NULL),
(25, 'Triangle with Bar Drop', 'These triangle ear jacket earrings are a lovely minimalist design with geometric and architectural influence. The bar drop adds a layer of interest to what may at first appear to be a simple triangle stud. In 14k Gold Fill, Rose Gold Filled or Argentium Silver.\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 130, 1, 'Large Triangle Ear Jacket Earrings | Geometric Threader Minimal | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:47:29', NULL, NULL),
(26, 'Triangle Stud', 'Simple and Minimal design, this Triangle Stud is perfect for Everyday wear. Offered In 14k Gold Fill or Argentium Silver, this is a great set for a great earring.\r\n\r\nLength: 1/2 inch from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 55, 1, 'Open Triangle Stud Geometric Minimal Design |  Small Triangle Hoops | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:47:29', NULL, NULL),
(27, 'Small Triangle with Bar Drop', 'These triangle ear jacket earrings are a lovely minimalist design with geometric and architectural influence. The bar drop adds a layer of interest to what may at first appear to be a simple triangle stud. In 14k Gold Fill, Rose Gold Filled or Argentium Silver.\r\n\r\nLength: 2 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 95, 1, 'Triangle Ear Jacket with Long Bar Threader Earrings | Geometric Threader Bar Drop | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:49:15', NULL, NULL),
(28, 'Triangle Open Hoops', 'Delicate Modern Open Hoops in a Bold Triangle shape. \r\n\r\nThis pair of large geometric triangles gives a modern twist to the classic hoop earrings. Long and feminine, the sheen of gold or bright argentium silver will add a light, chic touch to any look. In 14k Gold Fill, Rose Gold Filled or Argentium Silver.\r\n\r\nLength: 2 1/4 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings. \r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 140, 1, 'Minimal Triangle Hoops | Large Triangle Open Hoop | Long open hoop earrings | 14K Gold Filled Argentium Silver Minimal Nickle Free gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2019-12-03 13:50:49', NULL, NULL),
(29, 'Triangle Narrow Hoop', 'This long delicate threader in a geometric triangle shape is simple, modern, and perfect for light weight, everyday wear. In 14k Gold Fill, Rose Gold Filled or Argentium Silver.\r\n\r\nLength: 2 1/4 inches from piercing to lowest point\r\n\r\nSold as a pair of two earrings.\r\n\r\nYour jewelry is made to order, so may differ in minor ways from the piece pictured.', 140, 1, 'gold earrings, 14k Gold Filled earrings, 14k Gold Fill earrings, rose gold earrings, rose Gold Fill earrings, argentium earrings, argentium silver earrings, minimal earrings, modern earrings, elegant earrings, minimalist earrings, organic hoops, threader earrings, organic shape, natural shape, chic earrings, nickel free', '2020-01-09 00:00:00', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `materials`
--

CREATE TABLE `materials` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `cost_per_foot` decimal(6,4) NOT NULL,
  `cost_per_mm` decimal(10,8) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `materials`
--

INSERT INTO `materials` (`id`, `name`, `description`, `cost_per_foot`, `cost_per_mm`) VALUES
(1, 'Gold Filled', 'Our Gold Filled jewelry is 14k gold, pressure bonded to a core material for strength and durability with a luminous shine. Gold Fill is not at all like gold plating. Gold Fill contains 100 times more gold than gold plated components and is very durable and tarnish resistant. It is a beautiful alternative to solid gold, and can last a lifetime with proper care.    ', '2.2800', '0.00748031'),
(2, 'Rose Gold Filled', 'Like gold fill, our Rose Gold Filled jewelry is 14k gold, pressure bonded to a core material for strength and durability with a luminous shine. Gold Fill is not at all like gold plating. Gold Fill contains 100 times more gold than gold plated components and is very durable and tarnish resistant. It is a beautiful alternative to solid gold, and can last a lifetime with proper care.    ', '2.2800', '0.00748031'),
(3, 'Argentium Silver', 'Argentium silver is made with germanium, instead of using a high copper or nickel content like sterling silver, which leads most silver to tarnish. Argentium Silver presents a bright white color that is closer to white gold or fine silver than sterling, and will keep on shining due to its persistent tarnish resistance. Argentium Silver is hypoallergenic for most people and is low maintenance.  If you have ever had to polish sterling silver, you can appreciate this fact.\r\n\r\nAll our argentium is made from recycled silver and its sources are guaranteed by Argentium International Ltd. It is certified that Argentium is produced using only reclaimed silver. Argentium alloys do not contain nickel.     ', '1.2000', '0.00393701'),
(4, 'Copper', 'Our copper material is 100% pure copper, with no additives or alloys. \r\n\r\nCopper is one of the oldest known materials used in jewelry, going back 13,000 years. With it\'s warm earthy tone and extreme durability, it\'s clear why copper is one of our favorite metals. One thing that turns people off of copper is that copper can sometimes turn your skin green. This can happen as the metal reacts to the acidity of your skin and it absorbs copper chelates, making your skin look green. The good news is that green copper stains are not permanent and should easily wash off with soap and water. Some people worry that wearing copper jewelry can lead to copper toxicity, but this is not possible as copper toxicity only occurs by ingesting copper. Wearing copper jewelry is not known to be damaging in any way. Copper as a metal is antimicrobial and antifungal, and is not harmful to our skin.', '0.0600', '0.00019685');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `buyer_name` varchar(255) NOT NULL,
  `buyer_address` varchar(255) NOT NULL,
  `ship_by` datetime NOT NULL,
  `ordered_on` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `jewelry_id` int(11) NOT NULL,
  `sale_price` int(11) NOT NULL,
  `material_id` int(11) NOT NULL,
  `created_on` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `images`
--
ALTER TABLE `images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jewelry`
--
ALTER TABLE `jewelry`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `materials`
--
ALTER TABLE `materials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `images`
--
ALTER TABLE `images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `jewelry`
--
ALTER TABLE `jewelry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `materials`
--
ALTER TABLE `materials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
