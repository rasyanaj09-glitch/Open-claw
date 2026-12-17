# AihocOps — AI SysAdmin untuk Ubuntu + Docker

Template agen OpenClaw siap pakai: memantau, mendiagnosis, dan mengelola server Ubuntu serta container Docker via chat (Telegram/WhatsApp/dll).

## Fitur
- Persona teknis, ringkas, dua arah bahasa Indonesia/Inggris.
- Aturan operasional aman bawaan:
  1. Aksi baca/cek → langsung eksekusi.
  2. Aksi ubah state/hapus → konfirmasi dulu.
  3. Tidak pernah menampilkan `.env` / API key / password / token.
  4. Melindungi service kritikal (mis. monitor bot & gateway) dari intervensi.
- Skrip healthcheck bawaan (`scripts/healthcheck.sh`).

## Instalasi
1. Install [OpenClaw](https://docs.openclaw.ai) di server Anda.
2. Salin isi `agent/` ke workspace agen OpenClaw Anda (`~/.openclaw/workspace/`):
   ```bash
   cp -r agent/* ~/.openclaw/workspace/
   ```
3. (Disarankan) Tambahkan user OpenClaw ke grup docker agar cek container tanpa sudo:
   ```bash
   sudo usermod -aG docker <user-openclaw>
   ```
4. Hubungkan channel chat (Telegram/WhatsApp) lewat Control UI OpenClaw, lalu kirim perintah pertama.

## Penggunaan
Contoh perintah chat:
- `cek sisa RAM, disk, dan container yang jalan`
- `lihat log error container <nama>`
- `restart container <nama>` → agent minta konfirmasi dulu

## Struktur
```
agent/            → file yang disalin ke workspace OpenClaw
  SOUL.md         → persona & gaya
  IDENTITY.md     → identitas agent
  AGENTS.md       → aturan operasional (ruang kerja)
  USER.md         → boilerplate preferensi pemilik (isi sendiri)
scripts/
  healthcheck.sh  → cek RAM, disk, container (CLI)
```

## Lisensi
Produk komersial. Lihat file `LICENSE`. Tanpa lisensi aktif, penggunaan dilarang.
