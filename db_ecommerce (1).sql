-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jan 22, 2026 at 04:21 PM
-- Server version: 5.7.39
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_ecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `product_items`
--

CREATE TABLE `product_items` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `price` decimal(15,2) NOT NULL,
  `promo` decimal(15,2) NOT NULL,
  `description` text NOT NULL,
  `images` text NOT NULL,
  `stock` int(11) NOT NULL,
  `vendors` varchar(100) NOT NULL,
  `category` enum('electronic','baju pria','baju wanita','sepatu pria','sepatu wanita') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `product_items`
--

INSERT INTO `product_items` (`id`, `name`, `price`, `promo`, `description`, `images`, `stock`, `vendors`, `category`) VALUES
(1, 'Midea Mesin Cuci Front Loading Kapasitas 7,5 kg Model MF100W75', '5599000.00', '28790000.00', 'Spesifikasi\r\n- Series: MF-100\r\n- Kapasitas: 7,5 kg\r\n- Dimensi produk: 595 x 440 x 850mm\r\n- Motor Type: Universal\r\n- Key feature: Lunar Dial, Touch Buttons, Hygiene 90\'C, PreWash, Quick Wash 15\'\r\n- Non Inverter\r\n- Power: 200W - 2050W', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/5a54a20979324733afd6fe7108bd4672~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768432192&x-signature=mPpSfv6%2FeEIVTxTLB%2BW4B%2FWl0IE%3D&x-signature-webp=ELrSVmAQIUhr0kOMURVQo%2Fzhyv8%3D', 15, 'Midea Electronics Indonesia', 'electronic'),
(2, 'Simplus Vacuum Cleaner Kabel 14000Pa Vakum Genggam Perlengkapan Rumah Tangga Daya Rendah XCQH002', '397999.00', '199000.00', 'KEUNTUNGAN PRODUK\r\nWarna putih bersih, bentuk sederhana\r\n1.1kg, terasa ringan di tangan, dapat membersihkan seluruh rumah dengan satu tangan\r\nDaya hisap besar 14000Pa\r\nDesain hemat energi 400Watt, tidak mengkonsumsi banyak daya\r\nPembersihan mendalam yang kuat, ucapkan selamat tinggal pada bulu hewan peliharaan\r\nBeberapa jenis kepala sikat untuk membersihkan rumah, cocok untuk berbagai permasalahan\r\nKabel 4 meter untuk memenuhi kebutuhan rumah yang besar\r\nSistem filter multi-bersih HEPA\r\n\r\nSPESIFIKASI PRODUK\r\nDaya mesin: 400W\r\nKekuatan daya hisap 14000PA\r\nKabel : 4 meter', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/9c7278d53fe343049b8a7e511e84545d~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768434679&x-signature=rX6G2nygtbrLcb5cy5y3mA0cpAM%3D&x-signature-webp=wnxgchWHzeeO8e62NoaiKLRUPJo%3D', 233, 'Simplus', 'electronic'),
(3, 'MASPION SETRIKA HA110 / HA 110 / HA-110 (350W) GARANSI RESMI', '299130.00', '126800.00', 'SPESIFIKASI:\r\n\r\nMaspion HA-110 Setrika Listrik merupakan setrika yang dilengkapi dengan proteksi ganda yaitu thermostat dan thermofuse sehingga pengaturan panas pada setrika dapat dilakukan dengan mudah dan aman. Setrika listrik ini di desain dengan gagang yang cukup nyaman untuk di genggam serta memiliki ujung yang lancing sehingga memudahkan untuk menjangkau sudut-sudut pakaian yang sulit.\r\n\r\nSetrika Anti Lengket\r\nSetrika Maspion HA-110 memiliki lapisan yang anti lengket sekaligus membuat suhu panas dapat merata dengan cepat sehingga menyetrika menjadi lebih gampang dan makin cepat rapi. Tak ada lagi keluhan bahan pakaian menempel pada alas setrika.\r\n\r\nKontrol Temperatur & Thermofuse\r\nBerbeda bahan pakaian berbeda pula perlakuan nya dalam mencuci ataupun menyetrika. Untuk itu Maspion HA-110 di lengkapi dengan pengatur suhu yang dapat di sesuaikan dengan panas untuk bahan pakaian yang akan di gosok. Karena perlakuan yang tepat pada bahan pakaian akan membuat pakaian lebih awet dan terjaga kualitasnya. Selain itu terdapat system proteksi ganda seperti thermostat & thermofuse yang berfungsi untuk melindungi perangkat dari over heat / terlalu panas.', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/img/VqbcmM/2022/7/25/27462630-cf1a-4bb3-a4f7-3d25528022bd.jpg~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768434741&x-signature=DvJ3ZxMSxWQktwPrjfNUfZg7kjE%3D&x-signature-webp=z%2Fuigdc8avjGsbU5w1HxGSoFgRM%3D', 28, 'MEGAH JAYA ELEKTRONIK', 'electronic'),
(4, 'Denpoo Oven Toaster Pemanggang Roti Elektrik DT 125 D', '339000.00', '304000.00', 'Spesifikasi :\r\nElegance Design with Stainless steel body\r\n2-slice short toaster\r\nFull function of Defrost, Reheat and Cancel setting with light indicator\r\nAdjustable browning control, 7 levels\r\nCable storage\r\nRemovable crumb tray for easy cleaning\r\nPower 220V / 50Hz / 500W', 'https://p19-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/890379e435f04ff0913c784cc61b3246~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768434807&x-signature=XBNa83nnGS2SqFyC8%2FcyolRue3M%3D&x-signature-webp=%2BprncQKmmiMLpFBtrkDLbYCnuCY%3D', 582, 'Denpooofficialshop', 'electronic'),
(5, 'Maspion Rice Cooker Magic Com 1.8 Liter MRJ-1838', '517900.00', '492000.00', 'Specification :\r\n- Capacity : 1.8 L\r\n- Pan : Non-stick Coating\r\n- Body : Plate\r\n- Function : Rice Cooker, Warmer, Steamer\r\n- Wattage : 395 W\r\n- Voltage : 220 V ~ 50 Hz\r\n- Inner Box : 305 x 305 x 283 mm\r\n- Outer Box (4 pcs) : 620 x 620 x 293 mm\r\n- Product Weight : 3,1 kg\r\n- Product Dimension : 300 x T.245 mm', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/img/VqbcmM/2023/1/3/69ac06f9-0ff8-43db-95e5-9a295967adf6.jpg~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768434852&x-signature=KhoiCkJkppxAFYO1U7i9YIeSVKQ%3D&x-signature-webp=OdxpMs5B1LRqpeteqNsSIAUnEG8%3D', 7, 'Maspion Official Store', 'electronic'),
(6, 'Philips Mixer Kitchen Machine HR7922/90 - Kapasitas 5L Mixer Philips Chopper Mixer', '2409000.00', '1894000.00', 'Philips Kitchen Machine HR7922/90 adalah sebuah mesin pengolah makanan serbaguna yang dirancang untuk membantu kegiatan memasak di dapur dengan mudah dan efektif. Dengan kapasitas besar hingga 5 liter, mesin ini cocok untuk mengolah adonan kue, roti, atau makanan lain dalam jumlah banyak.\r\nDitenagai oleh motor berkekuatan 800 watt, Philips Kitchen Machine HR7922/90 mampu mengolah bahan makanan dengan cepat dan efisien. Dilengkapi dengan fitur kecepatan variabel yang dapat diatur sesuai dengan kebutuhan pengguna, mesin ini dapat menyesuaikan kecepatan pemrosesan bahan makanan mulai dari yang lembut hingga yang keras.\r\nPhilips Kitchen Machine HR7922/90 dilengkapi dengan berbagai jenis aksesori yang dapat digunakan untuk memudahkan kegiatan memasak. Termasuk di antaranya adalah pengocok telur, pengaduk kue, pengaduk spiral, dan penggiling daging. Selain itu, mesin ini juga dilengkapi dengan pengaman keamanan yang terletak di bagian atas mesin, sehingga mesin dapat digunakan dengan aman.\r\nDalam hal perawatan, Philips Kitchen Machine HR7922/90 mudah dibersihkan dengan aksesori yang dapat dilepas dan dicuci dengan mudah. Mesin ini juga dilengkapi dengan lampu indikator yang menunjukkan apabila aksesori telah terpasang dengan benar dan mesin siap digunakan.\r\nSecara keseluruhan, Philips Kitchen Machine HR7922/90 adalah sebuah mesin pengolah makanan yang sangat bermanfaat untuk memudahkan kegiatan memasak di dapur. Dengan kapasitas besar, berbagai aksesori, dan pengatur kecepatan yang fleksibel, mesin ini cocok untuk digunakan oleh ibu rumah tangga atau para koki yang ingin memasak dengan mudah dan efisien.\r\nKeunggulan:\r\n- 800 W yang kuat\r\n- Mangkuk bahan baja antikarat 5 L\r\n- 4 Aksesori\r\n- 12 kecepatan', 'https://loremflickr.com/500/500/electronics,gadget?lock=6', 527, 'Philips Home Appliances', 'electronic'),
(7, 'Kaos Lengan Panjang Indonesia Vintage Motor Biker Brotherhood Vol.6', '163000.00', '0.00', 'Material : 100% cotton ring spun preshrunk.\r\nCotton 24 S (180g/m2)\r\nSingle needle 2.2 cm collar.\r\nTaped neck and shoulders.\r\nBuilt Up - Tubular construction.\r\n\r\nUnisex T-Shirt\r\nAsian Fit\r\n**Size Chart **\r\n\r\nLebar(width) cm x Tinggi ( height) cm\r\n\r\nS : 47 x67 cm\r\nM : 50 x 70 cm\r\nL : 53 x 73 cm\r\nXL : 56 X 75 cm\r\nXXL : 59 x 77 cm\r\nTolerance = +/- 1-2 cm', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/img/VqbcmM/2024/2/29/b723a083-986e-496f-9b16-522ca5e9e744.jpg~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768434990&x-signature=1oy5UuDh%2Bajrx60zq4Rzd%2FTgu1M%3D&x-signature-webp=GqcLVgesBeyB%2BU30ndmZ4wEkqpc%3D', 22, 'The Don and Baron Co.', 'baju pria'),
(8, 'KOZE Cottonaire Midweight Premium Comfort 24S White - Baju Kaos Polos Oblong Katun Regular Fit Pendek Pria 100% Cotton Combed - S', '150000.00', '60000.00', 'Detail Ukuran:\r\n• S: Chest: 45cm | Length: 66cm\r\n• M: Chest: 48cm | Length: 69cm\r\n• L: Chest: 451cm | Length: 72cm\r\n• XL: Chest: 54cm | Length: 75cm\r\n• XXL: Chest: 57cm | Length: 78cm\r\n• XXXL: Chest: 65cm | Length: 80cm', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/ff4f0efd44b1496c9dcc72c5174a3d0d~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768435159&x-signature=LWdUjeYQqtC5hofydxOSLRPXU1o%3D&x-signature-webp=rjhz%2FrSYVDbX2m4SdVLbikFGJOU%3D', 72, 'koze shop', 'baju pria'),
(9, 'FOD Kaos Pria Regular Rivia Dark Green 12043F4DN', '199900.00', '175000.00', 'Details:\r\n- 100% cotton combed 20s.\r\n- Round neck.\r\n- Short sleeves.\r\n- Straight hem.\r\n\r\nSize Chart:\r\n- Size S : Lebar Dada 52 cm | Panjang 70 cm | Lengan 22 cm\r\n- Size M : Lebar Dada 54 cm | Panjang 72 cm | Lengan 23 cm\r\n- Size L : Lebar Dada 56 cm | Panjang 74 cm | Lengan 24 cm\r\n- Size XL : Lebar Dada 58cm | Panjang 75 cm | Lengan 25 cm', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/05a2efa2f3014af0983f391122fc9a1c~tplv-aphluv4xwc-resize-jpeg:1600:0.jpeg?lk3s=0ccea506&x-expires=1768435278&x-signature=LP%2FwfLmELvXqT6hfJeRigAABPVk%3D&x-signature-webp=P%2F7rO6Wl6xzmAKPoE6ex3S80yEg%3D', 3, '\r\nFOD.', 'baju pria'),
(10, 'AVTECH - T-Shirt Kaos Pria Wanita Lengan Pendek Outdoor Casual Harian Cotton Combed - MOUNTAINS EXPEDITION', '149000.00', '99000.00', 'Fitur & Teknologi :\r\n- Premium Cotton Combed 24s Bahan halus, adem, ringan, dan menyerap keringat dengan baik. Cocok dipakai harian maupun aktivitas outdoor.\r\n- Breathable Fabric Kain berpori sehingga sirkulasi udara lancar, nyaman dipakai lama tanpa gerah.\r\n- UV Protection Memberikan perlindungan ekstra dari paparan sinar matahari saat beraktivitas di luar ruangan.\r\n- Regular Cutting Potongan nyaman dan pas di badan, mendukung gerakan lebih bebas.\r\n- Short Sleeve Design Simpel, praktis, fleksibel dipakai hiking, traveling, hingga casual harian.\r\n\r\n\r\nDurable Printing Technology:\r\n- Depan: Sablon plastiso logo AVTECH yang tajam & tahan lama.\r\n- Belakang: Desain sablon High Density yang menonjol, menambah kesan eksklusif & kuat.\r\n\r\n\r\nFungsi & Kegunaan :\r\n- Outdoor Adventure Dirancang khusus untuk mendukung aktivitas pendakian, hiking, dan traveling.\r\n- Casual & Urban Wear Desain modern yang tetap stylish digunakan di keseharian kota.\r\n- Comfort for All Day Kain ringan dan lembut, membuat nyaman dipakai seharian penuh.\r\n- Adventure Spirit Desain grafis yang memberikan semangat petualangan dan ekspresi jiwa explorer.\r\n\r\n\r\nSize Chart (Lebar x Tinggi)\r\n- M : 49 cm x 72 cm\r\n- L : 52 cm x 75 cm\r\n- XL : 54 cm x 77 cm\r\n- XXL : 56 cm x 77 cm', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/8873c354975346b68f982a98ca589736~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768435324&x-signature=04z3H%2BkPdPCNGOKPvDA4bqiM69o%3D&x-signature-webp=Uc7qZ2dobl7ZOZujY03VR0uKbG4%3D', 25, 'Avtech Adventure Technology', 'baju pria'),
(11, 'KAOS POLOS PREMIUM COTTON COMBED 24S REGULER FIT UNISEX T-SHIRT ONECK PRIA WANITA LENGAN PENDEK - BLACK/HITAM & WHITE/PUTIH', '38000.00', '36860.00', 'Detail Kaos :\r\n-Model: Oneck Short Sleeve\r\n-Pola: Reguler Fit (standar Uniql*)\r\n-Gender: Unisex\r\n-Detail ukuran kaos cek: Foto Produk\r\n-Jahitan standar brand cek: Foto Produk\r\n\r\n-Kaos dibungkus plastik opp\r\n-Label size ada, Polos tanpa logo brand\r\n\r\nDetail Kain :\r\n-Fabric: 100% Cotton Combed 24s\r\n-Gramasi: 180-190 gr/m2\r\n** 90% other sellers use 170-180 gr/m2\r\n-Handfeel: Supersoft\r\n-Shrinkage: ±4%\r\n-Pigment: Reaktif\r\n-RIB: 1x1 100% Cotton Combed 24s', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/0dcf7bf78ae94d3c840988cffebc550e~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768435373&x-signature=oypKi6cdot0njP%2BxWce7%2BObtKms%3D&x-signature-webp=2UB6GIOpSz%2FRaj%2F1fjpyILQ0mdg%3D', 9999, 'PT NET PERSADA INDONESIA', 'baju pria'),
(12, 'HANESA FASHION kaos Paket 6 PCS Kaos Polos 24s 200gsm Soft Handfeel COD free ongkir', '200000.00', '100000.00', 'Ukuran Tersedia:\r\nM: Lingkar Dada 94 cm, Panjang 64 cm\r\nL: Lingkar Dada 100 cm, Panjang 66 cm\r\nXL: Lingkar Dada 105 cm, Panjang 68 cm\r\nXXL: Lingkar Dada 110 cm, Panjang 72 cm\r\n\r\nManfaat:\r\nTampil Stylish: Padukan dengan jeans atau celana pendek untuk penampilan kasual yang chic.\r\nMenyebarkan Energi Positif: Pesan yang tertera di kaos ini akan menjadi pengingat bagi Anda dan orang-orang di sekitar untuk selalu berpikir positif.\r\nGaransi Aftersales: Kami percaya pada kualitas produk kami. Jika Anda tidak puas dengan pembelian Anda, kami menawarkan garansi aftersales yang mencakup pengembalian atau penukaran barang dalam waktu sesuai kebijakan  platform hari setelah pembelian.', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/2533d5b1f9674cd7ae41819f2205a6de~tplv-aphluv4xwc-resize-jpeg:1600:0.jpeg?lk3s=0ccea506&x-expires=1768435430&x-signature=5sVsIcOnrA3r8hUjBLiPGtubNRc%3D&x-signature-webp=2lGMRnuPIvKt4In51TWiCH0feis%3D', 8955, 'Hanesa fashion', 'baju pria'),
(13, 'SISTER\'S Dress - Pakaian Wanita Katun Full Brukat Y9405 (ZE) - Pink, M (T2)', '9050000.00', '0.00', 'Dress dari SISTER\'S\r\nBahan : Katun Premium yang Halus dan Nyaman\r\nWarna : Sesuai Gambar\r\n\r\n\r\nModel Memakai Size M (T2)\r\nSz 2 - Lingkar Dada 92cm/Pinggang 82cm/Panjang 105cm\r\nSz 3 - Lingkar Dada 96cm/Pinggang 88cm/Panjang 108cm\r\nSz 4 - Lingkar Dada 104cm/Pinggang 94cm/Panjang 109cm\r\nSz 5 - Lingkar Dada 108cm/Pinggang 98cm/Panjang 110cm\r\nSz 6 - Lingkar Dada 112cm/Pinggang 102cm/Panjang 110cm\r\nSz 7 - Lingkar Dada 122cm/Pinggang 110cm/Panjang 111cm\r\nSz 8 - Lingkar Dada 124cm/Pinggang 114cm/Panjang 112cm', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/a73ed76937a74636bcf45ffa57e0f900~tplv-aphluv4xwc-resize-jpeg:1600:0.jpeg?lk3s=0ccea506&x-expires=1768435518&x-signature=ggcffw2XLdTVywE3Ythvg7Mkpbo%3D&x-signature-webp=NoZPEtTYXemhP5%2B1E8vbumx99gs%3D', 1, 'Sisters Fashion Group', 'baju wanita'),
(14, 'SISTER\'S - Atasan Katun Kombi Kaos Y8579 (ZE)', '489000.00', '0.00', 'Atasan dari SISTER\'S\r\nBahan : Katun Kombi Kaos Premium yang Halus dan Nyaman\r\nWarna : Sesuai Gambar\r\n\r\nModel Memakai Size M (T2)\r\nSize Chart ada di gambar paling terakhir yaa silahkan di swipe', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/img/VqbcmM/2025/1/18/4ceb0011-6510-419c-af56-4bdbb2de2b86.jpg~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768435629&x-signature=OdXuuUeHab7QbMEf%2BOeqzmXS%2Fps%3D&x-signature-webp=JtRZ43C3zCN%2FmfwZABQJbLoWRYA%3D', 1, 'Sisters Fashion Group', 'baju wanita'),
(15, 'HIA Everywear Nazafarin Oversized Top Wanita Bahan Dry-Fit Warna Navy ', '299000.00', '177000.00', 'DESCRIPTION\r\nNazafarin Top\r\nNazafarin Top merupakan atasan dengan dua kombinasi material, berlengan pajang yang menutupi panggul dengan cutting yang memudahkan Anda untuk bergerak bebas. Sehingga olahraga Anda menjadi lebih aman, nyaman, stylish dan tetap cantik.\r\n\r\nSIZE CHART\r\n- Nazafarin M\r\n½ Lingkar Dada : 66cm\r\nTinggi Rib Leher: 6,5 cm\r\nPanjang Bahu: 69 cm\r\nPanjang Tangan: 41 cm\r\nPanjang Baju Depan: 71 cm\r\nPanjang Baju Belakang: 79 cm\r\n(cocok untuk max BB 60 kg dan TB 170 cm)\r\n\r\n- Nazafarin XL\r\n½ Lingkar Dada : 70cm\r\nTinggi Rib Leher: 6,5 cm\r\nPanjang Bahu: 74 cm\r\nPanjang Tangan: 41 cm\r\nPanjang Baju Depan: 75 cm\r\nPanjang Baju Belakang: 87 cm\r\n(cocok untuk max BB 70 kg dan TB 170 cm)', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/img/VqbcmM/2024/7/19/3ea7fc79-6971-4eda-8f78-76bee2bd5f8f.jpg~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768435679&x-signature=dDqYzEokDtUwyXd6XP%2FivLk6ArY%3D&x-signature-webp=X0lnis4HHtPsCcgvKs4JVC6vbWE%3D', 63, 'HIA EveryWear', 'baju wanita'),
(16, 'Peternation kemeja flanel wanita wool panjang pink grey oversized Casual Atasan Baju Tangan Motif - Satu ukuran', '214500.00', '0.00', 'Bahan: Flannel\r\nUkuran: One size\r\n\r\nTinggi badan model 168 cm\r\nBerat badan model 55 kg\r\n\r\nSize Guide:\r\nLingkar Dada 136 cm (drop shoulder)\r\nPanjang badan depan 66 cm\r\nPanjang badan belakang 69 cm\r\n\r\nElegantly\r\nModest\r\nStylishly\r\nFashionable', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/img/VqbcmM/2024/1/11/c38364f0-8d41-43cc-b7fd-7628b363c4d8.jpg~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768435735&x-signature=MXPulN4JgsNfENao7hKNjspGyDA%3D&x-signature-webp=3rFQZqohu3yl8rl1Eb4EnVn7hXs%3D', 100, 'PETERNATION', 'baju wanita'),
(17, 'Blouse/Baju/Kemeja/Atasan Wanita Terbaru 2024 Kekinian Kancing Tangan Panjang Mewah Elegan Lembut Shakila Formal Nyaman ', '80000.00', '59899.00', 'Blus/atasan wanita formal dan elegan ini dibuat dengan bahan Shakila yang halus dan lembut, sehingga memberikan kenyamanan saat digunakan dan membuat penggunanya terlihat lebih anggun dan elegan. Blus/atasan ini cocok digunakan dalam setiap acara formal, sehingga penggunanya akan terlihat lebih profesional dan percaya diri.\r\n\r\nBlus/atasan ini memiliki jahitan yang rapi, sehingga membuatnya terlihat lebih rapi dan tahan lama. Blus/atasan ini tersedia dalam tiga ukuran yang berbeda, yaitu M, L, dan XL. Ukuran M memiliki lingkar dada sebesar 100cm dan panjang baju sebesar 65cm, ukuran L memiliki lingkar dada sebesar 110cm dan panjang baju sebesar 65cm, dan ukuran XL memiliki lingkar dada sebesar 115cm dan panjang baju sebesar 65cm.\r\n\r\nDengan blus/atasan ini, penggunanya akan terlihat lebih anggun dan elegan dalam setiap acara formal. Bahan Shakila yang halus dan lembut memberikan kenyamanan saat digunakan, sehingga penggunanya dapat merasa nyaman sepanjang hari. Jahitan yang rapi pada blus/atasan ini membuatnya terlihat lebih rapi dan tahan lama, sehingga penggunanya dapat menggunakannya dalam waktu yang lama. Blus/atasan ini tersedia dalam tiga ukuran yang berbeda, sehingga penggunanya dapat memilih ukuran yang sesuai dengan tubuh mereka.\r\n', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/36ec02ca1f644889a2c3eb781eca5f27~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768435818&x-signature=qpxV%2FW1cugrrTb3lgnXowWDLUiw%3D&x-signature-webp=mony%2Fq3jRSF6d9xQI0WN2OGuhCY%3D', 130, 'Rumah Jelita_NEW', 'baju wanita'),
(18, 'Briony Shirt with Faux Pearl Button Dobby Tenun Batik / Kemeja Kancing Mutiara Sekouwit in Silver', '329000.00', '0.00', 'Briony Shirt with Faux Pearl Button Dobby Tenun Batik / Kemeja Kancing Mutiara Sekouwit\r\n-Loose fitted mid length sleeves button down shirt with faux pearl detail buttons.\r\n-Made from Dobby Tenun Batik with underlining (tricot) material.\r\nSize:\r\n-Bust / lingkar dada 116 cm\r\n-Armhole / lingkar ketiak 60 cm\r\n-Shoulder / pundak 38 cm.\r\n-Length / panjang 60 cm.\r\n-Sleeve length / panjang tangan 42 cm.\r\nCare Instructions :\r\nDry clean only.\r\nDisclaimer:\r\n1. Batik Dobby is made from a manual coloring process that makes some parts of the cloth has stain marks\r\n2. Product color may slightly vary due to photographic lighting sources or your monitor settings.', 'https://p16-images-common-sign-sg.tokopedia-static.net/tos-maliva-i-o3syd03w52-us/2d79b30a6c1f488395cbc36ced44f139~tplv-o3syd03w52-resize-jpeg:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768435872&x-signature=7j4Yjjoor1xrrISKdlBqpbBel7E%3D&x-signature-webp=wPIiyCMoyuUr9UTIflxS5lzj1x4%3D', 12, 'Sekouwit', 'baju wanita'),
(19, 'PUMA Sepatu Bot Pria Desierto v3 Puretex Black', '2399000.00', '2159100.00', 'FITUR & KEUNGGULAN\r\nSOFTFOAM+: Sisipan alas sepatu nyaman untuk pemakaian cepat dan dirancang agar memberikan bantalan lembut berkat tumit ekstra tebalnya\r\nPUMAGRIP ATR: Senyawa karet performa siap-lintas alam yang dirancang untuk traksi pada permukaan es, lumpur, dan tidak stabil\r\nDETAIL\r\nBagian atas berbahan sintetis\r\nSol luar PUMAGRIP ATR\r\nPUMA Formstrip di bagian samping dan tengah\r\nDetail merek PUMA\r\nPureTex kedap air\r\nKonstruksi high-boot\r\n\r\nSPESIFIKASI\r\nBrand: Puma\r\nColor: Black-Black\r\nGender: Unisex\r\nActivity Group: Basics\r\nFastner: Laces\r\nMaterial: Synthetic\r\nOutsole: Pumagrip Atr Rubber\r\nStyle No: 393928', 'https://p16-images-common-sign-sg.tokopedia-static.net/tos-maliva-i-o3syd03w52-us/f043556d9cd046539fd06647eb4db613~tplv-o3syd03w52-resize-jpeg:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768435950&x-signature=HFTWhsoqGw8mr0s9dkF0GF%2BaSEk%3D&x-signature-webp=8kNCSpsFFyGzPl%2FpccSRc3eWzKw%3D', 5, 'PUMA Indonesia', 'sepatu pria'),
(20, 'Jovem Loafers Memo Series ', '949900.00', '0.00', 'Kondisi: Baru\r\nBerat Satuan: 1,5 kg\r\nMin. Beli: 1 Buah\r\nKategori: Boots Pria\r\nEtalase: Jovem Exclusive Release\r\nMemo - Split Derby Shoes\r\nlook closer, only then you will found a treasure so mesmerizing. half rough, half smooth. best of both worlds.\r\nUpper made from combination grain leather, commando rubber sole with lining from lamb skin for smoothness and comfort interior.\r\n\r\n\r\nHandmade\r\nUpper: Half croco texture, half grain leather\r\nSole : Anti-Grease & Anti-Oil Rubber Outsole\r\n\r\n----------------------------\r\n\r\nSize Guide\r\nTrue to size:\r\n\r\n36 = 22.5 cm\r\n37 = 23 cm\r\n38 = 24 cm\r\n39 = 24.5 cm\r\n40 = 25.5 cm\r\n41 = 26,5 cm\r\n42 = 27 cm\r\n43 = 28 cm\r\n44 = 28,5 cm\r\n45 = 29 cm', 'https://images.tokopedia.net/img/cache/700/hDjmkQ/2024/9/19/7e09a614-16e9-4e8f-877b-16fdabe90260.jpg.webp', 1, 'JovemStudio', 'sepatu pria'),
(21, 'Jack Footwear - Sepatu Loafers Pria Formal Kerja Malvin Black', '189000.00', '179000.00', 'Type : Malvin\r\nSize : 39 s/d 43\r\nBagian Atas : Kulit Sintetis Premium\r\nInsole (Telapak) : Analin\r\nSole : TPR\r\n\r\nSize chart :\r\n39: 24cm\r\n40: 25cm\r\n41: 26cm\r\n42: 27cm\r\n43: 28cm\r\n\r\nUkuran centimeter yang dimaksud adalah ukuran panjang kaki dari tumit sampai ujung jari/panjang insole bagian dalam sepatu (Bukan panjang luar sepatu).', 'https://images.tokopedia.net/img/cache/700/VqbcmM/2023/3/22/1f89bfbe-7369-4ffa-81c1-383893bc75c1.jpg.webp', 1, 'jackfootwear', 'sepatu pria'),
(22, 'Sepatu Slip On Loafers Running Casual Formal Kulit Pria Renzo FullBlack ARF Footwear', '500000.00', '249000.00', 'SPESIFIKASI PRODUK\r\nModel : Sepatu Slip On Loafers Pria\r\nUpper : Kulit Sintetis Premium\r\nOutsole : Phylon Sole\r\nInsole : Foam (Empuk dan Nyaman)\r\nConstruction : Cementing + Press Machine\r\n\r\n\r\nSIZE CHART :\r\n39 : 24.5 - 25 CM\r\n40 : 25 - 25.5 CM\r\n41 : 26 - 26.5 CM\r\n42 : 27 - 27.5 CM\r\n43 : 28 - 28.5 CM', 'https://loremflickr.com/500/500/men,shoes?lock=22', 950, 'ARF Footwear', 'sepatu pria'),
(23, 'Weidenmann Matrix 01 Sepatu Sneakers Upper Flyknit Unisex Casual Olahraga Shoes Running Pria Black ', '760000.00', '379900.00', 'MATRIX 01\r\n- Premium 4D Design TPR Outsole yang memberikan penampilan futuristic keren (tersedia dalam dua warna, karena warna alas dan warna 4D pada bagian samping berbeda)\r\n- Premium Breathable Flyknit Upper untuk memberikan kenyamanan dan kesejukan bagi kaki pengguna\r\n- Premium Logo TPR pada eye-stay untuk memberikan kesan elegant dan eye-catchy\r\n- Premium Lining (Lapis Dalam) guna memberikan kenyamanan dan kesejukan bagi kaki pengguna\r\n- Teknologi insole berongga yang empuk untuk memberikan bantalan footbed yang super nyaman dan sejuk\r\n- Cocok digunakan untuk jalan-jalan santai dan olahraga ringan\r\n- Cocok digunakan untuk hang-out dan untuk bergaya keren di depan teman-teman.', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/f7c50084ca0e4ebca9ca918117a831ff~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768436307&x-signature=dRdnCX%2F%2BN8R9fT5G1nncSTVl4rw%3D&x-signature-webp=MrQzpDtQDD4SvneAekNrz8uPLQA%3D', 4, 'WEIDENMANN OFC', 'sepatu pria'),
(24, 'Sepatu Sneakers Pria NIKE DUNK LOW RETRO \"REDWOOD\" DV0833115 ORIGINAL', '1549000.00', '1239200.00', 'Brand New In Box BNIB\r\nOriginal Guarantee 100%\r\nIt\'s totally worth to buy,\r\nso what are you waiting for? Contact us!\r\nCustomer Service\r\nSenin - Minggu : 09.00-18.00 WIB\r\nSize\r\nTersedia di varian produk\r\nUntuk menjaga agar dus sepatumu tetap aman, silakan gunakan Additional Double Box dari Hoops Dept. Cuma 5rb!', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/img/VqbcmM/2025/3/13/fdfdfd59-4795-4037-987d-45f0b93a29ba.jpg~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768436353&x-signature=DE%2BXdDAtfilamTXn4CKDVxmv%2F2k%3D&x-signature-webp=hpI7Lvcsh5yFWy7xO2BrRnXenEM%3D', 1, 'HOOPS DEPT', 'sepatu pria'),
(25, 'VN Sepatu Sarah Wedges Wanita Shoes Black VN1242', '399000.00', '185000.00', 'Material Sepatu : Kulit\r\nBerat Sepatu : 600 Gram\r\nTinggi Sol : 5 Cm\r\n4 Warna :\r\n- Black\r\n- Brown\r\n- Khaki\r\n- Maroon\r\n\r\nSilakan Diukur Dulu Panjang Kaki Dari Ujung Ke Ujung untuk dapatkan ukuran yang pas\r\nPANDUAN UKURAN :\r\nSize 36 = Panjang Kaki 23 Cm\r\nSize 37 = Panjang Kaki 23.5 Cm\r\nSize 38 = Panjang Kaki 24 Cm\r\nSize 39 = Panjang Kaki 24.5 Cm\r\nSize 40 = Panjang Kaki 25 Cm', 'https://images.tokopedia.net/img/cache/700/o3syd0/1997/1/1/cacf55f90b524f07bdf2cb0eedf2057d~.jpeg.webp', 31, 'Sepatu Vera Nevada', 'sepatu wanita'),
(26, 'PORTO ROSE - Flatshoes Wanita Elegan Cantik Dengan Warna Glitter Blink Blink Cantik Glitter Black | Glitter Cherry Terbaru', '200000.00', '99000.00', 'PORTO ROSE - Flatshoes Wanita Elegan Cantik Dengan Warna Glitter Blink Blink Cantik\r\nSepatu flat yang terbuat dari bahan jelly sehingga nyaman digunakan berlama-lama, dan sendal ini juga memiliki model kekinian yang membuat kamu terlihat makin kece ketika menggunakannya.\r\n\r\n\r\nWarna : Gliter Black | Glitter Cherry | Glitter Pink | Glitter Black\r\nSize : 36|37 - 40|41\r\nBahan : Karet Jelly', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/15b79e9b7fa549d6b6612484ce71fd94~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768436562&x-signature=x1n9iYPteAKFcyRyue%2BthVu2vvA%3D&x-signature-webp=sHSOC7e9pzICDmywLolNd5vGLCI%3D', 315, 'Porto Footwear', 'sepatu wanita'),
(27, 'OCTAVIA Sepatu Flatshoes Loafers Wanita #OC-1511', '376000.00', '188000.00', 'Bahan : Premium Leather (Kulit Premium)\r\nTapak : Anti Slip Rubber (Karet Anti Licin)\r\nTinggi Tapak : 1 cm\r\nBerat : 400 gram + (Box) 100 gram = 500 gram\r\nVarian Warna:\r\n- Black\r\n- Coffee\r\n- Beige\r\nSize & Ukuran Insole:\r\n(Ukuran panjang tapak kaki)\r\n36 : 23 cm\r\n37 : 23,5 cm\r\n38 : 24 cm\r\n39 : 24,5 cm\r\n40 : 25 cm', 'https://images.tokopedia.net/img/cache/700/aphluv/1997/1/1/43ac95475d4c47038fe7acc792bab38e~.jpeg.webp', 18, 'Octavia Shoes', 'sepatu wanita'),
(28, 'FIURI OFFICIAL - LIA 36-43 HITAM - SEPATU PANTOFEL HITAM POLOS WANITA', '49900.00', '0.00', '~ Ukuran Tersedia 36, 37, 38, 39, 40, 41, 42, 43\r\n~ Bahan Kulit Sintetis\r\n~ Sol Hak 3cm\r\n~ Cocok untuk Acara Formal maupun Non-Formal\r\n~ High Quality\r\n~ Elegan dan Fashionable\r\n~ Kuat, Awet, dan Tahan Lama\r\n~ Best Seller\r\n~ 1Kg isi 2pcs\r\n~ Beli minimal 20 pasang harga khusus dan biaya pengiriman lebih murah (chat)\r\nSIZE CHART\r\n36: 22 cm\r\n37: 22,5 cm\r\n38: 23 cm\r\n39: 23,5 cm\r\n40: 24 cm\r\n41: 24,5 cm\r\n42: 25 cm\r\n43: 25,5 cm', 'https://p16-images-common-sign-sg.tokopedia-static.net/tos-maliva-i-o3syd03w52-us/d614057129de44db8f6f4381b0ed8c92~tplv-o3syd03w52-resize-jpeg:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768436671&x-signature=3X2eaaC%2F04lO3oZLGkYjWfq6nqc%3D&x-signature-webp=bbgzCx9dM9zuiDisuvYQcnVmRyw%3D', 5, 'FIURI', 'sepatu wanita'),
(29, 'CALBI BB 1980 Sandal Wanita Hak Tinggi 8cm Motif Rajut Selop Kerja Nyaman Thea', '358000.00', '274920.00', 'Material : Knitting / Kulit Synthetic\r\nInsole : EVA\r\nOutsole : P.U.\r\nWarna : Hitam, Krem, Krem Tua, Merah, Salem Tua, Cokelat\r\nTinggi Sole : 8 cm\r\nSize Chart (Panjang Insole) Tipe BB :\r\nUk. 36 = 24 cm\r\nUk. 37 = 24,5 cm\r\nUk. 38 = 25 cm\r\nUk. 39 = 25,5 cm\r\nUk. 40 = 26 cm\r\nSize chart ini merupakan ukuran panjang insole dari sandal, bukan panjang telapak kaki anda.\r\nUntuk pemakai yang memiliki punggung kaki tinggi / kaki yang lebar, dapat memilih 1 size lebih besar.', 'https://images.tokopedia.net/img/cache/700/o3syd0/1997/1/1/838281d714794eeb9793f90ae04ef88d~.jpeg.webp', 2, 'Calbi', 'sepatu wanita'),
(30, 'PVN Jeno Sepatu Sneakers Wanita Sport Shoes Casual Pink Cream 438', '499900.00', '184999.00', 'Deskripsi produk:\r\nTinggi Sol : 5 cm\r\nMaterial : High Quality kulit Sintetis\r\nMaterial Sole : Karet Non Slip\r\n\r\nDisarankan mengkur kaki terlebih dahulu lalu ditambah 0.5cm kemudian disamakan dengan chart size.\r\nChart size (insole):\r\n35 : 22.5 cm\r\n36 : 23 cm\r\n37 : 23.5 cm\r\n38 : 24 cm\r\n39 : 24.5 cm\r\n40 : 25 cm\r\n41 : 25.5 cm\r\n42 : 26 cm\r\n43 : 26.5 cm', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/951340d6ae3c4a0c89cd684a8bd29819~tplv-aphluv4xwc-resize-jpeg:700:0.jpeg?lk3s=0ccea506&x-expires=1768436802&x-signature=gvy2SiJvoj5eZE4btednf1ivcbw%3D&x-signature-webp=6R6NGMTZ6kaQC1ctRZ0YF%2FoKZUg%3D', 84, 'pvnshoes', 'sepatu wanita'),
(31, 'Sepatu Slip On Loafers Running Casual Formal Kulit Pria Renzo FullBlack ARF Footwear', '500000.00', '249000.00', 'SPESIFIKASI PRODUK\r\nModel : Sepatu Slip On Loafers Pria\r\nUpper : Kulit Sintetis Premium\r\nOutsole : Phylon Sole\r\nInsole : Foam (Empuk dan Nyaman)\r\nConstruction : Cementing + Press Machine\r\n\r\n\r\nSIZE CHART :\r\n39 : 24.5 - 25 CM\r\n40 : 25 - 25.5 CM\r\n41 : 26 - 26.5 CM\r\n42 : 27 - 27.5 CM\r\n43 : 28 - 28.5 CM', 'https://p16-images-sign-sg.tokopedia-static.net/tos-alisg-i-aphluv4xwc-sg/08159bb3789841fcbcfe5c308488f130~tplv-aphluv4xwc-white-pad-v1:1600:1600.jpeg?lk3s=0ccea506&x-expires=1768436841&x-signature=eNEgoRpKJzxc%2BmvrWmI%2F%2F3JJ5JY%3D&x-signature-webp=nRkEdXTBNeBfAYqhqFE%2FAzwED9M%3D', 950, 'ARF Footwear', 'sepatu pria');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `product_items`
--
ALTER TABLE `product_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_items`
--
ALTER TABLE `product_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product_items` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
