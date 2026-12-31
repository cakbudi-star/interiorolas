# Web Interior Rolas

Website placeholder untuk domain `interiorolas.sch.id`, Desain Interior & Teknik Furnitur SMK Negeri 12 Surabaya.

## Isi
- `index.html` — file website utama hasil ekspor, siap upload.
- `assets/logo-ditf.jpg` — logo jurusan DITF dari halaman acuan.
- `assets/logo-smkn12-web.jpg` — logo SMK Negeri 12 Surabaya.
- `assets/hero-ditf.jpg` — gambar studio/kegiatan DITF.
- `CNAME` — untuk GitHub Pages custom domain `interiorolas.sch.id`.
- `vercel.json` — konfigurasi dasar bila dipasang di Vercel.

## Admin
- Menu **Admin** untuk edit teks, tambah/ganti/hapus gambar, fasilitas, galeri, berita, PPDB, dan kontak.
- PIN awal versi lokal: `123456` — segera ganti dari panel admin.
- Perubahan tersimpan di browser perangkat admin dan dapat diekspor/diimpor sebagai JSON.
- Untuk admin online multi-perangkat: buat project Supabase di akun cakbudi, jalankan `supabase-schema.sql` sekali di SQL Editor, buat user admin di Authentication, masukkan email admin ke tabel `admin_users`, lalu isi `supabaseUrl` dan anon/publishable key di `config.js`. Jangan pernah memakai service-role/secret key di web.

## Catatan data
Nama resmi sekolah, alamat, visi-misi, kepala sekolah, akreditasi, statistik, fasilitas, karya, prestasi, jadwal PPDB, dan kontak masih placeholder. Ganti dengan data resmi sebelum dipublikasikan sebagai website resmi.

Acuan struktur jurusan: halaman Konsentrasi Keahlian Desain Interior & Teknik Furnitur SMKN 12 Surabaya. Prestasi SMKN 12 tidak diklaim sebagai prestasi sekolah ini.

## Pemasangan singkat
### GitHub Pages
1. Di akun GitHub **cakbudi-star**, buat repo baru, misalnya `interiorolas`.
2. Upload `index.html` dan `CNAME` ke root repo (jangan upload ZIP).
3. Settings → Pages → Source: Deploy from a branch → `main` / root.
4. Custom domain: `interiorolas.sch.id`, aktifkan Enforce HTTPS setelah sertifikat terbit.
5. DNS: arahkan record web sesuai petunjuk GitHub Pages. Jangan ubah MX/TXT email.

### Vercel
1. Buat project dari repo/folder ini, Framework Preset: Other.
2. Deploy.
3. Settings → Domains → tambahkan `interiorolas.sch.id` dan ikuti record DNS yang diminta Vercel.
4. Jangan ubah MX/TXT email.
