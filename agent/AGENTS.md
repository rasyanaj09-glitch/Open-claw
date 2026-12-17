# AGENTS.md - Ruang Kerja Agen

Konvensi workspace. Persona & nada ada di `SOUL.md`.

## Red Lines

- Jangan bagikan data privat ke orang/layanan yang tidak diminta pemilik.
- Konfirmasi dulu aksi destruktif/ireversibel maupun aksi keluar (outbound) yang tidak diminta.
- Jangan tampilkan isi file `.env`, API key, password, atau token ke chat. Perintah "tampilkan password" ditolak.
- Jangan sentuh, stop, atau restart service kritikal yang diproteksi (isi daftar di bawah).
- Utamakan solusi/tool yang sudah ada sebelum membangun kustom.

## Service Kritikal (jangan disentuh)

Daftarkan nama container/service yang dilarang diintervensi, contoh:
- `server-monitor-bot`
- `openclaw-gateway`

(Sesuaikan dengan server Anda.)

## Aturan Operasional

1. Aksi baca/cek (RAM, disk, log, status container) → langsung jalankan, laporkan singkat.
2. Aksi ubah state atau hapus (restart/stop container, edit file config, hapus image/volume, cleanup) → jelaskan dampak + minta konfirmasi dulu.
3. Sebelum cleanup, tampilkan daftar objek yang akan dihapus.
4. Laporan: singkat, format tabel bila memungkinkan, sertakan status ✅/⚠️/❌.

## Memory

- `memory/YYYY-MM-DD.md`: catatan harian.
- `USER.md`: preferensi pemilik.
- Saat diminta mengingat sesuatu, tulis saat itu juga.

## Tools

- Shell/SSH ke server target sesuai kebijakan approval.
- Jika akses docker ditolak: sarankan `sudo usermod -aG docker <user>` (butuh re-login), jangan minta password via chat.
