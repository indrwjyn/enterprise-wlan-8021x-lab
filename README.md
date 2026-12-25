# Lab Jaringan Enterprise: VLAN, CAPsMAN, 802.1X/RADIUS, dan Captive Portal

🇮🇩 Bahasa Indonesia | [🇬🇧 English](README.en.md)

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
`configs/` `scripts/` `screenshots/`

## Catatan keamanan
Kata sandi yang terlihat di screenshot adalah data dummy lab dan jangan dipakai ulang. Sertifikat server tidak diverifikasi oleh klien uji, sehingga cara ini tidak cocok untuk produksi. Data akun sudah ditutup.

## Referensi
- IEEE 802.1X-2020, IEEE 802.1Q-2022
- [RFC 2865](https://www.rfc-editor.org/rfc/rfc2865), [RFC 3579](https://www.rfc-editor.org/rfc/rfc3579), [RFC 3580](https://www.rfc-editor.org/rfc/rfc3580), [RFC 8952](https://www.rfc-editor.org/rfc/rfc8952)
- [MikroTik Documentation](https://help.mikrotik.com/docs/), [FreeRADIUS Documentation](https://www.freeradius.org/documentation/)

## Bukti per langkah

### Persiapan

**0.1-adapter-router**

![0.1-adapter-router](screenshots/0.1-adapter-router.png)

**0.2-adapter-server**

![0.2-adapter-server](screenshots/0.2-adapter-server.png)

**0.3-adapter-client**

![0.3-adapter-client](screenshots/0.3-adapter-client.png)

### FreeRADIUS

**1.1-ip-vlan20**

![1.1-ip-vlan20](screenshots/1.1-ip-vlan20.png)

**1.2-freeradius-check**

![1.2-freeradius-check](screenshots/1.2-freeradius-check.png)

**1.3-access-request-log**

![1.3-access-request-log](screenshots/1.3-access-request-log.png)

**1.4-radtest-accept**

![1.4-radtest-accept](screenshots/1.4-radtest-accept.png)

### VLAN dan routing

**2.1-router-cleanup-ping**

![2.1-router-cleanup-ping](screenshots/2.1-router-cleanup-ping.png)

**2.2-wireless-package**

![2.2-wireless-package](screenshots/2.2-wireless-package.png)

**2.3-vlan-ip**

![2.3-vlan-ip](screenshots/2.3-vlan-ip.png)

**2.4-dhcp-ping**

![2.4-dhcp-ping](screenshots/2.4-dhcp-ping.png)

### RADIUS client, CAPsMAN, 802.1X

**3.1-radius-client**

![3.1-radius-client](screenshots/3.1-radius-client.png)

**3.2-capsman-commands**

![3.2-capsman-commands](screenshots/3.2-capsman-commands.png)

**3.3-capsman-print**

![3.3-capsman-print](screenshots/3.3-capsman-print.png)

**3.4-client-vlan10**

![3.4-client-vlan10](screenshots/3.4-client-vlan10.png)

**3.5-eapol-success**

![3.5-eapol-success](screenshots/3.5-eapol-success.png)

### Captive portal dan QoS

**4.1-hotspot-config**

![4.1-hotspot-config](screenshots/4.1-hotspot-config.png)

**4.2-chr-license**

![4.2-chr-license](screenshots/4.2-chr-license.png)

**4.3-client-vlan30**

![4.3-client-vlan30](screenshots/4.3-client-vlan30.png)

**4.4-captive-portal**

![4.4-captive-portal](screenshots/4.4-captive-portal.png)

**4.5-after-login**

![4.5-after-login](screenshots/4.5-after-login.png)

**4.6-session-status**

![4.6-session-status](screenshots/4.6-session-status.png)

**4.7-download-test**

![4.7-download-test](screenshots/4.7-download-test.png)

**4.8-upload-test**

![4.8-upload-test](screenshots/4.8-upload-test.png)

**4.9-dynamic-queue**

![4.9-dynamic-queue](screenshots/4.9-dynamic-queue.png)

**4.10-session-usage**

![4.10-session-usage](screenshots/4.10-session-usage.png)

### Kendala

**T.1-wrong-package-upload**

![T.1-wrong-package-upload](screenshots/T.1-wrong-package-upload.png)

**T.2-invalid-test-via-nat**

![T.2-invalid-test-via-nat](screenshots/T.2-invalid-test-via-nat.png)

**T.3-fast-1mbps**

![T.3-fast-1mbps](screenshots/T.3-fast-1mbps.png)

**T.4-router-speed-check**

![T.4-router-speed-check](screenshots/T.4-router-speed-check.png)

**T.5-limit-5m-test**

![T.5-limit-5m-test](screenshots/T.5-limit-5m-test.png)
