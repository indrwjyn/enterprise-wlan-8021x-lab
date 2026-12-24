# Lab Jaringan Enterprise: VLAN, CAPsMAN, 802.1X/RADIUS, dan Captive Portal

[English](README.en.md)

Lab virtual untuk tugas Administrasi Jaringan Komputer. Ini bukan konfigurasi produksi.

## Masalah yang disimulasikan
Wi-Fi kantor dengan satu kata sandi bersama sulit dicabut ketika pegawai keluar. Lab ini memberi tiap staf akun sendiri, memisahkan jaringan staf, server, dan tamu, serta membatasi bandwidth tamu.

## Topologi
![topology](screenshots/topology.png)

| VM | Peran | IP |
|---|---|---|
| MikroTik CHR 7.23.7 | Router, hotspot, CAPsMAN | 192.168.10.1, 20.1, 30.1 |
| Debian 12 | FreeRADIUS 3.0 | 192.168.20.10 |
| Debian 12 XFCE | Klien uji | DHCP |

## Ringkasan hasil
| Pengujian | Hasil |
|---|---|
| Routing VLAN 10 ke server | Berhasil, 0% loss |
| radtest, PEAP-MSCHAPv2 (eapol_test) | Access-Accept / SUCCESS, VLAN 10 |
| Captive portal | Halaman login muncul |
| Batas unduh 2 Mbps | 1.73 Mbps |
| Batas unggah 1 Mbps | 0.89 Mbps |
| CAPsMAN | Hanya konfigurasi controller, tanpa CAP |
| Walled Garden, isolasi tamu, akun magang, roaming | Belum diuji |

VirtualBox tidak punya radio Wi-Fi, jadi koneksi WPA2-Enterprise asli tidak diuji.

## Cara pakai
1. Salin berkas di `configs/debian-server`, lalu jalankan `scripts/01-radius-server.sh`.
2. Jalankan `scripts/02-router.rsc` di terminal MikroTik secara bertahap.
3. Uji dengan `scripts/03-client-tests.sh staff` atau `guest`.

Ganti semua `<...>` dengan nilai milikmu.

## Kendala nyata
| Kendala | Penanganan |
|---|---|
| Paket wireless tidak terpasang | Unggah hanya berkas .npk yang dibutuhkan ke root Files |
| Ping VLAN 10 gagal | Matikan IP lama tanpa tag |
| Portal tidak muncul | Matikan adapter NAT klien |
| Lisensi CHR free membatasi 1 Mbps | Pakai trial P1 |

## Struktur repo
`configs/` `scripts/` `screenshots/` `docs/`

## Catatan keamanan
Kata sandi yang terlihat di screenshot adalah data dummy lab dan jangan dipakai ulang. Sertifikat server tidak diverifikasi oleh klien uji, sehingga cara ini tidak cocok untuk produksi. Data akun sudah ditutup.

## Referensi
- IEEE 802.1X-2020, IEEE 802.1Q-2022
- [RFC 2865](https://www.rfc-editor.org/rfc/rfc2865), [RFC 3579](https://www.rfc-editor.org/rfc/rfc3579), [RFC 3580](https://www.rfc-editor.org/rfc/rfc3580), [RFC 8952](https://www.rfc-editor.org/rfc/rfc8952)
- [MikroTik Documentation](https://help.mikrotik.com/docs/), [FreeRADIUS Documentation](https://www.freeradius.org/documentation/)

## Bukti per langkah
[docs/evidence.md](docs/evidence.md)
