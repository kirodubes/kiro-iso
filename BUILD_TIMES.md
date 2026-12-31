# Build & Install Times

Tracks wall-clock for ISO builds (auto-appended by [`build-scripts/build-the-iso.sh`](build-scripts/build-the-iso.sh)) and for Calamares installs (extracted from `/var/log/Calamares.log` on the target). Newest entries at the top of each table.

Useful for spotting cost regressions when changing squashfs compression, kernel set, package list, or Calamares modules.

> **Test machines** are recorded under generic labels — `metal-A` / `metal-B` (bare metal, UEFI / systemd-boot), `Medion` (bare metal, BIOS / grub, legacy NVIDIA), `kvm-vm` and `<vm-host>` (virtual machines). Real hostnames and network addresses are deliberately not recorded in this repo; use the same labels for new entries.

## ISO Builds

| When             | Version    | Kernel(s)                  | Squashfs       | Duration | ISO size | Notes                                    |
|------------------|------------|----------------------------|----------------|----------|----------|------------------------------------------|
| 2026-12-31 10:06 | v27.01.07 | linux-cachyos linux-lts | zstd L6 -b 1M | 13m17s | 6.3G | |
| 2026-12-31 07:35 | v27.01.06 | linux-cachyos linux-lts | zstd L6 -b 1M | 14m3s | 6.3G | |
| 2026-12-31 06:17 | v27.01.05 | linux-cachyos linux-lts | zstd L6 -b 1M | 20m22s | 6.3G | |
| 2026-12-30 14:55 | v27.01.04 | linux-cachyos linux-lts | zstd L6 -b 1M | 19m15s | 6.3G | |
| 2026-12-29 06:34 | v27.01.03 | linux-cachyos linux-lts | zstd L6 -b 1M | 9m21s | 6.3G | |
| 2026-12-28 23:28 | v27.01.02 | linux-cachyos linux-lts | zstd L6 -b 1M | 8m50s | 6.3G | |
| 2026-12-27 12:31 | v26.12.27 | linux-cachyos linux-lts | zstd L6 -b 1M | 13m34s | 6.3G | |
| 2026-12-26 11:18 | v27.01.01 | linux-cachyos linux-lts | zstd L6 -b 1M | 12m35s | 6.3G | |
| 2026-12-26 10:17 | v27.01.01 | linux-cachyos linux-lts | zstd L6 -b 1M | 16m46s | 6.3G | |
| 2026-12-26 08:12 | v26.12.26 | linux-cachyos linux-lts | zstd L6 -b 1M | 11m19s | 6.3G | |
| 2026-12-23 16:57 | v26.12.23 | linux-cachyos linux-lts | zstd L6 -b 1M | 11m44s | 6.4G | |
| 2026-12-23 15:32 | v26.12.23 | linux-cachyos linux-lts | zstd L6 -b 1M | 11m10s | 6.4G | |
| 2026-12-23 13:03 | v26.12.23 | linux-cachyos linux-lts | zstd L6 -b 1M | 10m19s | 6.4G | |
| 2026-12-23 09:40 | v26.12.23 | linux-cachyos linux-lts | zstd L6 -b 1M | 14m27s | 6.4G | |
| 2026-12-13 12:29 | v26.12.13 | linux-cachyos linux-lts | zstd L6 -b 1M | 11m18s | 6.4G | |
| 2026-12-11 09:02 | v26.12.11 | linux-cachyos linux-lts | zstd L6 -b 1M | 10m59s | 6.4G | |
| 2026-12-08 21:36 | v26.12.08 | linux-cachyos linux-lts | zstd L6 -b 1M | 10m27s | 6.4G | |
| 2026-12-06 16:11 | v26.12.06 | linux-cachyos linux-lts | zstd L6 -b 1M | 12m8s | 6.4G | |
| 2026-12-03 16:58 | v26.12.03 | linux-cachyos linux-lts | zstd L6 -b 1M | 9m27s | 6.5G | |
| 2026-12-01 09:03 | v26.12.02 | linux-cachyos linux-lts | zstd L6 -b 1M | 11m0s | 6.4G | |
| 2026-11-30 21:34 | v26.12.01 | linux-cachyos linux-lts | zstd L6 -b 1M | 9m6s | 6.4G | |
| 2026-11-30 08:43 | v26.11.30 | linux linux-lts | zstd L6 -b 1M | 7m34s | 6.4G | KIB 26.11-08 on the maintainer host, **ohmychadwm only** (default session ohmychadwm), NVIDIA open, 1 optional package excluded (`python-pywal`), full TIER 3 otherwise; 6 833 799 168 bytes; installed on bare metal (metal-B) for the side-edition test, kiro-audit 138 / 0 / 0 |
| 2026-11-30 07:28 | v26.11.30 | linux linux-lts | zstd L6 -b 1M | 10m26s | 6.9G | KIB 26.11-08 on the maintainer host, **Plasma only** (default session plasma), NVIDIA open, 1 optional package excluded (`python-pywal`), Plasma extras added (11 `kiro-plasma-*` + 6 `surfn-plasma-*`); 7 383 699 456 bytes; installed on bare metal for the side-edition test |
| 2026-11-30 06:30 | v26.11.30 | linux linux-lts | zstd L6 -b 1M | 7m11s | 4.3G | KIB 26.11-08 on the maintainer host, **ohmychadwm only** (default session ohmychadwm), NVIDIA open, **144 TIER 3 packages excluded** (test build, not a release figure); 4 636 229 632 bytes; added by hand from KIB's `summary.txt` |
| 2026-11-30 06:15 | v26.11.30 | linux linux-lts | zstd L6 -b 1M | 9m28s | 4.9G | KIB 26.11-08 on the maintainer host, **Plasma only** (default session plasma), NVIDIA open, **144 TIER 3 packages excluded** (test build, not a release figure); 5 242 159 104 bytes; added by hand from KIB's `summary.txt` |
| 2026-11-27 10:31 | v26.11.27 | linux-cachyos linux-lts | zstd L6 -b 1M | 10m45s | 6.4G | KIB 26.11-08 on metal-B, standard (xfce + ohmychadwm, NVIDIA open, all packages); 6 858 184 704 bytes, KIB estimated 6.9 GB; added by hand from KIB's `summary.txt` |
| 2026-11-27 10:16 | v26.11.27 | linux-cachyos linux-lts | zstd L6 -b 1M | 11m24s | 6.8G | KIB 26.11-08 on metal-B, **Plasma only** (default session plasma), NVIDIA open, all 137 optional packages, no Plasma extras; 7 300 866 048 bytes, KIB estimated 7 279 367 683 (−0.3 %); added by hand from KIB's `summary.txt` |
| 2026-11-27 09:49 | v26.11.27 | linux-cachyos | zstd L6 -b 1M | 3m47s | 3.2G | KIB 26.11-07 on metal-B, **minimal**: ohmychadwm only, 1 kernel, NVIDIA none, 0/111 optional packages; 3 441 524 736 bytes; added by hand from KIB's `summary.txt` |
| 2026-11-27 09:13 | v26.11.27 | linux-cachyos linux-lts | zstd L6 -b 1M | 12m11s | 6.4G | KIB 26.11-06 on metal-B (standard build, fresh clone + first archiso install); added by hand from KIB's `summary.txt` |
| 2026-11-27 06:03 | v26.12.01 | linux-cachyos linux-lts | zstd L6 -b 1M | 9m14s | 6.4G | |
| 2026-11-24 15:09 | v26.11.24 | linux-cachyos linux-lts | zstd L6 -b 1M | 9m39s | 6.4G | |
| 2026-11-24 08:13 | v26.11.24 | linux-cachyos linux-lts | zstd L6 -b 1M | 9m33s | 6.4G | |
| 2026-11-24 07:05 | v26.11.24 | linux-cachyos linux-lts | zstd L6 -b 1M | 9m20s | 6.4G | |
| 2026-11-24 06:36 | v26.11.24 | linux-cachyos linux-lts | zstd L6 -b 1M | 10m44s | 6.4G | |
| 2026-11-22 06:02 | v26.11.22 | linux-cachyos linux-lts | zstd L6 -b 1M | 9m50s | 6.4G | |
| 2026-11-21 05:59 | v26.11.21 | linux-cachyos linux-lts | zstd L6 -b 1M | 9m59s | 6.4G | |
| 2026-11-20 08:53 | v26.11.20 | linux linux-lts | zstd L6 -b 1M | 9m26s | 6.4G | |
| 2026-11-20 08:05 | v26.11.20 | linux linux-lts | zstd L6 -b 1M | 9m5s | 6.4G | |
| 2026-11-20 06:58 | v26.11.20 | linux linux-lts | zstd L6 -b 1M | 9m7s | 6.4G | |
| 2026-11-15 10:00 | v26.11.15 | linux linux-lts | zstd L6 -b 1M | 9m27s | 6.4G | |
| 2026-11-07 13:16 | v26.11.07 | linux linux-lts | zstd L3 -b 1M | 10m10s | 6.6G | |
| 2026-11-07 09:07 | v26.11.07 | linux linux-lts | zstd L3 -b 1M | 8m24s | 6.6G | |
| 2026-11-05 07:25 | v26.11.05 | linux linux-lts | zstd L3 -b 1M | 9m31s | 6.6G | |
| 2026-11-03 11:02 | v26.11.03 | linux linux-lts | zstd L3 -b 1M | 8m28s | 6.6G | |
| 2026-11-03 10:00 | v26.11.03 | linux linux-lts | zstd L3 -b 1M | 11m2s | 6.6G | |
| 2026-11-03 09:05 | v26.11.03 | linux linux-lts | zstd L3 -b 1M | 8m56s | 6.6G | |
| 2026-11-03 07:51 | v26.11.03 | linux linux-lts | zstd L3 -b 1M | 8m58s | 6.6G | |
| 2026-11-03 07:30 | v26.11.03 | linux linux-lts | zstd L3 -b 1M | 9m0s | 6.6G | |
| 2026-11-01 10:46 | v26.11.01 | linux linux-lts | zstd L3 -b 1M | 8m27s | 6.6G | |
| 2026-10-28 05:52 | v26.11.01 | linux linux-lts | zstd L3 -b 1M | 8m28s | 6.4G | |
| 2026-10-28 05:39 | v26.10.28 | linux linux-lts | zstd L3 -b 1M | 8m43s | 6.4G | |
| 2026-10-25 15:25 | v26.10.25 | linux linux-lts | zstd L3 -b 1M | 8m38s | 6.4G | |
| 2026-10-25 06:12 | v26.10.25 | linux linux-lts | zstd L3 -b 1M | 8m33s | 6.4G | |
| 2026-10-24 12:19 | v26.10.24 | linux linux-lts | zstd L3 -b 1M | 8m52s | 6.4G | |
| 2026-10-18 11:19 | v26.10.18 | linux linux-lts | zstd L3 -b 1M | 8m21s | 6.4G | |
| 2026-10-09 13:46 | v26.10.09 | linux linux-lts | zstd L3 -b 1M | 8m21s | 6.4G | |
| 2026-10-08 10:35 | v26.10.08 | linux linux-lts | zstd L3 -b 1M | 8m59s | 6.4G | |
| 2026-10-08 09:01 | v26.10.08 | linux linux-lts | zstd L3 -b 1M | 8m26s | 6.4G | |
| 2026-10-08 08:43 | v26.10.08 | linux linux-lts | zstd L3 -b 1M | 8m19s | 6.4G | |
| 2026-10-08 08:00 | v26.10.08 | linux linux-lts | zstd L3 -b 1M | 8m42s | 6.4G | |
| 2026-10-05 06:40 | v26.10.05 | linux linux-lts | zstd L3 -b 1M | 8m46s | 6.4G | |
| 2026-10-04 06:25 | v26.10.04 | linux linux-lts | zstd L3 -b 1M | 9m2s | 6.4G | |
| 2026-10-03 21:42 | v26.10.03 | linux linux-lts | zstd L3 -b 1M | 8m4s | 6.4G | |
| 2026-10-03 06:23 | v26.10.03 | linux linux-lts | zstd L3 -b 1M | 8m28s | 6.3G | |
| 2026-10-01 15:53 | v26.10.01 | linux linux-lts | zstd L3 -b 1M | 7m58s | 6.3G | |
| 2026-10-01 10:53 | v26.10.01 | linux linux-lts | zstd L3 -b 1M | 7m37s | 6.3G | |
| 2026-10-01 07:15 | v26.10.01 | linux linux-lts | zstd L3 -b 1M | 8m3s | 6.3G | |
| 2026-09-28 13:03 | v26.10.01 | linux linux-lts | zstd L3 -b 1M | 8m39s | 6.3G | |
| 2026-09-28 10:47 | v26.10.01 | linux linux-lts | zstd L3 -b 1M | 8m24s | 6.3G | |
| 2026-09-28 09:36 | v26.10.01 | linux linux-lts | zstd L3 -b 1M | 9m6s | 6.3G | |
| 2026-09-28 08:57 | v26.10.01 | linux linux-lts | zstd L3 -b 1M | 7m30s | 6.3G | |
| 2026-09-28 06:59 | v26.09.28 | linux linux-lts | zstd L3 -b 1M | 8m3s | 6.3G | |
| 2026-09-24 07:56 | v26.09.24 | linux linux-lts | zstd L3 -b 1M | 7m45s | 6.3G | |
| 2026-09-15 08:35 | v26.09.15 | linux linux-lts | zstd L3 -b 1M | 7m21s | 6.3G | |
| 2026-09-14 07:16 | v26.09.14 | linux linux-lts | zstd L3 -b 1M | 8m31s | 6.3G | |
| 2026-09-14 06:52 | v26.09.14 | linux-lts linux-zen | zstd L3 -b 1M | 8m43s | 6.3G | |
| 2026-09-12 08:41 | v26.09.12 | linux linux-lts | zstd L3 -b 1M | 8m6s | 6.3G | |
| 2026-09-11 18:41 | v26.09.11 | linux linux-lts | zstd L3 -b 1M | 8m5s | 6.2G | |
| 2026-09-08 06:08 | v26.09.08 | linux-cachyos linux-zen | zstd L3 -b 1M | 9m3s | 6.3G | |
| 2026-09-05 07:45 | v26.09.05 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m46s | 6.3G | |
| 2026-09-02 11:21 | v26.09.02 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m55s | 6.2G | |
| 2026-08-28 10:27 | v26.09.01 | linux-cachyos linux-zen | zstd L3 -b 1M | 9m4s | 6.2G | |
| 2026-08-27 07:15 | v26.08.27 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m33s | 6.2G | |
| 2026-08-25 06:53 | v26.08.25 | linux-cachyos linux-zen | zstd L3 -b 1M | 9m23s | 6.2G | |
| 2026-08-25 06:39 | v26.08.25 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m59s | 6.2G | |
| 2026-08-24 06:50 | v26.08.24 | linux-cachyos linux-zen | zstd L3 -b 1M | 9m0s | 6.2G | |
| 2026-08-23 08:31 | v26.08.23 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m48s | 6.2G | |
| 2026-08-23 06:28 | v26.08.23 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m54s | 6.2G | |
| 2026-08-22 11:55 | v26.08.22 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m53s | 6.2G | |
| 2026-08-22 11:06 | v26.08.22 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m32s | 6.2G | |
| 2026-08-20 06:57 | v26.08.20 | linux-cachyos linux-zen | zstd L3 -b 1M | 9m4s | 6.2G | |
| 2026-08-18 08:29 | v26.08.18 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m17s | 6.2G | |
| 2026-08-14 19:44 | v26.08.14 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m37s | 6.2G | |
| 2026-07-21 06:11 | v26.07.21 | linux-cachyos linux-zen | zstd L3 -b 1M | 9m6s | 6.1G | |
| 2026-07-19 10:48 | v26.07.19 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m40s | 6.1G | |
| 2026-07-16 07:51 | v26.07.16 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m22s | 6.1G | |
| 2026-06-30 13:25 | v26.07.01 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m13s | 6.1G | |
| 2026-06-29 21:07 | v26.06.29 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m49s | 6.1G | |
| 2026-06-29 10:31 | v26.06.29 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m35s | 6.1G | |
| 2026-06-29 08:00 | v26.06.29 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m41s | 6.1G | |
| 2026-06-28 11:10 | v26.06.28 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m10s | 6.1G | |
| 2026-06-27 11:54 | v26.06.27 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m21s | 6.1G | |
| 2026-06-26 10:01 | v26.06.26 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m40s | 6.1G | |
| 2026-06-25 09:08 | v26.06.25 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m0s | 6.1G | |
| 2026-06-25 08:47 | v26.06.25 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m13s | 6.1G | |
| 2026-06-24 15:46 | v26.06.24 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m31s | 6.1G | |
| 2026-06-23 15:15 | v26.06.23 | linux-cachyos linux-zen | zstd L3 -b 1M | 9m59s | 6.1G | |
| 2026-06-19 18:47 | v26.06.19 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m24s | 6.1G | |
| 2026-06-19 10:13 | v26.06.19 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m5s | 6.1G | |
| 2026-06-19 07:01 | v26.06.19 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m23s | 6.1G | |
| 2026-06-18 15:32 | v26.06.18 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m49s | 6.1G | |
| 2026-06-17 21:16 | v26.06.17 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m20s | 6.1G | |
| 2026-06-17 15:14 | v26.06.17 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m54s | 6.1G | |
| 2026-06-14 07:55 | v26.06.14 | linux-cachyos linux-zen | zstd L3 -b 1M | 9m41s | 6.1G | |
| 2026-06-14 06:42 | v26.06.14 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m32s | 6.1G | |
| 2026-06-12 20:30 | v26.06.12 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m38s | 6.1G | |
| 2026-06-12 18:07 | v26.06.12 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m5s | 6.1G | |
| 2026-06-11 08:35 | v26.06.11 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m25s | 6.1G | |
| 2026-06-11 08:13 | v26.06.11 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m27s | 6.1G | |
| 2026-06-11 07:17 | v26.06.11 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m50s | 6.1G | |
| 2026-06-10 23:49 | v26.06.10 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m49s | 6.1G | |
| 2026-06-10 21:35 | v26.06.10 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m56s | 6.1G | |
| 2026-06-09 21:05 | v26.06.09 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m26s | 6.1G | |
| 2026-06-09 20:22 | v26.06.09 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m44s | 6.1G | |
| 2026-06-09 19:55 | v26.06.09 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m47s | 6.1G | |
| 2026-06-07 19:48 | v26.06.07 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m26s | 6.1G | |
| 2026-06-07 16:30 | v26.06.07 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m29s | 6.1G | |
| 2026-06-07 12:13 | v26.06.07 | linux-lts linux-zen | zstd L3 -b 1M | 6m52s | 5.5G | |
| 2026-06-07 11:07 | v26.06.07 | linux-lts linux-zen | zstd L3 -b 1M | 7m2s | 5.5G | |
| 2026-06-07 09:01 | v26.06.07 | linux-cachyos-bore linux-lts | zstd L3 -b 1M | 6m40s | 4.7G | |
| 2026-06-07 08:23 | v26.06.07 | linux-cachyos-bore linux-lts | zstd L3 -b 1M | 7m27s | 6.1G | |
| 2026-06-07 07:58 | v26.06.07 | linux-cachyos linux-lts | zstd L3 -b 1M | 7m33s | 6.1G | |
| 2026-06-07 05:48 | v26.06.07 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m45s | 6.1G | |
| 2026-06-07 05:33 | v26.06.07 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m34s | 6.1G | |
| 2026-06-06 15:26 | v26.06.06 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m33s | 6.1G | |
| 2026-06-06 08:14 | v26.06.06 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m39s | 6.1G | |
| 2026-06-06 07:35 | v26.06.06 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m26s | 6.1G | |
| 2026-06-05 20:10 | v26.06.05 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m20s | 6.2G | |
| 2026-06-04 19:36 | v26.06.04 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m36s | 6.3G | |
| 2026-06-04 11:46 | v26.06.04 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m54s | 6.3G | |
| 2026-06-04 11:35 | v26.06.04 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m30s | 6.3G | |
| 2026-06-04 11:11 | v26.06.04 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m40s | 6.3G | |
| 2026-06-04 10:20 | v26.06.04 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m24s | 6.3G | |
| 2026-06-04 09:30 | v26.06.04 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m36s | 6.3G | |
| 2026-06-04 06:40 | v26.06.04 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m24s | 6.3G | |
| 2026-06-02 12:34 | v26.06.02 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m32s | 6.3G | |
| 2026-06-01 05:42 | v26.06.01 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m24s | 6.3G | |
| 2026-05-31 16:51 | v26.05.31 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m21s | 6.3G | |
| 2026-05-31 15:11 | v26.05.31 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m52s | 6.3G | |
| 2026-05-31 14:53 | v26.05.31 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m21s | 6.3G | |
| 2026-05-31 14:33 | v26.05.31 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m9s | 6.3G | |
| 2026-05-31 14:11 | v26.05.31 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m46s | 6.3G | |
| 2026-05-31 13:37 | v26.05.31 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m17s | 6.3G | |
| 2026-05-31 13:04 | v26.05.31 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m47s | 6.3G | |
| 2026-05-31 12:28 | v26.05.31 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m21s | 6.3G | |
| 2026-05-31 07:07 | v26.05.31 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m4s | 6.3G | |
| 2026-05-30 16:47 | v26.05.30 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m41s | 6.3G | |
| 2026-05-30 12:18 | v26.05.30 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m18s | 6.2G | |
| 2026-05-29 22:40 | v26.05.29 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m29s | 6.2G | |
| 2026-05-29 13:22 | v26.05.29 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m22s | 6.2G | |
| 2026-05-29 12:43 | v26.05.29 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m31s | 6.2G | |
| 2026-05-29 07:55 | v26.05.29 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m8s | 6.2G | |
| 2026-05-28 22:36 | v26.05.28 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m12s | 6.2G | |
| 2026-05-28 18:54 | v26.05.28 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m12s | 6.2G | |
| 2026-05-28 18:28 | v26.05.28 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m11s | 6.2G | |
| 2026-05-28 17:37 | v26.05.28 | linux-cachyos linux-zen | zstd L3 -b 1M | 6m57s | 6.2G | |
| 2026-05-28 15:33 | v26.05.28 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m51s | 6.1G | |
| 2026-05-28 13:52 | v26.05.28 | linux-cachyos linux-zen | zstd L3 -b 1M | 8m16s | 6.1G | |
| 2026-05-28 11:58 | v26.05.28 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m3s | 6.1G | |
| 2026-05-28 11:27 | v26.05.28 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m20s | 6.1G | |
| 2026-05-28 10:52 | v26.05.28 | linux-cachyos linux-zen | zstd L3 -b 1M | 7m43s | 6.1G | |
| 2026-05-28 10:40 | v26.05.28 | linux-cachyos linux-zen | zstd L6 -b 1M | 8m4s | 5.9G | |
| 2026-05-28 09:22 | v26.05.28  | linux-cachyos linux-zen    | zstd L6 -b 1M  | (pre)    | 5.9 GB   | first multi-kernel build (manual entry)  |

## Calamares Installs

| When             | ISO        | Target            | Duration | mkinitcpio passes | Notes                                       |
|------------------|------------|-------------------|----------|---------------------|---------------------------------------------|
| 2026-12-31 06:42 | v27.01.05 | metal-B | 3m15s | - | UEFI/systemd-boot on the second SSD next to a real Windows 11, F2FS + swap file, German, Belgian keyboard; hibernate good; kiro-audit 146/0/0 |
| 2026-12-31 06:42 | v27.01.05 | QEMU | 20m40s | - | BIOS/GRUB, erase disk, F2FS + swap file, English; hibernate good; PC busy (4 VMs); kiro-audit 147/0/0 |
| 2026-12-31 06:42 | v27.01.05 | QEMU | 20m47s | - | UEFI/systemd-boot, install alongside another Linux, ext4, no swap, English; PC busy (4 VMs); kiro-audit 146/0/0 |
| 2026-12-30 17:20 | v27.01.04 | metal-B | 3m19s | - | UEFI/systemd-boot on the second SSD next to a real Windows 11 with BitLocker, ext4 + hibernate swap, French, Belgian keyboard; kiro-audit 145/0/0 |
| 2026-12-30 15:18 | v27.01.04 | QEMU | 8m57s | - | BIOS/GRUB, erase disk, xfs, no swap, English; Ohmychadwm login; PC busy; kiro-audit 146/0/0 |
| 2026-12-30 15:06 | v27.01.04 | QEMU | 7m4s | - | UEFI/systemd-boot on the second disk next to a pretend Windows, btrfs, no swap, English; PC busy; kiro-audit 146/0/0 |
| 2026-11-24 20:28 | v26.11.24 | Medion | 5m30s | 2 | Medion — real metal BIOS/GRUB (Calamares Tweak Tool), boot line 5 (fallback linux-lts), ext4 + hibernate swap, unencrypted, English (encryption + French missed, redo planned); kiro-audit 140/0/0 |
| 2026-11-24 18:26 | v26.11.24 | MSI | 8m3s | 2 | MSI — real metal UEFI/systemd-boot, boot line 3 (kiro-hwd → nvidia-580xx + prime, online over Wi-Fi), xfs + hibernate swap, German; kiro-audit 139/0/0 |
| 2026-11-24 15:56 | v26.11.24 | metal-B | 4m2s | 2 | metal-B — real metal UEFI/systemd-boot, LUKS2 + btrfs + swap file, Dutch (nl_BE, be keyboard), free entry; kiro-audit 144/0/0 |
| 2026-11-21 08:09 | v26.11.21 | metal-A | 3m40s | 2 | v26.11.21 kernel-pair test, live-booted from the `linux-lts` free-driver line (`driver=free`), no NVIDIA. UEFI, systemd-boot, erase disk, ext4. 43 jobs, none failed. bootctl: lts default (kiro-0), cachyos kiro-1. nouveau + NVK (zink). Timed from Calamares.log. kiro-audit 138 PASS / 0 WARN / 0 FAIL |
| 2026-11-21 07:31 | v26.11.21 | metal-A | 3m46s | 2 | v26.11.21 kernel-pair test (linux-cachyos + linux-lts) on real metal (i7-7700K, RTX 2060, SATA SSD), NVIDIA kept. UEFI, systemd-boot, erase disk, ext4, zram. 43 jobs, none failed. Timed from the first to the last job in Calamares.log (Calamares was open an hour before). kiro-audit 140 PASS / 0 WARN / 0 FAIL |
| 2026-11-21 06:15 | v26.11.21 | vm | 3m55s | 2 | v26.11.21 kernel-pair test (linux-cachyos + linux-lts), VB VM. UEFI, systemd-boot, ext4. bootctl: cachyos default (sort-key kiro-0), lts kiro-1, timeout 5; vbox modules for both kernels; no failed units. Timed from Calamares.log |
| 2026-11-07 16:47 | v26.11.07 | metal-A | 3m37s | 2 | v26.11.07 13:07 build, NVIDIA entry (`driver=nonfree`) on real metal (i7-7700K, RTX 2060, SATA SSD). UEFI, systemd-boot, erase disk, ext4, zram. 42 jobs, none failed. Timed from Calamares.log. kiro-audit 131 PASS / 0 WARN / 0 FAIL |
| 2026-10-25 06:26 | v26.10.25 | metal-B | 4m06s | 2 | Production v26.10.25 script build, release dry run on real metal (i7-7700K, HD 630, SATA SSD). UEFI, systemd-boot, erase disk, ext4 + swapfile, zram. 42 jobs, all exit 0. Timed from Calamares.log. kiro-audit 131 PASS / 0 WARN / 0 FAIL |
| 2026-10-24 12:28 | v26.10.24 | vm | 4m29s | 2 | Production v26.10.24 script build, VB VM live session. UEFI, systemd-boot, erase disk, btrfs (@ subvolumes) + swap partition, zram. 43 jobs, completion succeeded. Timed from live session.log. kiro-audit 132 PASS / 0 WARN / 0 FAIL |
| 2026-10-18 12:31 | v26.10.18 | vm | 2m36s | 2 | VB VM, production KIB build (i3 + xfce, lean selection), default ext4, UEFI |
| 2026-10-18 11:25 | v26.10.18 | vm | 4m0s | 2 | Production v26.10.18 script build (xfce+ohmychadwm, default xfce): first ISO with the edition split + SDDM preselect promoted from -next. UEFI, systemd-boot, erase disk, ext4, zram swap, kernel linux primary. kiro-audit 131 PASS / 0 FAIL |
| 2026-10-18 10:57 | v26.10.18 | vm | 2m45s | 2 | -next v26.10.18 KIB-nemesis lean test (xfce+qtile, default xfce, apps deselected). UEFI, systemd-boot, erase disk, ext4, zram swap, driver=free, kernel linux primary. kiro-audit 122 PASS / 3 FAIL (bluetooth, ananicy-cpp: deselected, expected) |
| 2026-09-29 09:03 | v26.10.01 | vm | 4m43s | 2 | kvm-vm (VirtualBox) — UEFI/systemd-boot, erase disk, JFS root unencrypted + zram swap, driver=free; live-booted linux-lts → primary-kernel linux-lts (sort-key kiro-0, default entry), linux + linux-lts installed |
| 2026-09-19 07:15 | v26.09.19 | vm | 3m28s | 2 | kvm-vm (VirtualBox) — test build, UEFI/GRUB (grub-install x86_64-efi, bootloader-id kiro; BootCurrent = kiro on the ESP), no systemd-boot loader entries; grub.cfg lists linux + linux-lts, ext4 unencrypted |
| 2026-09-13 07:51 | v26.09.13 | vm | 3m55s | 2 | kvm-vm (VirtualBox) — BIOS/GRUB, ext4 unencrypted, linux-lts + linux-cachyos; kiro-audit 133/0/0 |
| 2026-06-09 21:52 | v26.06.09 | Medion | 5m58s | 2 | Medion — real metal BIOS/grub; new kiro_bootloader GRUB branch ran (grub-install i386-pc -> /dev/sda, SUCCESS); Fermi on nouveau |
| 2026-06-09 21:48 | v26.06.09 | metal-A | 3m21s | 2 | metal-A — real metal UEFI/systemd-boot; new Calamares modules ran; kiro-audit 135/0/0 |
| 2026-06-09 21:48 | v26.06.09 | metal-B | 4m21s | 2 | metal-B — real metal UEFI/systemd-boot; new Calamares modules ran; kiro-audit 139/0/0 |
| 2026-06-08 16:44 | v26.06.08 | metal-B | 3m19s | 2 | metal-B — real metal (UEFI/systemd-boot); grub + kiro-bootloader-grub + spice all stripped, kiro-audit 135/0/0 |
| 2026-06-08 16:31 | v26.06.08 | metal-A | 3m20s | 2 | metal-A — real metal (UEFI/systemd-boot); grub + kiro-bootloader-grub + spice all stripped, kiro-audit 135/0/0 |
| 2026-06-08 16:16 | v26.06.08 | Medion | 5m54s | 2 | Medion — real metal (BIOS/grub); kiro-audit GRUB boot-safety PASS |
| 2026-06-08 15:34 | v26.06.08 | kvm-vm | 2m27s | 2 | KVM (BIOS/grub) |
| 2026-06-07 21:00 | v26.06.07 | metal-B | 3m16s | 2 | line 2 nonfree (nvidia kept), Intel HD630, v26.06.07 19:40/cfg26.06-08 release ISO |
| 2026-06-07 20:47 | v26.06.07 | metal-A | 3m30s | 2 | line 1 free, Intel HD630, v26.06.07 19:40/cfg26.06-08 release ISO |
| 2026-06-01 07:45 | v26.06.01 | metal-A | 3m47s | 2 | bare-metal install |
| 2026-06-01 07:27 | v26.06.01 | metal-B | 6m1s | 2 | metal-B reinstall test |
| 2026-06-01 07:23 | v26.06.01 | Medion | 5m53s | 2 | MEDION P7624, BIOS, nouveau |
| 2026-05-28 19:27 | v26.05.28 | metal-A (bare metal) | 3m11s | 2 | fresh install — kiro-audit 130/0/0 |
| 2026-05-28 15:57 | v26.05.28 | metal-B (bare metal) | 3m12s | 2 | post-ppd-pin fix |
| 2026-05-28 10:55 | v26.05.28 | metal-B (bare metal) | 123m28s* | 2 | second physical machine; *duration includes wizard-UI time (mkinitcpio pass count is the relevant install-execution metric — 2 passes, identical to post-fix VM) |
| 2026-05-28 08:43 | v26.05.28  | VirtualBox VM     | ~3 min   | 2                   | post-fix: cmdline + hook suppression in place |
| 2026-05-28 07:21 | v26.05.28  | VirtualBox VM     | ~4 min   | 10                  | baseline: cmdline-dup bug + 5× mkinitcpio churn |

---

## How rows get added

- **ISO Builds** — [`build-scripts/build-the-iso.sh`](build-scripts/build-the-iso.sh) captures start epoch in `main()`, calls `record_build_time()` after `create_checksums`, and inserts a row at the top of the table. Squashfs setting is read live from `archiso/profiledef.sh`. Failure is non-fatal (logs a warning, build still succeeds).
- **Calamares Installs** — run [`build-scripts/record-install-time.sh`](build-scripts/record-install-time.sh) after each test install. It SSHes into the target, reads `/var/log/Calamares.log` (first/last timestamp = duration; `==> Building image` count = mkinitcpio passes), reads ISO version from `/etc/dev-rel`, and prepends a row. No kiro_final / package-rebuild needed — Calamares already timestamps every log line, so the data is right there. Usage:
  ```bash
  bash build-scripts/record-install-time.sh vm                          # VirtualBox guest on port 2020
  bash build-scripts/record-install-time.sh metal-A --notes "bare metal" # named host
  bash build-scripts/record-install-time.sh metal-B  --notes "post-fix"   # named host
  bash build-scripts/record-install-time.sh vm     --dry-run            # print, don't write
  ```
