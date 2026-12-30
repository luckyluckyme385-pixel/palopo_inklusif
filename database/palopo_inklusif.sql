CREATE DATABASE IF NOT EXISTS palopo_inklusif;
USE palopo_inklusif;

DROP TABLE IF EXISTS fasilitas;
CREATE TABLE fasilitas (
  id INT PRIMARY KEY,
  nama_instansi VARCHAR(150) NOT NULL,
  kategori VARCHAR(50) NOT NULL,
  kecamatan VARCHAR(50) NOT NULL,
  skor_inklusivitas DECIMAL(2,1) NOT NULL,
  ramp VARCHAR(30) NOT NULL,
  guiding_block TINYINT NOT NULL,
  parkir_khusus TINYINT NOT NULL,
  toilet_aksesibel TINYINT NOT NULL,
  latitude DECIMAL(9,6),
  longitude DECIMAL(9,6),
  url_foto VARCHAR(255),
  tanggal_observasi DATE
);

INSERT INTO fasilitas VALUES
(1, 'Lapangan Pancasila', 'Ruang Publik', 'Wara', 1.0, 'Tidak Ada', 0, 0, 0, -3.009295, 120.200344, 'https://drive.google.com/file/d/1pYwj3dfGj5RVI3xC3Bq75ohr8U_Bt72P/view?usp=drivesdk', '2026-12-22'),
(2, 'Islamic Center', 'Ibadah', 'Wara Selatan', 1.0, 'Tidak Ada', 0, 0, 0, -3.027283, 120.21078, 'https://drive.google.com/file/d/1yuwLBPMrUd9Lwqg08PMUyFcFezv8mTaP/view?usp=drivesdk', '2026-12-22'),
(3, 'Masjid Djami Tua', 'Ibadah', 'Wara Utara', 3.0, 'Ada & Layak', 0, 0, 1, -2.994043, 120.195335, 'https://drive.google.com/file/d/1brdFwU6-fkZxE5tx4KAjlwI2_9nmv1i8/view?usp=drivesdk', '2026-12-22'),
(4, 'Puskesmas Wara', 'Kesehatan', 'Wara', 4.0, 'Ada & Layak', 1, 0, 1, -3.004707, 120.199153, 'https://drive.google.com/file/d/1hz2GvnTI-ki4b8RM8PxnkQKT6JnHPF-w/view?usp=drivesdk', '2026-12-22'),
(5, 'Taman Baca', 'Ruang Publik', 'Wara', 1.0, 'Tidak Ada', 0, 0, 0, -2.99503, 120.196466, 'https://drive.google.com/file/d/1CiMoVDnrshO1BRLXxnkpCguNJdLlb7mY/view?usp=drivesdk', '2026-12-22'),
(6, 'Kampus 1 Universitas Cokroaminoto Palopo', 'Pendidikan/Kampus', 'Wara', 1.5, 'Ada tapi Curam/Rusak', 0, 0, 0, -3.006417, 120.197695, 'https://drive.google.com/file/d/1MvOFbb3G3L1WOnoSnRZzqJ12W5X8zScJ/view?usp=drivesdk', '2026-12-22'),
(7, 'Lapangan Gaspa', 'Ruang Publik', 'Wara', 1.0, 'Tidak Ada', 1, 0, 0, -2.996395, 120.193047, 'https://drive.google.com/file/d/1ook1JWGsy0Xf5kRfVuO0yiGuKe1hKOQS/view?usp=drivesdk', '2026-12-22'),
(8, 'Masjid Agung', 'Ibadah', 'Wara', 1.0, 'Ada & Layak', 0, 0, 0, -2.995337, 120.192141, 'https://drive.google.com/file/d/1E4cPES_II_9LM_jbE3nLKqsdE-zSiVzy/view?usp=drivesdk', '2026-12-22'),
(9, 'Rumah Sakit Sawerigading Kota Palopo', 'Kesehatan', 'Bara', 4.0, 'Ada & Layak', 0, 1, 1, -2.940349, 120.177847, 'https://drive.google.com/file/d/1YmXf53H5CKDBCz4e8rIHnk22S80o042x/view?usp=drivesdk', '2026-12-22'),
(10, 'Gereja Toraja Jemaat Palopo (PNIEL)', 'Ibadah', 'Wara', 1.0, 'Tidak Ada', 0, 0, 0, -2.996742, 120.193774, 'https://drive.google.com/file/d/1guKeoCyHh5NoCehPLh-sbMWeuAX0yQAe/view?usp=drivesdk', '2026-12-22'),
(11, 'Kampus Universitas Islam Negeri Palopo', 'Pendidikan/Kampus', 'Bara', 5.0, 'Ada & Layak', 1, 1, 1, -2.965573, 120.18635, 'https://drive.google.com/file/d/1xm_aaFiF3GEK6RlI-rv4WYilXHha5RZU/view?usp=drivesdk', '2026-12-22'),
(12, 'Universitas Cokroaminoto Palopo Kampus 2', 'Pendidikan/Kampus', 'Wara Utara', 1.0, 'Tidak Ada', 0, 0, 0, -2.989012, 120.188335, 'https://drive.google.com/file/d/1vpU48CET8Xs-D6jdNDDtsmdgwax9gOrh/view?usp=drivesdk', '2026-12-22'),
(13, 'SMK Negeri 1 Palopo', 'Pendidikan/Kampus', 'Wara Utara', 3.0, 'Tidak Ada', 0, 0, 0, -2.993742, 120.185685, 'https://drive.google.com/file/d/17RDLk-2CZuXQnvGjGPEuBfvqUmE8HZ8j/view?usp=drivesdk', '2026-12-22'),
(14, 'Alafamidi Super', 'Ruang Publik', 'Wara Timur', 1.0, 'Tidak Ada', 0, 0, 0, -3.014056, 120.206636, 'https://drive.google.com/file/d/1TjgsukwLa2iASnk0PBLTRew-UByWRYPH/view?usp=drivesdk', '2026-12-22'),
(15, 'Universitas Andi Djemma Palopo (Fakultas Teknik)', 'Pendidikan/Kampus', 'Wara Barat', 3.0, 'Tidak Ada', 0, 0, 0, -2.998446, 120.185527, 'https://drive.google.com/file/d/1sjI7pBdvqOHQbbPukUFWFLS7r2Zl8bRL/view?usp=drivesdk', '2026-12-22'),
(16, 'Puskesmas Sendana', 'Kesehatan', 'Sendana', 1.0, 'Tidak Ada', 0, 0, 0, -3.036936, 120.186262, 'https://drive.google.com/file/d/1BM1ogE9B2eiOv1dAKEm-JdPUv6juuEe9/view?usp=drivesdk', '2026-12-22'),
(17, 'Puskesmas Mungkajang', 'Kesehatan', 'Mungkajang', 1.0, 'Tidak Ada', 0, 0, 0, -3.016254, 120.18635, 'https://drive.google.com/file/d/1F5AnCTUO9UrG3FwjM920zRtYQMV0jBd-/view?usp=drivesdk', '2026-12-22'),
(18, 'Masjid Miftahul Khair (Palangiran)', 'Ibadah', 'Telluwanua', 3.0, 'Tidak Ada', 0, 0, 0, -2.928606, 120.182825, 'https://drive.google.com/file/d/1S5ZUHmfc0IdbuLMUeoq72hvPklyeyqYr/view?usp=drivesdk', '2026-12-22'),
(19, 'Puskesmas Maroangin', 'Kesehatan', 'Telluwanua', 3.8, 'Tidak Ada', 0, 1, 1, -2.905445, 120.174951, 'https://drive.google.com/file/d/1skeTulA4epJOiJWiBuhG1zmObBTzykeF/view?usp=drivesdk', '2026-12-22');

-- Contoh query
SELECT * FROM fasilitas ORDER BY skor_inklusivitas DESC;
SELECT kategori, COUNT(*) AS jumlah, ROUND(AVG(skor_inklusivitas),2) AS rata_rata
FROM fasilitas GROUP BY kategori;
SELECT nama_instansi, skor_inklusivitas FROM fasilitas WHERE skor_inklusivitas < 2;
