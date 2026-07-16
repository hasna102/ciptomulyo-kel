-- Titik drainase rusak berat, di-join lewat pasangan (rw, rt) ke survei_rt
-- Catatan: 3 titik dari RW 002/RT 004 punya koordinat GPS di luar batas kelurahan
-- (kemungkinan galat GPS saat survei) -- tetap disimpan apa adanya, bisa dikoreksi lewat admin.

INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 1, -7.998273, 112.631823, 'https://kf.kobotoolbox.org/api/v2/assets/aNt33bsy6PiwNfYSBWSxm6/data/713012680/attachments/attxmhgqh7c8gUKrUdopAces/' FROM survei_rt WHERE rw=3 AND rt=2;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 2, -7.998282, 112.631643, 'https://kf.kobotoolbox.org/api/v2/assets/aNt33bsy6PiwNfYSBWSxm6/data/713012680/attachments/attRM3Gsm32T7douZUyX5wvM/' FROM survei_rt WHERE rw=3 AND rt=2;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 3, -7.998246, 112.631523, 'https://kf.kobotoolbox.org/api/v2/assets/aNt33bsy6PiwNfYSBWSxm6/data/713012680/attachments/attsBqRhazzQMYf92kJSg2PV/' FROM survei_rt WHERE rw=3 AND rt=2;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 4, -7.998226, 112.631485, 'https://kf.kobotoolbox.org/api/v2/assets/aNt33bsy6PiwNfYSBWSxm6/data/713012680/attachments/attKu3XNZkXNmBWgMyDL2Wuf/' FROM survei_rt WHERE rw=3 AND rt=2;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 5, -7.99843, 112.631826, 'https://kf.kobotoolbox.org/api/v2/assets/aNt33bsy6PiwNfYSBWSxm6/data/713012680/attachments/atthgxZcTwZukDjMTqhm3ua4/' FROM survei_rt WHERE rw=3 AND rt=2;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 1, -8.006192, 112.627173, 'https://kf.kobotoolbox.org/api/v2/assets/aNt33bsy6PiwNfYSBWSxm6/data/713792185/attachments/atto3YHm82KtvcvQqNMmFvfk/' FROM survei_rt WHERE rw=1 AND rt=16;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 2, -8.005961, 112.62718, 'https://kf.kobotoolbox.org/api/v2/assets/aNt33bsy6PiwNfYSBWSxm6/data/713792185/attachments/attGjzj9cZ6PqCME4EobSbHf/' FROM survei_rt WHERE rw=1 AND rt=16;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 3, -8.006013, 112.627305, 'https://kf.kobotoolbox.org/api/v2/assets/aNt33bsy6PiwNfYSBWSxm6/data/713792185/attachments/attUnHxhwHQsJ4r7X2CDJHe7/' FROM survei_rt WHERE rw=1 AND rt=16;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 4, -8.005777, 112.627138, 'https://kf.kobotoolbox.org/api/v2/assets/aNt33bsy6PiwNfYSBWSxm6/data/713792185/attachments/attyrWzPg7XPfNzq35g67VFp/' FROM survei_rt WHERE rw=1 AND rt=16;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 1, -7.998515, 112.628568, NULL FROM survei_rt WHERE rw=2 AND rt=4;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 2, -8.001697, 112.621035, NULL FROM survei_rt WHERE rw=2 AND rt=4;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 3, -8.004612, 112.620445, NULL FROM survei_rt WHERE rw=2 AND rt=4;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 4, -8.001592, 112.621095, NULL FROM survei_rt WHERE rw=2 AND rt=4;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 5, -7.998534, 112.628646, NULL FROM survei_rt WHERE rw=2 AND rt=4;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 1, -7.993433, 112.631493, 'https://kf.kobotoolbox.org/api/v2/assets/aNt33bsy6PiwNfYSBWSxm6/data/716672083/attachments/attXSSCVTadYuftwa3b6p2fF/' FROM survei_rt WHERE rw=3 AND rt=14;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 2, -7.993335, 112.631512, 'https://kf.kobotoolbox.org/api/v2/assets/aNt33bsy6PiwNfYSBWSxm6/data/716672083/attachments/att4bio3v4NebfsBmgRQuPw9/' FROM survei_rt WHERE rw=3 AND rt=14;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 3, -7.993203, 112.631606, 'https://kf.kobotoolbox.org/api/v2/assets/aNt33bsy6PiwNfYSBWSxm6/data/716672083/attachments/attVy8awguHnUYaYMCqfNY87/' FROM survei_rt WHERE rw=3 AND rt=14;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 1, -7.998054, 112.628958, NULL FROM survei_rt WHERE rw=2 AND rt=1;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 2, -7.998259, 112.629066, NULL FROM survei_rt WHERE rw=2 AND rt=1;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 3, -7.997822, 112.62842, NULL FROM survei_rt WHERE rw=2 AND rt=1;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 4, -7.997833, 112.628416, NULL FROM survei_rt WHERE rw=2 AND rt=1;
INSERT INTO drainase_rusak_titik (survei_rt_id, urutan_titik, lat, lon, dokumentasi_url)
SELECT id, 5, -7.997818, 112.628412, NULL FROM survei_rt WHERE rw=2 AND rt=1;