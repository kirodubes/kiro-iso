# Distro Testing Log

Results of boot and install testing for kiro-iso builds. Newest first.

> **Test machines** are recorded under generic labels — `metal-A` / `metal-B` (bare metal, UEFI / systemd-boot), `Medion` (bare metal, BIOS / grub, legacy NVIDIA), `metal-D` (bare-metal desktop, UEFI, modern NVIDIA RTX 3070; **live ISO only, never installed on**), `Yoga` (Lenovo Yoga hybrid laptop, UEFI, Intel HD 620 + AMD Radeon R5 M330), `MSI` (MSI GP73 Optimus laptop, UEFI, Intel UHD 630 + NVIDIA GTX 1050 Ti Mobile), `kvm-vm` and `<vm-host>` (virtual machines). Real hostnames and network addresses are deliberately not recorded in this repo; use the same labels for new entries.

---

## 2026-12-31 (build 10:05) — v27.01.07, **`linux-cachyos` + `linux-lts`**, QEMU (**UEFI and BIOS**) and four computers (MSI, riker, picard **UEFI**, Medion **BIOS**): **release check**, **kiro-audit 0 WARN / 0 FAIL on all six**

New since v27.01.06: kiro-hwd 26.12-04, kiro-calamares-config 26.12-26, kiro-xfce 26.12-13, ArchLinux Tweak Tool 26.12-50. Each install is a combination we did not have yet.

| | QEMU, UEFI | QEMU, BIOS | MSI (Intel UHD 630 + GTX 1050 Ti) | riker (RTX 2060, three screens) | picard (Intel HD 630), Windows 11 on the first SSD | Medion (2011, HD 3000 + GT 620M) |
|---|---|---|---|---|---|---|
| **Boot line** | default | default | 3, auto-detect | 2, NVIDIA | 1, free driver | 1, free driver |
| **Install** | "Replace a partition" over an older Kiro, ext4, no swap | "Erase disk", btrfs, everything encrypted, swap with hibernate, GRUB | "Replace a partition" over a Kiro, btrfs, no swap | "Erase disk", XFS, swap without hibernate, GRUB | partitions by hand: btrfs, XFS for `/home`, swap; Dutch | "Erase disk", **F2FS**, swap file, GRUB |
| **Install time** | 21 min (PC busy) | 18 min (PC busy) | 9 min, with the driver download | 3 min 38 s | 3 min 14 s | 6 min |
| **Start** | 6 s | 20 s | 28 s | 32 s, 16 s of it firmware | 24 s, 10 s of it firmware | 9 s |
| **Sleep** | - | - | twice, good | with fastcompmgr and with picom, good | - | good |
| **Hibernate** | no swap | same session back, one password | no swap | not offered, as chosen | same session back | same session back |
| **kiro-audit** | 146 / 0 / 0 | 153 / 0 / 0 | 147 / 0 / 0 | 147 / 0 / 0 | 147 / 0 / 0 | 146 / 0 / 0 |

- **"Replace a partition":** the entries and kernels of the replaced Kiro are gone from the boot menu, in QEMU and on the MSI.
- **NVIDIA:** on the MSI the installer chose the 580xx driver by itself, `prime-run` uses the card. On the Medion `kiro-hwd` keeps the free driver, which is right for that card.
- **Windows on picard:** partition table, boot files and start of `C:` identical, one line in Kiro's menu.
- **Ohmychadwm on riker and the MSI:** every icon in the bar, a battery icon on the laptop, automatic lock works, all three screens come back after sleep with picom.
- **Lock screen:** a notification that arrives while it is locked is not shown.
- **In QEMU:** the XFCE menu shows all 13 Kiro Apps without scrolling, Claude Setup installs both parts in one go.
- **Small faults, none new on this ISO, all on the TODO:** a swap partition made by hand gets no `resume=` (picard hibernates anyway); a keyboard without a text console version, such as English (Australia), gives US keys
  on the text console; ArchLinux Tweak Tool offers `nvidia-prime` to cards on the free driver; one small helper stays after logging out of Ohmychadwm.
- **Not tested:** starting Windows from the menu with this ISO, Secure Boot, the LTS kernel.

## 2026-12-31 (build 07:35) — v27.01.06, **`linux-cachyos` + `linux-lts`**, QEMU (**UEFI and BIOS**), MSI, riker and Yoga (**UEFI**): **kiro-audit 0 WARN / 0 FAIL on all three computers**

New since v27.01.05: ArchLinux Tweak Tool 26.12-49, kiro-hwd 26.12-03, kiro-news 26.12-68. Nothing else differs.

| | QEMU, UEFI | QEMU, BIOS | MSI (Intel UHD 630 + GTX 1050 Ti Mobile) | riker (RTX 2060, three screens) |
|---|---|---|---|---|
| **Boot line** | default | default | 1, free driver, over Wi-Fi | 2, NVIDIA |
| **Install** | English, "Erase disk", ext4, no swap, systemd-boot | English, "Erase disk", btrfs, swap file, GRUB | English, Belgian keyboard, "Erase disk", **F2FS**, swap file, systemd-boot | English, Belgian keyboard, "Erase disk", **encrypted (LUKS2) F2FS**, swap file, systemd-boot |
| **Install time** | 13 min (PC busy) | 7 min 34 s | 4 min 15 s | 3 min 45 s |
| **Swap file** | - | 8 GB, active | 8 GB, active | 8 GB, active |
| **Hibernate** | not tested | same session back | not tested | same session back, open window included |
| **Fonts** | all | 1121 | - | 1121 |
| **kiro-audit** | 145 PASS | 147 PASS | 145 / 0 / 0, with the NVIDIA driver 146 / 0 / 0 | 149 / 0 / 0 |

- **QEMU:** the only failed service was the one of the test kit that does the automatic installation, it is not on the ISO.
- **Fault found on the MSI:** "Install the NVIDIA driver" in ArchLinux Tweak Tool updated the system and then installed no driver, because `libxnvctrl` on the ISO conflicts with the 580xx driver of
  older cards (about GTX 700 to 1000). Repaired in **kiro-hwd 26.12-04**, not on this ISO. With it the button installed 580.196.11, and `prime-run` uses the NVIDIA card after a restart.
- **Repair from the stick, on riker:** boot loader, both kernels and all boot entries removed from the encrypted system, then Kiro Chroot from the live session, choice 1. It found and unlocked the disk, put
  everything back and updated 22 packages in 6 minutes; the PC started from its own disk again.
- **Yoga (Intel HD 620 + AMD Radeon R5 M330), "Replace a partition" twice**, with the installer parts of kiro-calamares-config-next `bd5c15d` in the live session: btrfs over NixOS (9 min), then XFS over
  that Kiro (9 min). The second one removed the 2 boot entries and the kernels of the replaced Kiro, the 6 NixOS entries stayed. Starts in 17 s, both graphics chips work, hibernate brings the same
  session back, kiro-audit 146 / 0 / 0. **The ISO itself does not have this repair:** there the dead entries stay in the menu.
- **mmc (Intel NUC5i7RYB, Iris 6100, SATA SSD, UEFI):** Dutch (Belgium), Belgian keyboard, "Erase disk", ext4, swap partition with hibernate (8.8 GB), systemd-boot. Installed in about 5 minutes, no installer
  errors, no failed services, hibernate brings the same session back (woken over the network). VLC decodes H.264 on the graphics chip, Bluetooth headphones connect with AAC. **kiro-audit not run there.**
- **Small new things, in QEMU:** Super + X twice opens one menu, Super + Ctrl + Shift + V opens Virtual Machine Tweak Tool, `kiro-audit` speaks Dutch.

## 2026-12-31 (build 06:17) — v27.01.05, **`linux-cachyos` + `linux-lts`**, QEMU (**UEFI and BIOS**) and picard (**UEFI**, next to a real Windows 11): **kiro-audit 0 WARN / 0 FAIL on all three**

New since v27.01.04: calamares r38-18 and kiro-calamares-config 26.12-25 (F2FS, "Windows first" is forgotten), kiro-system-files 26.12-43, ArchLinux Tweak Tool 26.12-47. Same package set.

| | QEMU, UEFI | QEMU, BIOS | picard (Intel HD 630), Windows 11 on the first SSD |
|---|---|---|---|
| **Install** | English, "Install alongside" an existing Linux, ext4, no swap, systemd-boot | English, "Erase disk", **F2FS**, swap file, GRUB | German, Belgian keyboard, "Erase disk" on the second SSD, **F2FS**, swap file, systemd-boot |
| **Install time** | 20 min 47 s (PC busy, 4 VMs) | 20 min 40 s (PC busy, 4 VMs) | 3 min 15 s |
| **First start** | 7 s | 6 s | 23 s, 10 s of it firmware |
| **Swap file** | - | 8 GB, active, pinned | 8 GB, active, pinned |
| **Hibernate** | not tested | same session back | same session back, open terminal included |
| **Fonts** | 1121 | 1121 | 1121 |
| **Login** | Xfce | Xfce | Xfce and Ohmychadwm, every icon in the bar |
| **Failed services** | 0 | 0 | 0 |
| **kiro-audit** | 146 / 0 / 0 | 147 / 0 / 0 | 146 / 0 / 0 |

- **"Install alongside":** the old Linux partition went from 58 to 29 GB, a 300 MB file on it is unchanged. This choice has no list of file systems, it always makes ext4.
- **"Windows first" from an earlier installation:** set on picard before the install, gone after it. Kiro starts by itself, Windows is in the menu.
- **Windows SSD afterwards:** boot files, partition table and start of `C:` identical.
- **Wake-up from hibernate on picard:** the kernel reports a timeout of the onboard sound chip (ALC1220); sound still plays on it.
- **"Replace a partition" with F2FS:** good on Kiro-next v26.12.31 in QEMU, which has the same installer code (`kiro-audit` 146 / 0 / 0).
- **Not tested with this ISO:** starting Windows from the menu, NVIDIA, encryption, a real BIOS computer.

## 2026-12-30 (build 14:55) — v27.01.04, **`linux-cachyos` + `linux-lts`**, picard, **UEFI / systemd-boot**, next to a real Windows 11: **release check, part 2**, **kiro-audit 145 / 0 / 0**

| | picard (Intel HD 630), Windows 11 Pro with BitLocker on the first SSD |
|---|---|
| **Install** | French, Belgian keyboard, "Erase disk" on the second SSD, ext4, swap with hibernate |
| **Install time** | 3 min 19 s |
| **The question before Windows is erased** | asked on the Windows SSD, in French; "Retour" goes back; no question on the SSD with only Linux |
| **Windows SSD afterwards** | boot files, partition table and start of `C:` identical |
| **Windows from the menu** | starts; BitLocker asks for its key after the change, stays on |
| **Graphics, sound, network, fonts** | good, 1121 fonts |
| **Sleep and hibernate** | both good, the session comes back |
| **Failed services** | 0 |

- **Found:** with systemd-boot, "Windows starts by itself" (`kiro-windows-menu --windows-first`) is stored in the computer, so it survives a new installation: the new Kiro
  started Windows first. `--linux-first` says it worked there, but changes nothing. By hand: `sudo bootctl set-default ""`. Kiro stays in the menu, so nobody is locked out.
- **Not tested with this ISO:** encryption, NVIDIA, a real BIOS computer.

## 2026-12-30 (build 14:55) — v27.01.04, **`linux-cachyos` + `linux-lts`**, QEMU, **UEFI and BIOS**: **release check, part 1**, **kiro-audit 146 / 0 / 0 on both**

| | UEFI, next to Windows | BIOS |
|---|---|---|
| **Install** | English, "Erase disk" on the second disk, btrfs, no swap, systemd-boot | English, "Erase disk", xfs, no swap, GRUB |
| **Install time** (PC busy) | 7 min 4 s | 8 min 57 s |
| **Windows disk** (a pretend Windows) | boot files, start of `C:` and partition table identical | - |
| **Windows in the menu** | yes | - |
| **Fonts after the install** | 1121 | 1121 |
| **Login** | Xfce | Ohmychadwm: every icon in the bar |
| **Failed services** | 0 | 0 |
| **kiro-audit** | 146 / 0 / 0 | 146 / 0 / 0 |

- **The question before Windows is erased:** on the first installer start after booting, "Replace" on `C:`, while the partition list was read again and again: it asks. The same installer code
  (calamares-next r38-16) was tried on picard with a real Windows 11, BitLocker and two equal SSDs; the later repair (r38-17) only in QEMU.
- `amd-ucode` in the installer is 20261224-1, Arch has -2: the microcode inside is identical.
- A real computer and a second language: see part 2.

## 2026-12-26 — v27.01.01, **`linux-cachyos` + `linux-lts`**, three bare-metal **UEFI** computers (Yoga, picard, riker): **release check**, **kiro-audit 0 WARN / 0 FAIL on all three**

These installs were done with the first v27.01.01 build. The ISO was then built once more, only to take in ArchLinux Logout 26.12-09
(the installs had 26.12-07).

**The final ISO (build 11:05) on riker:** live on the NVIDIA line with three screens, then a full install in Italian, xfs, swap without hibernate,
systemd-boot: 3 min 37 s, no errors, **kiro-audit 145 / 0 / 0**. The logout menu darkens all three screens on Xfce and Ohmychadwm, and Escape closes it.

**The final ISO without UEFI (VM):** German, GRUB, LUKS2 encryption, ext4, swap: installs without errors, asks the passphrase once, and reaches the login screen
twice out of two, **kiro-audit 150 / 1 / 0**. The one warning is the VM itself: it got fewer processors after the install.

| | Yoga | picard | riker |
|---|---|---|---|
| **Graphics** | Intel HD 620 + AMD R5 M330 without outputs | Intel HD 630 | NVIDIA RTX 2060, three screens |
| **Live menu** | Intel / AMD line | Intel / AMD line | NVIDIA line |
| **Install** | Spanish, btrfs, swap with hibernate, systemd-boot, Wi-Fi | French, ext4, swap, GRUB through the Calamares Tweak Tool | English, ext4, swap with hibernate, systemd-boot |
| **Install time** | 7 min 44 s | 2 min 57 s | 3 min 20 s |
| **X.Org 26.1 fix** | active (`AutoAddGPU` off) | "not needed" | "not needed" |
| **Five restarts** | 5 / 5, 15.4-15.6 s | 5 / 5, 17.9-18.0 s | 5 / 5, 24.0-24.1 s |
| **Sleep** | hibernate | suspend | hibernate and suspend |
| **kiro-audit** | 147 / 0 / 0 | 146 / 0 / 0 | 145 / 0 / 0 |

- **New installer slides and Discover:** good in Spanish, French and English. Nothing of the installer or of Discover stays on the installed system.
- **New live wait for NVIDIA:** the desktop came up on all three screens of riker, 36 s after power-on.
- **Second kernel** (`linux-lts` 6.18.71) on riker: NVIDIA, three screens, no failed units.
- **Desktop test on picard:** Ohmychadwm no failures; Xfce good apart from Super + Q, which is known and accepted.
- Known: a kernel warning from `i915` (`skl_get_cdclk`) after suspend on picard, resume works; on the Yoga the Ethernet tuning rule uses the old
  card name at start-up, so it is not applied, and the network works.
- Not tested in this round: a real BIOS computer, encryption on a real computer, the legacy NVIDIA driver.

## 2026-12-26 (build 08:12) — v26.12.26, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (Yoga, Intel HD 620 + AMD Radeon R5 M330 without outputs): **test build for the X.Org 26.1 fix**, **kiro-audit 145 / 0 / 0**

- **Live, AMD / Intel line:** the desktop comes up. `kiro-xorg-headless-gpu` saw the chip without outputs and switched `AutoAddGPU` off; no crash. Login screen
  at 22.6 s: the 30 s wait for an NVIDIA driver is gone.
- **Install:** German, Belgian keyboard, erase disk, xfs, swap file, no encryption: 8 minutes. `kiro-calamares-config` 26.12-20 (the first picture slides) was put on
  the live session first; slides good in the window and full-screen.
- **Installed:** five starts out of five reach the login screen (15-17 s), X starts at the first try, no crashes, no failed units. Wi-Fi came along by itself.
- Known and harmless: "fsck.xfs: execute failed" once per start, from the initramfs.
- Not tested in this round: other computers, NVIDIA, BIOS. This build is not the release ISO.

## 2026-12-23 (build 16:45) — kiro v26.12.23, **`linux-cachyos` + `linux-lts`**, two real computers + **kvm-vm**: **release check, new installer (calamares r38-10)**, **kiro-audit 0 WARN / 0 FAIL on all four**

| System | Install choices | Result |
|---|---|---|
| metal-B (picard), Intel HD 630, UEFI / systemd-boot | English (US), Belgian keyboard, btrfs, swap file (8 G) + zram | **kiro-audit 146 / 0 / 0**, kiro-verify 0 FAIL |
| riker, NVIDIA RTX 2060, three screens, UEFI / systemd-boot | English (US), Belgian keyboard, xfs, swap partition (17 G) + zram | **kiro-audit 145 / 0 / 0**, kiro-verify 0 FAIL, nvidia-open 620.85.02 |
| kvm-vm, BIOS / grub | Spanish, ext4, no swap partition + zram | **kiro-audit 146 / 0 / 0**, boot 8.8 s |
| kvm-vm, UEFI / systemd-boot | French, ext4, no swap partition + zram | **kiro-audit 145 / 0 / 0**, boot 4.4 s |

- **Installer texts:** the button before the install reads "Retour" (French) and "Regresar" (Spanish).
- **Manual partitioning:** f2fs for `/` and ext4 for `/boot/efi` each give a warning that names the mistake, after Next. It is a
  warning, not a block: OK lets the user continue. The text is in English in the French installer.
- **Partition page:** 20 fresh installer starts (10 BIOS, 10 UEFI), 45 s of quick swap and file system changes each: 20 of 20
  alive, 2,167 choices.
- **Both real computers also started once with linux-lts 6.18.70:** kiro-audit 0 WARN / 0 FAIL, no failed units; back on
  7.4.0-1-cachyos afterwards. No core dumps, no NVIDIA flip timeouts or Xid errors.
- Login sound recorded in both VMs (1.35 s and 1.65 s into the session). Not measured on the real computers.
- Journal: known harmless lines only (TDX, SGX, `gkr-pam`; on riker also the nvidia_drm topology warning, the ucsi_ccg timeout
  and the missing `fsck.xfs`, the disk mounts cleanly).
- Built in 11m44s, sha256 and signature OK, all 33 Kiro packages the newest. Not covered: AMD graphics, laptops, encryption,
  Wi-Fi, suspend.

## 2026-12-23 (build 15:21) — kiro v26.12.23, **`linux-cachyos` + `linux-lts`**, **kvm-vm** (QEMU, UEFI / systemd-boot): replaced by the 16:45 build, **kiro-audit 145 / 0 / 0**

- Replaces the 13:03 build; no shipped source changed in between. Built in 11m10s, sha256 OK, every Kiro package on it is the newest one.
- Install: GPT, ext4, unencrypted, no swap partition + zram (7.7 G), English (US), Belgian keyboard. Installer finished at 15:42
  without errors in its log.
- Installed system: boot 7.5 s, **kiro-audit 145 PASS / 0 WARN / 0 FAIL**, no failed units, no core dumps, kernel 7.4.0-1-cachyos,
  calamares removed by the installer. Journal errors only `TDX not supported` (VM).
- Not covered: BIOS boot of this build (the 13:03 build passed), GPU and hardware.

## 2026-12-23 (build 13:03) — kiro v26.12.23, **`linux-cachyos` + `linux-lts`**, **kvm-vm** (QEMU, BIOS / grub and UEFI / systemd-boot): **partition page crash fixed**, **kiro-audit 146 / 0 / 0** on both

| Boot | Install choices | Result |
|---|---|---|
| BIOS / grub | MSDOS, ext4, swap partition (6 G) + zram | Clean install (13:13 → 13:19), boot 4.8 s, **kiro-audit 146 PASS / 0 WARN / 0 FAIL**, no failed units |
| UEFI / systemd-boot | GPT, btrfs (`@` subvolume), no swap partition + zram | Clean install (13:13 → 13:20), boot 5.6 s, **kiro-audit 146 PASS / 0 WARN / 0 FAIL**, no failed units |

- Replaces the 09:40 build, which carried calamares r38-8 and could crash on the partition page. This one has r38-9;
  every Kiro package on it is the newest one. Built in 10m19s, sha256 OK, not released.
- **Partition page:** 10 fresh installer starts per firmware, 45 s of swap and file system changes at random speed in each:
  20 of 20 alive (1,043 choices BIOS, 1,044 UEFI). Then about 60 more in the installer opened from the desktop icon, and
  the full install continued from there.
- Installed system: kernel 7.4.0-1-cachyos, kiro-system-files 26.12-17 (low-memory policy active with the desktop logged
  in), kiro-xfce 26.12-10, session "Kiro Xfce", English (US). The login sound plays after a cold start on both.
- Journal errors only `TDX not supported` (VM) and `gkr-pam: unable to locate daemon control file`.
- QEMU does not cover GPU or hardware: no bare-metal install of this build yet.

## 2026-12-23 (build 09:40) — kiro v26.12.23, **`linux-cachyos` + `linux-lts`**, **kvm-vm** (QEMU, UEFI): **XFCE sounds (ocean)**, **kiro-audit 0 WARN / 0 FAIL**

- Test ISO, 6.4 GB, built in 14m27s, sha256 OK, not released. kiro-xfce 26.12-10, ocean-sound-theme 6.8.4-1.
- Live session: volume keys, notification and login sound (by command) play once audio is up.
- Installer driven from the host: Erase disk, ext4, user erik, en_US / us. No errors.
- Sound output recorded in the VM (`parec` on the sink monitor): real login after a cold start plays 1.4 s into the
  session; volume keys (10% and Alt 1%) and a notification with a sound hint play; control recording silent.
- "Enable event sounds" off: all silent. `pacman -Rns ocean-sound-theme`: no errors, the freedesktop sounds take over.
- ohmychadwm session: no sounds, volume keys work as before.
- No failed units; journal errors only `TDX not supported` (VM) and `gkr-pam: unable to locate daemon control file`.

## 2026-12-13 (build 12:18) — v26.12.13, **`linux-cachyos` + `linux-lts`**, **kvm-vm** (QEMU/KVM, UEFI / systemd-boot, virtio graphics without GL): **release check + Ctrl+Alt+H promo key**, **kiro-audit 140 / 0 / 0**

| Edition / boot | Install choices | Boot | Result |
|---|---|---|---|
| Kiro default (XFCE, X11), English (US), keyboard us | GPT, ext4, unencrypted, no swap partition + zram (7.7 G) | UEFI / systemd-boot 262.2 (default) | Clean install (Calamares 12:33 → 12:37); **kiro-audit 140 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 4.9 s (2.8 s userspace) |

- **Installed system checked:** `ISO_RELEASE=v26.12.13`, `ISO_BUILD` Sun 13 Dec 12:18, kernel 7.3.8-2-cachyos
  (+ linux-lts 6.18.67), kiro-hwd 26.12-01, kiro-xfce 26.12-06, kiro-system-files 26.12-07; kiro-calamares-config
  removed by kiro_final; `LANG=en_US.UTF-8`, keymap `us`; SDDM session "Kiro Xfce".
- **The build carries the packages v26.12.11 missed:** archlinux-tweak-tool 26.12-15, kiro-calamares-config 26.12-11
  (slideshow icons, Windows Fast Startup check), kiro-dot-files 26.12-01, kiro-system-files 26.12-07 (kiro-audit
  INFO rules), kiro-xfce 26.12-06. Only kiro-news was one step behind on the ISO (26.12-05; 26.12-06 landed at 12:28,
  during the build, text of one news item).
- **Ctrl+Alt+H on the free Kiro XFCE (kiro-xfce 26.12-06), fresh user at first login:** opens the offline
  KiroTux XFCE Premium page in Firefox (the default browser); a second press adds a tab in the same window. With every
  browser's launcher moved aside: the "No web browser found" notification, nothing else opens. With
  kirotux-xfce-premium 26.12-63 installed: the key opens the app at once; its Status page shows the key as
  `kiro-xfce-premium-key` (orange) until the next login, then as `kirotux-xfce-premium` (its own).
- Journal errors: only `virt/tdx: TDX not supported` and `gkr-pam: unable to locate daemon control file`.
- Clears the `/kiro-ready` staleness check for the kiro-iso 2026-12-09 commits, the kiro-calamares-config 2026-12-10/11
  commits and the kiro-system-files 2026-12-11 commits: all in this build.
- QEMU does not cover GPU or hardware; riker (RTX 2060) ran KiroTux XFCE v26.12.13 the same day with nvidia-open
  620.85.02, 0 flip timeouts.

---

## 2026-12-08 (build 21:26) — v26.12.08, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (metal-B, i7-7700K, Intel HD 630): **release check — "Kiro Xfce" default session**, **kiro-audit 140 / 0 / 0**

| Edition / boot | Install choices | Boot | Result |
|---|---|---|---|
| Kiro default (XFCE, X11), English, Belgian keyboard | GPT, **btrfs** (`@` subvolume), unencrypted, swap partition (17 G, `resume=`) + zram (8 G) | UEFI / systemd-boot (default) | Clean install; **kiro-audit 140 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 23.1 s (5.56 s userspace) |

- **Installed system checked:** `ISO_RELEASE=v26.12.08`, `ISO_BUILD` Tue 8 Dec 21:26, kernel 7.3.8-1-cachyos
  (+ linux-lts 6.18.67), kiro-hwd 26.12-01, kiro-xfce 26.12-04, kiro-system-files 26.12-04; `LANG=en_US.UTF-8`,
  keymap `be-latin1` / X11 `be`.
- **The shipped change works:** SDDM `Session=kiro-xfce` on the installed system, so "Kiro Xfce" (kiro-xfce's own
  session) is the default login, not the plain Xfce entry.
- Journal errors: only the known BIOS SGX/TDX notices and `gkr-pam: unable to locate daemon control file`.
- Clears the `/kiro-ready` staleness check: covers kiro-iso dfe01ac / kiro-calamares-config 6997349 (21:22) and the
  2026-12-03…07 kiro-system-files and edition-block commits, all in this build.

---

## 2026-12-01 (build 09:03) — v26.12.02, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (riker, i7-7700K, RTX 2060 with all three screens on it): **release respin check — NVIDIA boot line 2, live + installed**, **kiro-audit 138 / 1 / 0**

| Edition / boot | Install choices | Boot | Result |
|---|---|---|---|
| Kiro default (XFCE, X11), **boot line 2** (`driver=nonfree`), English | GPT, ext4 (`noatime`), unencrypted, zram swap (8 G) | UEFI / systemd-boot 262.2 (default) | Clean install; **kiro-audit 138 PASS / 1 WARN / 0 FAIL**, zero failed units, boot 28.3 s (3.83 s userspace) |

- **Live (line 2):** login screen came up normally (checked on screen; riker's live line 2 has been fine on every
  build since the wait files went in).
- **Installer:** Calamares log "chwd: driver=nonfree, keep the baked NVIDIA driver (kiro-hwd drm-wait)" and wrote the
  udev rule, modules-load.d file, `kiro-hwd-nvidia-drm.target`, display-manager drop-in and `10-kiro-hwd-kms.conf`;
  kiro_final removed all three live-only wait files.
- **Installed:** `MODULES=()`, all four initramfs/UKI initrds 18 MB (no nvidia module), `drm-wait-done` present;
  Xorg on NVIDIA at 6.0 s (`NVIDIA(0)`), RTX 2060 on nvidia-open 620.73.04; 0 "Failed to read display number from
  pipe", 0 flip timeouts.
- **The one WARN is not an ISO issue:** a `pacman -Syyu` after the first boot moved linux-cachyos 7.3.6-3 → 7.3.7-1, so
  the running kernel had no modules dir until the next reboot.
- Journal: the known nvidia-open 620 `drm_sysfs.c:498` WARNING (seen before on 6.18 LTS, now on linux-cachyos 7.3.6
  too; cosmetic), `ucsi_ccg` i2c timeout on the RTX 2060's USB-C controller, USB audio "cannot get freq", gkr-pam.

---

## 2026-12-01 (build 09:03) — v26.12.02, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (metal-B, i7-7700K, Intel HD 630): **release respin check**, **kiro-audit 139 / 0 / 0**

| Edition / boot | Install choices | Boot | Result |
|---|---|---|---|
| Kiro default (XFCE, X11), English, online | GPT, ext4 (`noatime`), unencrypted, zram swap (8 G) | UEFI / systemd-boot (default) | Clean install; **kiro-audit 139 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 21.2 s (2.75 s userspace) |

- **Installed system checked:** `ISO_RELEASE=v26.12.02`, `ISO_BUILD` Tue 1 Dec 08:52, kernel 7.3.6-3-cachyos,
  kiro-hwd 26.11-07, kiro-system-files 26.11-23, kiro-calamares-config removed by kiro_final; keymap `be-latin1` / X11
  `be`; sddm → Xorg → xfce4-session.
- Journal errors: only the known BIOS SGX/TDX notices and `gkr-pam: unable to locate daemon control file`.
- No code changed since the 21:34 build that riker tested on NVIDIA line 2; v26.12.02 carries the same kiro-hwd and
  kiro-calamares-config, so that NVIDIA result carries over. This entry covers the respin itself on Intel graphics.

---

## 2026-12-01 (build 2026-11-30 21:34) — v26.12.01, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (riker, i7-7700K, RTX 2060 with all three screens on it): **release check — NVIDIA boot line 2, live + installed login wait**, **kiro-audit 139 / 0 / 0**

| Edition / boot | Install choices | Boot | Result |
|---|---|---|---|
| Kiro default (XFCE, X11), **boot line 2** (`driver=nonfree`), English | erase disk, GPT, ext4 (EFI 2 G + root), unencrypted | UEFI / systemd-boot (default) | Clean install in 3.5 min (43/43 jobs, 0 errors); **kiro-audit 139 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 28.3 s (3.95 s userspace) |

- **ISO checked first:** `ISO_BUILD` Mon 30 Nov 21:25, kiro-hwd 26.11-07, kiro-calamares-config 26.11-17, calamares
  3.4.2.r20-21, nvidia-open 620.73.04.
- **Live (line 2):** the three live wait files present; NVRM 11.37 s → `kiro-live-nvidia-drm.target` 12.17 s → sddm →
  Xorg on NVIDIA; 0 "Failed to read display number from pipe", 0 flip timeouts.
- **Installer:** Calamares log "chwd: driver=nonfree, keep the baked NVIDIA driver (kiro-hwd drm-wait)"; kiro_final
  removed the live-only wait files.
- **Installed:** `71-kiro-hwd-nvidia-drm.rules`, `modules-load.d/kiro-hwd-nvidia.conf`, `kiro-hwd-nvidia-drm.target`,
  display-manager drop-in, `10-kiro-hwd-kms.conf`, `11-kiro-hwd-flip.conf`, `drm-wait-done`; `MODULES=()`; both
  initramfs images 18 MB with no nvidia module (`sudo lsinitcpio`: only the two modprobe.d files); NVRM 4.19 s →
  target 5.07 s → sddm 5.86 s → Xorg on NVIDIA 6.0 s; 0 pipe errors, 0 flip timeouts.
- Clears the `/kiro-ready` staleness check: the NVIDIA wait commits (kiro-iso 79cba05, kiro-calamares-config cc76804,
  2026-11-30 19:52/19:53) came after the 2026-11-27 round and are covered by this build and test.

---

## 2026-11-27 (build 05:54) — v26.12.01, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (MSI, Intel UHD 630 + GTX 1050 Ti Mobile): **release round 3 — Wi-Fi, boot line 3 (kiro-hwd), Dutch, btrfs, small swap**, **kiro-audit 140 / 0 / 0** — round complete

Choices in order: Wi-Fi from the live tray; boot line 3 (`driver=nonfreechwd`); no Calamares Tweak Tool; Welcome page
Nederlands; Erase disk, btrfs, Swap (no Hibernate).

| Target (MSI) | FS / encryption | Bootloader | Result |
|--------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), boot line 3, **Dutch**, **Wi-Fi** | erase disk, GPT, **btrfs**, unencrypted, **small swap** (8.8 G) | UEFI / systemd-boot (default) | Clean install (kiro-hwd step 3m26s incl. DKMS); **kiro-audit 140 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 31.6 s (6.0 s userspace) |

- **kiro-hwd on the final build:** `kiro-hwd install` in the chroot picked **`nvidia-580xx + prime`** (1c8c on the 580
  list; laptop chassis 10 with an Intel iGPU). Installed `nvidia-580xx-dkms/-utils/-settings` 580.196.07,
  `opencl-nvidia-580xx`, `libva-nvidia-driver`, `nvidia-prime`, `switcheroo-control` (enabled), headers for both
  kernels, `10-kiro-hwd.conf` in `mkinitcpio.conf.d`. No `10-kiro-hwd-nvidia.conf` (Pascal). Global
  `NVreg_DynamicPowerManagement=0x02` present; `nvidia-hibernate/-resume/-suspend` enabled.
- **PRIME offload:** desktop on `Mesa Intel UHD Graphics 630`; `prime-run glxinfo` → `NVIDIA GeForce GTX 1050 Ti`;
  `prime-run vulkaninfo` lists both GPUs. `nvidia-smi`: 580.196.07, P8 at idle; `i915` + `nvidia` loaded.
- **btrfs:** 8 subvolumes, `compress=zstd:3,noatime`; small swap partition (RAM size, ≤ 8 GiB) with `resume=`.
- **Language / network:** `nl_BE.UTF-8`, keymap `be-latin1`; online install over Wi-Fi (`hasInternet: true`), Wi-Fi
  back on its own after the first boot. AUR check on; cachyos-pi-scan and webapp-manager present.
- Journal: only known lines (`gkr-pam`, `wpa_supplicant` multicast, BIOS SGX/TDX notices).

**Round summary (v26.12.01, build 05:54):** upgrade path (metal-A real, metal-B simulated) + 6 installs, all
kiro-audit 0 WARN / 0 FAIL: metal-A line 2 GRUB-UEFI btrfs Italian (141); Medion line 5 BIOS GRUB ext4 French Wi-Fi,
then with LUKS2 (144); Yoga line 4 hibernate Wi-Fi (140, resume works); metal-B offline xfs swap file Spanish
(140, bundled intel-ucode); MSI line 3 kiro-hwd 580xx + prime (140). All 5 boot lines, systemd-boot / GRUB-UEFI /
GRUB-BIOS, ext4 / btrfs / xfs, all 4 swap choices, cable / Wi-Fi / offline, both kernels.
**ISO verification on the main dev machine:** `gpg --verify` → Good signature from "Kiro Signing Key" (primary fingerprint
`D965 8D54 6AD4 8015 CABC 612B 149A BD0C 3A05 63EE`, signed with subkey `…33B7 61B0 EE5A D4FD`); `sha256sum -c` OK.
Open minor findings (none blocking): ohmychadwm Super+F7 → `virtualbox` (not on the ISO); cachyos-pi-scan text stays
English; nvidia-open 620 `drm_sysfs` WARNING on 6.18 LTS (riker); xfce4-notifyd start attempts with no display at a
logout; the "Encrypt system" box is easy to miss (MASTER_TODO P3); MSI hibernate black screen (11-24) narrowed to
NVIDIA 580xx + PRIME (Yoga resumes fine).

---

## 2026-11-27 (build 05:54) — v26.12.01, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (metal-B, Intel HD 630): **release round 2 — offline install, boot line 1, Spanish, xfs, swap file**, **kiro-audit 140 / 0 / 0**

Choices in order: cable plugged in but **disconnected in NetworkManager** in the live session; boot line 1; no
Calamares Tweak Tool; Welcome page Español; Keyboard page (guessed `es`, then changed to `dz`); Erase disk, **xfs**,
**Swap to file**.

| Target (metal-B) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), boot line 1 (open drivers), **Spanish**, **offline** | erase disk, GPT, **xfs**, unencrypted, **swap file** (8 G `/swapfile`) | UEFI / systemd-boot (default) | Clean install; **kiro-audit 140 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 21.9 s (2.9 s userspace) |

- **Offline path proven:** `hasInternet: false` in the install JSON (`requirement "internet" satisfied? false
  mandatory? false`), so no online `-Syu`; the pacman sync DBs are the ISO's (01:59).
- **Bundled microcode (the 6c gate, on metal):** `kiro_ucode` installed **intel-ucode 20261110-1** from the
  kiro-calamares-config bundle and removed `amd-ucode` (20261124-1, the refreshed bundle) as not needed.
- **xfs + swap file:** root `xfs` (`noatime,lazytime,inode64`); `/swapfile` 8 G (0600) in fstab, active next to zram.
  The known cosmetic `fsck.xfs` exit 8 line is in the journal again.
- **Language:** `LANG` and `LC_*` = `es_ES.UTF-8` (Español picked first). **Keyboard `dz`** (Algerian): Calamares
  guessed `es` from the language at 07:30:40, the layout was changed to `dz` on the Keyboard page at 07:30:50 (a
  pick, not a guess). With no console keymap for `dz`, `systemd-vconsole-setup` fails (`loadkeys` exit 1) at boot;
  harmless, a consequence of the choice.
- **Minor, cosmetic:** 10 × "Failed to start XFCE notifications service" (`cannot open display`) at 07:42:31,
  between two sessions: something sent a notification with no X display, D-Bus started xfce4-notifyd, it exited.
  Same on metal-A at a logout. After login xfce4-notifyd runs normally.
- systemd-boot entries: cachyos (default) + lts. AUR check on; cachyos-pi-scan and webapp-manager present. The
  installed system came up on the cable by itself (`Conexión cableada 1`).

---

## 2026-11-27 (build 05:54) — v26.12.01, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (Yoga, Intel HD 620 + AMD Radeon R5 M330): **release round 2 — Wi-Fi, boot line 4 (nomodeset), English, ext4, swap with hibernate — hibernate resumes**, **kiro-audit 140 / 0 / 0**

Choices in order: Wi-Fi from the live tray; boot line 4; no Calamares Tweak Tool; Welcome page English; Erase disk,
ext4, Swap (with Hibernate).

| Target (Yoga) | FS / encryption | Bootloader | Result |
|---------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), boot line 4 (nomodeset), **English**, **Wi-Fi** | erase disk, GPT, **ext4**, unencrypted, **swap partition with hibernate** (8.8 G for 7.6 G RAM) | UEFI / systemd-boot (default) | Clean install; **kiro-audit 140 PASS / 0 WARN / 0 FAIL** (run after the resume), zero failed units, boot 22.6 s (3.9 s userspace); **hibernate + resume works** |

- **nomodeset stays on the live ISO only:** the installed entries (cachyos default + lts) carry no `nomodeset`;
  `i915` drives the Intel GPU, `amdgpu` the Hainan dGPU.
- **Hybrid graphics:** `vulkan-intel` and `vulkan-radeon` both kept; `DRI_PRIME=1 vulkaninfo` lists
  `AMD Radeon R5 M330 (RADV HAINAN)` and the Intel HD 620.
- **Hibernate (the open question from the MSI entry):** `resume=UUID` on both entries, `resume` hook, `/sys/power/resume`
  = 8:3. `systemctl hibernate` → powered off → power button → the session came back: a marker in `/dev/shm` written
  before hibernating was still there and the boot ID was unchanged; Wi-Fi reconnected. So resume works on cachyos
  with Intel + AMD; the MSI black screen points at NVIDIA 580xx + PRIME, not at Kiro's resume setup.
- **After resume:** `irq 16: nobody cared … Disabling IRQ #16` (handlers `idma64.0`, `i2c_designware.0`). That I2C
  bus only carries `NPCE0388:00` (no driver bound); the touchpad is PS/2 (`SynPS/2 Synaptics TouchPad`) and the
  touchscreen sits on `i2c_designware.1`, so nothing the user touches is affected.
- **Language:** `en_US.UTF-8` throughout, keymap `be-latin1`. AUR check on; cachyos-pi-scan and webapp-manager present.
- Journal otherwise only known lines (`gkr-pam`, `wpa_supplicant` multicast, BIOS VMX/SGX/TDX notices).

---

## 2026-11-27 (build 05:54) — v26.12.01, **`linux-cachyos` + `linux-lts`**, bare metal **BIOS / GRUB** (Medion, Intel HD 3000 + GT 620M Fermi): **release round 1b — reinstall with encryption: boot line 5, GRUB + LUKS2 on BIOS, English, ext4, small swap**, **kiro-audit 144 / 0 / 0**

Reinstall of the entry below with "Encrypt system" ticked. Choices in order: Wi-Fi; boot line 5; Calamares Tweak Tool
GRUB + encryption on; Welcome page English; Erase disk, ext4, Swap (no Hibernate), Encrypt system + passphrase.

| Target (Medion) | FS / encryption | Bootloader | Result |
|-----------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), boot line 5 (`linux-lts`), **English**, Wi-Fi | erase disk, msdos, **ext4 on LUKS2**, **swap on LUKS2** (small, 8.8 G) | BIOS / GRUB (Calamares Tweak Tool) | Clean install; boots after GRUB takes the passphrase; **kiro-audit 144 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 18.2 s (initrd 11.7 s) |

- **LUKS:** `/dev/sda1` (root) and `/dev/sda2` (swap) both LUKS2, `argon2id` (~800 MiB memory cost), `aes-xts-plain64`,
  two keyslots (passphrase + keyfile).
- **GRUB on BIOS unlocks LUKS2/argon2id** with `linux-lts` 6.18 (`GRUB_ENABLE_CRYPTODISK=y`), as on 2026-06-05.
- **No second prompt:** `/crypto_keyfile.bin` (0600) in `FILES=()` and in `crypttab` for both volumes;
  `systemd-cryptsetup` opened both from it (~8 s of argon2id in the initrd). Kernel line carries `rd.luks.uuid` for
  both, `rd.luks.key=/crypto_keyfile.bin`, `resume=/dev/mapper/luks-…`.
- **Passphrase stripped:** every `luksPassphrase` in `/var/log/Calamares-install.json` is `""`.
- **Note:** `HOOKS` has `sd-encrypt` **and** `openswap` (Calamares' `luksopenswaphookcfg`, a busybox-initramfs hook);
  in Kiro's systemd initramfs it is inert, `sd-encrypt` opens the swap. Harmless, could be dropped from the config.
- Journal errors only the known ones (nouveau `ce channel -22`, `gkr-pam`, `wpa_supplicant` multicast).

---

## 2026-11-27 (build 05:54) — v26.12.01, **`linux-cachyos` + `linux-lts`**, bare metal **BIOS / GRUB** (Medion, Intel HD 3000 + GT 620M Fermi): **release round 1 — Wi-Fi, boot line 5 (fallback `linux-lts`), French, ext4, small swap**, unencrypted

Choices in the order they were made: Wi-Fi from the live tray; boot line 5; Calamares Tweak Tool bootloader GRUB,
encryption on; Welcome page Français (picked first); Erase disk, ext4, Swap (no Hibernate); "Encrypt system" left
unticked (Erik: the box is a bit out of the way and encryption is not a priority for him; GRUB unlocking
LUKS2/argon2id on BIOS was proven on this machine on 2026-06-05).

| Target (Medion) | FS / encryption | Bootloader | Result |
|-----------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), boot line 5 (fallback kernel, `linux-lts`), installed in **French** over **Wi-Fi** | erase disk, msdos table, **ext4**, unencrypted, **swap partition, small** (8.8 G) | BIOS / GRUB (Calamares Tweak Tool) | Clean install; zero failed units, boot 9.0 s (4.3 s userspace) |

- **Wi-Fi on BIOS:** the live session's Wi-Fi connection carried over; `wlan0` came up on the first boot.
- **Language:** `LANG` and every `LC_*` = `fr_BE.UTF-8` (Français picked before the location), keymap `be-latin1`,
  X11 `be`. This is the second en_US-formats test the 11-24 entry asked for: clean when the language is picked first.
- **Swap:** Calamares' "small" choice is the RAM size up to 8 GiB, so 8 GB RAM gives an 8.8 G partition (with
  `resume=`). The 11-24 entry read that size as the hibernate choice; the install JSON shows
  `partitionChoices: {install: erase, swap: small}` both times.
- **Encryption path armed but not used:** the install JSON has `enableLuksAutomatedPartitioning: true` and
  `luksFileSystemType: luks2` (the Calamares Tweak Tool did its part); `luksPassphrase` empty, no LUKS partition.
- **GRUB:** lts and cachyos entries; the UEFI Firmware entry is guarded by `grub_platform = efi`, so it does not
  show on BIOS. Fermi on nouveau, NVIDIA stack removed. AUR check on; cachyos-pi-scan and webapp-manager present.
- Journal errors are only the known harmless ones: nouveau `failed to create ce channel, -22`, `gkr-pam`,
  NetworkManager's auditd socket, `wpa_supplicant` multicast RX registrations.

---

## 2026-11-27 (build 05:54) — v26.12.01, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / GRUB** (metal-A, RTX 2060): **release round 1 — boot line 2 (NVIDIA modern), GRUB on UEFI, Italian, btrfs, no swap**, **kiro-audit 141 / 0 / 0**

First install of the v26.12.01 release candidate. Choices in the order they were made: cable; boot line 2;
Calamares Tweak Tool bootloader GRUB, encryption off; Welcome page Italiano (picked first); Erase disk, btrfs, no
swap.

| Target (metal-A) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE + ohmychadwm, X11), boot line 2 (`driver=nonfree`), installed in **Italian** | erase disk, **btrfs**, unencrypted, **no swap** (zram only) | UEFI / **GRUB** (Calamares Tweak Tool) | Clean install; **kiro-audit 141 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 33.6 s (cachyos) / 26.9 s (lts) |

- **GRUB on UEFI:** `\EFI\KIRO\GRUBX64.EFI`; menu = kiro (cachyos), Advanced options with cachyos and lts, UEFI
  Firmware Settings, Restart, Shutdown. Both kernels boot (`7.3.6-3-cachyos`, `6.18.65-1-lts`; lts via
  `grub-reboot`).
- **NVIDIA line 2:** `nvidia-open-dkms` 620.73.04 + `libva-nvidia-driver` kept; `nvidia-smi` RTX 2060 at P8; both
  monitors (DVI + HDMI) connected; the global `NVreg_DynamicPowerManagement=0x02` is in `/etc/modprobe.d/nvidia.conf`.
- **btrfs:** 8 subvolumes (no `@swap` without a swap file), `compress=zstd:3,noatime`.
- **Language:** `LANG` and every `LC_*` = `it_IT.UTF-8` (Italiano picked before the location: the en_US formats bug
  stays away), keymap `be-latin1`, X11 `be`, console font `eurlatgr`. SDDM, ohmychadwm bar, VLC, Meld and Web App
  Manager in Italian.
- **AUR check on a fresh install:** on for paru and yay (skel). `paru -S pfetch-git` and `yay -S pfetch-git` both
  print the check (`Downloads from: github.com`, `Nothing flagged …`) before building; package removed afterwards.
  Those two lines are cachyos-pi-scan's own text and stay English on an Italian system; Kiro's lines are
  translated.
- **Web App Manager:** a "Kiro Discussions" web app with a fetched icon, launched from the Kiro menu. The first
  launch is Firefox's first run (tabs, address bar, privacy-notice tab, class `firefox`); from the second launch on
  it is a real web app (class `WebApp-KiroDiscussions3154`, no toolbar). The panel shows Firefox's icon. Both are
  upstream Firefox / webapp-manager behaviour.
- **ohmychadwm:** session up with snixembed, volctl, nm-applet, slstatus; the Ohmychadwm Tweak Tool applied a theme
  (adw-gtk3, Surfn-Kiro, capitaine-cursors) and backed up the originals first.
- **Upgrade path (step 1, same day, on the v26.11.24 install before this reinstall):** 88-package `-Syu` to
  kiro-system-files 26.11-22 / ATT 26.11-39; the AUR check notice printed once during the upgrade and not again on a
  paru reinstall; the check stayed off for the old user files; switching it on and off (the commands ATT runs)
  worked for paru and yay. A second box (metal-B, simulated pre-check state) showed the notice in Dutch.
- **Installer log:** `/var/log/Calamares-install.json` only has `"password": ""`, `reuseRootPassword`,
  `setRootPassword`: no secret.
- **Findings (minor):** Super+F7 in ohmychadwm runs `virtualbox`, which the ISO does not ship ("fish: Unknown
  command"). Journal on cachyos: two `nvidia-drm` "Flip event timeout" lines at the first SDDM start (not on the lts
  boot). On lts: a kernel `WARNING` in `drm_sysfs_connector_property_event` from `nv_drm_connector_update_topology_property`
  (nvidia-open 620 on 6.18 LTS, a warning, no crash). Known harmless: `ucsi_ccg` timeout (RTX USB-C chip),
  `gkr-pam`, USB `error -71` while the stick was pulled.

---

## 2026-11-24 (build 14:59) — v26.11.24, **`linux-cachyos` + `linux-lts`**, bare metal **BIOS / GRUB** (Medion, Intel HD 3000 + GT 620M Fermi): **release pretest 3 of 5 — boot line 5 (fallback `linux-lts`), GRUB, ext4**, **kiro-audit 140 / 0 / 0** — partial, redo planned

| Target (Medion) | FS / encryption | Bootloader | Result |
|-----------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), boot line 5 (fallback kernel, `linux-lts`), installed in **English** (French was planned) | erase disk, msdos table, **ext4**, **unencrypted** (LUKS2 was planned), **swap partition with hibernate** (8.8 G; "without hibernate" was planned) | BIOS / GRUB (Calamares Tweak Tool) | Clean install, 5m30s, 2 mkinitcpio passes; **kiro-audit 140 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 9.0 s (4.4 s userspace) |

- **Boot line 5 on BIOS:** the syslinux fallback entry booted the live session on `linux-lts`; the installed system
  runs `6.18.65-1-lts`.
- **GRUB on BIOS:** `grub-install --target=i386-pc` succeeded; the menu offers `linux-lts` and `linux-cachyos` under
  Advanced options. `resume=UUID=…` is on the kernel line and the `resume` hook is in the initramfs.
- **Not covered, to redo:** the "Encrypt system" box on the Erase disk page was left unticked (log: "There are 0 LUKS
  partitions"); the swap choice was the hibernate size (Calamares suggested 8 GiB for 8 GB RAM); the language stayed
  English (`LANG` and every `LC_*` = `en_US.UTF-8`, keyboard `fr`). GRUB unlocking LUKS2 on BIOS is still untested
  and Medion is the only BIOS box, so a reinstall follows: line 5, French on the first screen, ext4, encryption
  ticked, swap without hibernate.
- Journal errors are only the known harmless ones: `nouveau … failed to create ce channel, -22` (Fermi),
  `gkr-pam: unable to locate daemon control file`, NetworkManager's auditd socket.

---

## 2026-11-24 (build 14:59) — v26.11.24, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (MSI, Intel UHD 630 + GTX 1050 Ti Mobile): **release pretest 2 of 5 — boot line 3 (kiro-hwd) over Wi-Fi, German, xfs + hibernate swap**, **kiro-audit 139 / 0 / 0**

| Target (MSI) | FS / encryption | Bootloader | Result |
|--------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), boot line 3 (`driver=nonfreechwd`), installed in **German** over **Wi-Fi** (no cable) | erase disk, **xfs**, unencrypted, **swap partition with hibernate** (17 G) | UEFI / systemd-boot (default, no Calamares Tweak Tool) | Clean install, 8m03s job time (includes the online `-Syu` and the 580xx DKMS builds), 2 mkinitcpio passes; **kiro-audit 139 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 29.2 s (3.1 s userspace) |

- **kiro-hwd (the open gap from the 08:04 test):** `nvidia-580xx + prime` (1c8c on the 580 list, chassis 10 with an
  Intel iGPU). Installed `nvidia-580xx-dkms/-utils/-settings`, `opencl-nvidia-580xx`, `nvidia-prime`,
  `switcheroo-control` (enabled), headers for **both** kernels, and `10-kiro-hwd.conf` (nvidia modules in the
  initramfs). `nvidia-smi`: GTX 1050 Ti, 580.196.07, P8 at idle; `i915` + `nvidia` loaded; `prime-run` sets the
  offload variables.
- **Wi-Fi:** the online step ran over Wi-Fi from the live session; the connection carried over to the install
  (`wlan0` active after the first boot).
- **Hibernate swap:** `/dev/sda3` swap 17 G next to zram, `resume=UUID=…` on both boot entries and the `resume` hook
  in the initramfs.
- **Language:** `LANG` and every `LC_*` = `de_BE.UTF-8`, keymap `be-latin1`. Here Deutsch was picked **before** the
  location was applied (`Mapping "de" in "BE"`, 17:17:56), so the formats followed. That narrows the metal-B
  finding below: the formats go wrong only when the language is picked after GeoIP has set the location.
- **Boot menu:** cachyos (default) + lts, both with `resume=`.
- **Finding (cosmetic):** every boot logs `fsck: /usr/bin/fsck.xfs: execute failed: No such file or directory` +
  `fsck failed with exit status 8. Ignoring error.` Calamares' `initcpiocfg` adds the `fsck` hook for every root
  filesystem except btrfs; on xfs that puts `fsck.xfs` (a `#!/bin/sh -f` script that does nothing by design) into a
  systemd initramfs that has no `/bin/sh`. Boot is unaffected. Same code upstream.
- **Finding: hibernate does not resume** (tried twice, `systemctl hibernate`, cachyos entry). Each time the machine
  powered off; on power-on the screen stayed black and the network never came up, so a forced power-off followed.
  The next boot then logs `PM: Image not found (code -22)` and starts fresh. The resume setup is correct
  (`/sys/power/resume` = 8:3, `resume=UUID` on both entries, `resume` hook, 17 G swap for 15 G RAM,
  `NVreg_PreserveVideoMemoryAllocations=1`, `nvidia-hibernate/-resume/-suspend` enabled). The journal ends at the
  Bluetooth suspend notifier (hibernation had started), and the black-screen power-on left no journal at all.
  Most likely reading: the kernel found the image (which resets the swap signature, hence "Image not found"
  afterwards) and the restore hung, NVIDIA 580xx + PRIME being the prime suspect. Not proven: the screen of the
  resuming boot was never seen without `quiet splash`.

---

## 2026-11-24 (build 14:59) — v26.11.24, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (metal-B, Intel HD 630): **release pretest 1 of 5 — Dutch, LUKS2 + btrfs + swap file**, **kiro-audit 144 / 0 / 0**

First run of the v26.12.01 pretest matrix (5 PCs, 5 boot lines, every filesystem, encryption on systemd-boot and on
GRUB). Bootloader and encryption set in the Calamares Tweak Tool, filesystem and swap on Calamares' Erase disk page.

| Target (metal-B) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), boot line 1 (open drivers), installed in **Dutch** | erase disk, **btrfs**, **LUKS2**, **swap file** | UEFI / systemd-boot | Clean install, 4m2s, 2 mkinitcpio passes; **kiro-audit 144 PASS / 0 WARN / 0 FAIL** (report in Dutch), zero failed units |

- **Encryption:** LUKS2, `argon2id` (1 GiB memory cost), `aes-xts-plain64`. `sd-encrypt` + `sd-vconsole` +
  `keyboard` in the hooks; `be-latin1` in `vconsole.conf`, so the passphrase prompt takes the Belgian layout. The
  passphrase unlocked at first boot (initrd 35.7 s includes typing it). `crypttab` uses `/crypto_keyfile.bin`.
- **btrfs:** 9 subvolumes (`@`, `@home`, `@root`, `@srv`, `@cache`, `@log`, `@tmp`, `@snapshots`, `@swap`), all
  `compress=zstd:3,noatime`. Snapshot stack not installed (opt-in via ATT, expected).
- **Swap:** `/swap/swapfile` 8 G on the `@swap` subvolume, `C` (no copy-on-write) attribute set, active next to
  8 G zram (priority 100 vs -1). No swap timeout at boot: userspace 5.97 s.
- **Language:** `LANG=nl_BE.UTF-8`, keymap `be` on console and X11; the SDDM process carries `nl_BE`. **Finding:** the
  `LC_*` formats are `en_US.UTF-8` although Nederlands was picked on the first screen and Numbers and dates was not
  touched. `Calamares.log`: GeoIP sets the location (BE) while the installer is still in English and derives the
  formats from that (`Mapping "en_US.UTF-8" in "BE"`, 15:46:51); picking Nederlands 11 s later updates only the
  language (`nl_BE`), not the formats. Workaround: change Numbers and dates on the Location page.
- **On screen:** the Calamares slideshow, the SDDM greeter, ATT and archlinux-logout are in Dutch.
- **Boot menu:** `bootctl` lists `7.3.6-1-cachyos` (default) and `6.18.65-1-lts`, both with `rd.luks.uuid`;
  `loader.conf` carries `timeout 5` and `console-mode max`. The **lts entry boots** to the desktop after the passphrase:
  `6.18.65-1-lts`, boot 32.7 s (5.7 s userspace), zero failed units, swap file active, **kiro-audit 144 / 0 / 0**
  on lts too.
- **kiro-hwd:** `kiro-hwd detect` → "no NVIDIA GPU found".
- **Installer log:** the user password appears only as its yescrypt hash (`usermod -p $y$…`), not in plain text.
- **Journal:** two identical ASUS USB-BT500 dongles (RTL8761BU) are plugged in. `hci0` works; `hci1` times out and
  resets in a loop (133 times in the first hour). Same model, kernel and `linux-firmware-realtek` on both, so it is
  that dongle or its USB port, not an ISO finding.

---

## 2026-11-24 (build 08:04) — v26.11.24, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (MSI, Intel UHD 630 + GTX 1050 Ti Mobile): **test build, free-driver entry**, **kiro-audit 139 / 0 / 0**

The same build as the metal-A test below, on the Optimus laptop, booted from the free-driver line.

| Target (MSI) | FS / encryption | Bootloader | Result |
|--------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), free-driver entry | erase disk, unencrypted | UEFI / systemd-boot 262.2 | Clean install (43 jobs); **kiro-audit 139 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 25.3 s (3.1 s userspace) |

- **Boot menu:** `loader.conf` on the ESP has `console-mode max`, so the new line also reaches a laptop install.
- **Driver:** `kiro_remove_nvidia` ran; no NVIDIA packages, `nouveau` + `i915` loaded, `vulkan-nouveau` installed.
- **kiro-hwd 26.11-04:** `kiro-hwd detect` picks `nvidia-580xx + prime` (1c8c on the 580 list, chassis 10 with an
  Intel iGPU). On a free-driver install the kiro-hwd job doesn't run, so the absence of `10-kiro-hwd-nvidia.conf`
  proves nothing here. kiro-system-files 26.11-16's `nvidia.conf` no longer carries `NVreg_DynamicPowerManagement`.
- Not covered: the 580xx + PRIME install from the kiro-hwd boot line, and a Turing laptop.

---

## 2026-11-24 (build 08:04) — v26.11.24, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (metal-A, NVIDIA RTX 2060): **test build, NVIDIA entry**, **kiro-audit 140 / 0 / 0**

Tests three changes that landed after the 2026-11-21 test: the systemd-boot `console-mode max` line
(kiro-calamares-config 26.11-13), the Turing-laptop-only `NVreg_DynamicPowerManagement` (kiro-hwd 26.11-04 +
kiro-system-files 26.11-16) and `gst-plugin-dav1d`.

| Target (metal-A) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), NVIDIA entry | erase disk, unencrypted | UEFI / systemd-boot 262.2 | Clean install; **kiro-audit 140 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 32.5 s (5.2 s userspace) |

- **Boot menu:** `loader.conf` on the ESP has `console-mode max`. On the monitor the menu text looks sharper and
  smaller than with `keep`, still readable. The VirtualBox -next test earlier the same day showed it centered.
- **NVIDIA power setting:** the global 0x02 is gone from `nvidia.conf` and the driver (620.73.04) reports
  `DynamicPowerManagement: 3`, the driver default. The NVIDIA entry (`driver=nonfree`) skips the kiro-hwd job, so
  kiro-hwd made no decision at install time. **Gap found:** a Turing laptop installed from this entry gets no 0x02
  at all now (see the upgrade test below).
- **Upgrade test, same install (afternoon):** downgraded to kiro-system-files 26.11-15 (global 0x02) + initramfs
  rebuild + reboot → `DynamicPowerManagement: 2`. Then `pacman -S kiro-system-files kiro-hwd` (26.11-16, kiro-hwd
  reinstalled): the `post_upgrade` hook printed "not a Turing laptop" and wrote no file. After a reboot **without**
  an initramfs rebuild: `DynamicPowerManagement: 3`. nvidia isn't in this install's initramfs (`MODULES=()`, no
  kiro-hwd mkinitcpio drop-ins on the NVIDIA entry), so the module reads `/etc/modprobe.d` from the root filesystem.
- Installed: kiro-hwd 26.11-04, kiro-system-files 26.11-16, gst-plugin-dav1d 0.15.4-2. Boot entry
  `7.3.6-1-cachyos`.

---

## 2026-11-21 (build 05:49) — v26.11.21, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (metal-A, NVIDIA RTX 2060): **kernel-pair test, `linux-lts` free-driver entry**, **kiro-audit 138 / 0 / 0**

A fresh reinstall of the same build on metal-A, right after the NVIDIA-entry install below. This time the live ISO
was booted from the **`linux-lts` boot line with the open-source driver** (`driver=free`), so no NVIDIA driver was
installed.

| Target (metal-A) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), `linux-lts` free-driver entry | erase disk, ext4, unencrypted | UEFI / systemd-boot 262.2 | Clean install in about 3m40s of jobs (43 jobs, none failed, 2 mkinitcpio passes); **kiro-audit 138 PASS / 0 WARN / 0 FAIL** (two fewer checks than the NVIDIA install: no NVIDIA driver to check), zero failed units, boot 28.6 s (3.2 s userspace) |

- The live-booted kernel became the primary one: `bootctl` lists **`6.18.64-1-lts` as default** (sort-key `kiro-0`)
  and `7.3.5-2-cachyos` second (`kiro-1`). This is by design (`kiro_kernel` + `95-kiro-sort-key.install`), the
  same as the 2026-09-29 lts VM install. 1462 packages.
- `driver=free` worked end to end: `kiro_remove_nvidia` removed the NVIDIA packages, the `chwd` job skipped itself,
  kiro-audit reports "nouveau in use". Calamares also removed `vulkan-intel`, `intel-media-driver` and
  `vulkan-radeon` (only the RTX 2060 is visible on the PCI bus; the Intel iGPU does not show up). XFCE runs on the Xorg
  `modesetting` driver over nouveau, both monitors (DVI-D-1 + HDMI-1) at 1920x1080. OpenGL is **zink on NVK**
  (`vulkan-nouveau`), so it is hardware accelerated, not llvmpipe.
- `journalctl -b -p err`: `usb 1-1` enumeration errors (-71, one USB port/device), the RTX 2060's USB-C controller
  `ucsi_ccg` i2c timeout (seen with nouveau on Turing; it does not affect the display), the known `gkr-pam` line.
  No ethtool/NIC noise, no NetworkManager warnings.
- Calamares.log: `chcon` not found (no SELinux tools; harmless), the usual BootLoaderModel Qt warnings, and an
  "EFI but no EFI system partitions found" line from before the erase-disk step. No failed jobs.
- Services as expected: tuned `throughput-performance` (base `performance`, ppd inactive), firewalld active +
  enabled (zone `public`), `cups.socket` and `logrotate.timer` enabled. Kiro key trusted, `[cachyos]` commented out.
- bootctl still shows the stale `LoaderEntryDefault=linux.conf` NVRAM variable (not from the ISO).

---

## 2026-11-21 (build 05:49) — v26.11.21, **`linux-cachyos` + `linux-lts`**, bare metal **UEFI / systemd-boot** (metal-A, NVIDIA RTX 2060): **kernel-pair test, NVIDIA entry**, **kiro-audit 140 / 0 / 0**

The first real-metal install of the new kernel pair (`linux-cachyos` main, `linux-lts` fallback), done after the VB VM
install of the same build (BUILD_TIMES.md, 06:15). metal-A is an i7-7700K with a **GeForce RTX 2060 (TU106)** on two
monitors (Intel HDMI ports), installed to a 232 GB SATA SSD.

| Target (metal-A) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), NVIDIA entry (NVIDIA packages kept) | erase disk, ext4, no swap partition (zram 8 GB), unencrypted | UEFI / systemd-boot 262.2 | Clean install in 3m46s of jobs (43 jobs, none failed, 2 mkinitcpio passes); **kiro-audit 140 PASS / 0 WARN / 0 FAIL**, zero failed units, boot 27.9 s (3.5 s userspace) |

- Booted **`7.3.5-2-cachyos`** by default, `linux-lts` 6.18.64 alongside; no `linux` package installed. 1471 packages.
- `nvidia-open-dkms` **620.73.04** built for both `7.3.5-2-cachyos` and `6.18.64-1-lts` (both `-headers` resolve, so
  the `cachyos/pahole` pin works on a real install); `nvidia` module loaded, XFCE on X11, 0 flip timeouts.
- `journalctl -b -p err`: the known `drm_sysfs_connector_property_event` kernel `WARNING` from
  `nv_drm_connector_update_topology_property` once at boot and the HDMI "pixel clock 170000 KHz" warning (both seen
  on 2026-11-07 too, display unaffected), one transient `xdg-desktop-portal-gtk` start failure (running seconds
  later), the known `gkr-pam` line.
- Calamares.log: three `Could not resolve host` lines on the package-database refresh (network not up yet at that
  step); the install continued and finished.
- bootctl still shows the stale `LoaderEntryDefault=linux.conf` NVRAM variable from an older install; systemd-boot
  falls back and boots the cachyos entry. Not from the ISO.

---

## 2026-11-21 (build 05:49) — v26.11.21, **`linux-cachyos` + `linux-lts`**, VirtualBox VM (`<vm-host>`), **UEFI / systemd-boot**: **kernel-pair test**, kiro-audit not recorded

The first install of the new kernel pair, done in the VB VM right after the 05:49 build, before the metal-A install
above. It checked the boot menus and the installed boot entries; the NVIDIA side was left for real hardware.

| Target (VM) | FS / encryption | Bootloader | Result |
|-------------|-----------------|------------|--------|
| Kiro default (XFCE, X11) | ext4, unencrypted | UEFI / systemd-boot | Clean install in 3m55s (2 mkinitcpio passes); zero failed units |

- Live boot: `linux-cachyos` is the preselected entry and `linux-lts` the fallback, on both the BIOS (syslinux) and
  the UEFI menus.
- Installed system: `bootctl` lists the cachyos entry as default (sort-key `kiro-0`) and lts second (`kiro-1`),
  timeout 5. VirtualBox guest modules built for both kernels.
- kiro-audit was not recorded for this install; the metal-A install above carries the full audit (140 / 0 / 0).

---

## 2026-11-07 (build 13:07) — v26.11.07, **`linux` + `linux-lts`**, bare metal **UEFI / systemd-boot** (metal-A, NVIDIA RTX 2060): **test build, NVIDIA entry**, **kiro-audit 131 / 0 / 0**

The second v26.11.07 build, the first ISO without `beautyline`, `candy-icons-git` and the two Numix icon themes,
installed from the **NVIDIA (`driver=nonfree`) boot entry** on metal-A (i7-7700K, Intel iGPU not in use,
**GeForce RTX 2060 (TU106)** driving two 1080p monitors on HDMI + DVI-D).

| Target (metal-A) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), entry 2 `driver=nonfree`, Belgian keyboard | erase disk, ext4, no swap partition (zram 8 GB), unencrypted | UEFI / systemd-boot | Clean install in 3m37s (42 jobs, none failed, 2 mkinitcpio passes); **kiro-audit 131 PASS / 0 WARN / 0 FAIL**, zero failed units (system + user), boot 22.7 s (4.0 s userspace) |

- `kiro_remove_nvidia` kept the NVIDIA packages (`driver=nonfree`) and chwd skipped as designed. `nvidia-open-dkms`
  615.78.08 built for `7.2.14-arch1-1` and `6.18.60-1-lts`; nouveau not loaded and no nouveau udev rule left.
  1466 packages installed.
- Xorg on the NVIDIA driver, both monitors at 1920x1080 side by side; OpenGL `NVIDIA GeForce RTX 2060` with direct
  rendering.
- Today's icon clean-up holds on a real install: `surfn-kiro-icons-git` and `neo-candy-icons-git` installed, no
  `beautyline`, `candy-icons-git`, `numix-*` or `resources` package.
- `journalctl -b -p err`: the same as on 2026-10-28: the `drm_sysfs_connector_property_event` kernel `WARNING` from
  `nvidia-modeset` once at boot (display unaffected), the RTX 2060's USB-C controller (`ucsi_ccg` i2c timeout) and
  USB enumeration errors on port 1-1 (`error -71`, a USB device on that port, not Kiro).
- Kiro Atelier was installed on top afterwards; its Setup page detects the card, the driver and 6 GB video memory.

---

## 2026-10-28 (build 05:52) — v26.11.01, **`linux` + `linux-lts`**, bare metal **BIOS / GRUB** (Medion, legacy NVIDIA Optimus laptop, entry 1 `driver=free`): **release candidate**, **kiro-audit 131 / 2 / 0**

The same November build on the oldest box: a 2011 Sandy Bridge Optimus laptop booting **legacy BIOS**, the only
GRUB install of this round. Medion is an i5-2430M with 8 GB RAM, **Intel HD 3000** (`i915`, drives the 1600x900
panel) + **NVIDIA GeForce GT 620M** (GF108M, Fermi), installed to a 256 GB SATA SSD over Wi-Fi.

| Target (Medion) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), entry 1 `driver=free` | erase disk (MBR), ext4, no swap (zram only), unencrypted | BIOS / GRUB 2.16 on `/dev/sda` | Clean install in ~5m50s (41 jobs, none failed); **kiro-audit 131 PASS / 2 WARN / 0 FAIL**, zero failed units (system + user), boot 9.1 s (3.8 s userspace) |

- `kiro_remove_nvidia` removed `libva-nvidia-driver`, `nvidia-open-dkms`, `nvidia-settings` and `nvidia-utils`;
  chwd skipped as designed on `driver=free`; no nouveau udev rule survived. 1466 packages installed, `linux` 7.2.11
  booted with `linux-lts` 6.18.58 alongside, `kiro-bootloader-grub` and `kiro-grub-theme` present.
- GT 620M on **nouveau**, HD 3000 on `i915`. `glxinfo -B` → Mesa Intel HD Graphics 3000 (direct rendering);
  `DRI_PRIME=1` → nouveau `NVC1`. No Vulkan device, which is right: neither Sandy Bridge nor Fermi has a Vulkan
  driver. Kernel taint 0.
- **The 2 WARNs are the same kiro-audit false positive as on the MSI**: it expects `nvidia-open-dkms` and
  `nvidia-utils` on any NVIDIA GPU, even after a `driver=free` install.
- `journalctl -b -p err`: `nouveau: failed to create ce channel, -22` (a known Fermi copy-engine message; nouveau
  falls back and the GPU works), NetworkManager can't reach auditd (the GRUB command line carries `audit=0`), the
  Wi-Fi `wpa_supplicant` multicast lines and the known `gkr-pam` line.

---

## 2026-10-28 (build 05:52) — v26.11.01, **`linux` + `linux-lts`**, bare metal **UEFI / systemd-boot** (MSI, NVIDIA Optimus laptop, entry 1 `driver=free`): **release candidate**, **kiro-audit 130 / 2 / 0**

The same November build on a Pascal Optimus laptop, installed from the **default boot entry** (`driver=free`). This
is the first installed test of line 1 on NVIDIA hardware since the free-entry/VA-API port of 2026-10-03. The MSI is
an i7-8750H with 16 GB RAM, **Intel UHD 630** (`i915`, drives the panel) + **NVIDIA GTX 1050 Ti Mobile** (GP107),
installed to a SATA SSD over Wi-Fi.

| Target (MSI) | FS / encryption | Bootloader | Result |
|--------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), entry 1 `driver=free` | erase disk, ext4, no swap (zram only), unencrypted | UEFI / systemd-boot 262.1 | Clean install in ~5m35s (42 jobs, none failed); **kiro-audit 130 PASS / 2 WARN / 0 FAIL**, zero failed units (system + user), boot 26.7 s (3.2 s userspace) |

- `kiro_remove_nvidia` removed `libva-nvidia-driver`, `nvidia-open-dkms`, `nvidia-settings` and `nvidia-utils` in one
  transaction, and no `99-kiro-free-nouveau.rules` survived the install. 1462 packages installed.
- GTX 1050 Ti on **nouveau**, UHD 630 on `i915`, no `nvidia` module. `glxinfo -B` → Mesa Intel UHD 630 (direct
  rendering); `DRI_PRIME=1` → nouveau `NV137`. Vulkan lists the UHD 630 (Mesa Intel) and the GTX 1050 Ti on **NVK**.
  `vulkan-intel` kept and `vulkan-radeon` removed, as they should be. Kernel taint 0.
- **The 2 WARNs are a kiro-audit false positive:** "NVIDIA GPU present but nvidia-open-dkms not installed" and
  "nvidia-utils not installed". On a `driver=free` install that is the intended result; the audit doesn't know which
  entry was chosen.
- `/etc/modprobe.d/nvidia.conf` (from `kiro-system-files`) stays, with `options nvidia …` lines only. Harmless: the
  `nvidia` module isn't installed.
- `journalctl -b -p err`: the Intel Wireless-AC 9560 firmware (`9000-pu-b0-jf-b0-46`) crashed and restarted 7 times
  ("Microcode SW error … Device error - SW reset"), then stayed up: `wlan0` kept its address and carried the
  install and the SSH test session. It is hardware/firmware, not Kiro's: the 2026-10-04 live test on this laptop saw
  the same card fail its first firmware load.

---

## 2026-10-28 (build 05:52) — v26.11.01, **`linux` + `linux-lts`**, bare metal **UEFI / systemd-boot** (Yoga, Intel + AMD hybrid laptop): **release candidate**, **kiro-audit 132 / 0 / 0**

The same November build on Kiro's only test machine with an AMD GPU. The Yoga is an i5-7200U laptop with 8 GB RAM,
hybrid **Intel HD 620** (`i915`, drives the panel) + **AMD Radeon R5 M330** (Hainan, Southern Islands, on
`amdgpu`), installed to a 256 GB SATA SSD over Wi-Fi.

| Target (Yoga) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE, X11) | erase disk, ext4, no swap (zram only), unencrypted | UEFI / systemd-boot 262.1 | Clean install in ~7m30s (42 jobs, none failed); **kiro-audit 132 PASS / 0 WARN / 0 FAIL**, zero failed units (system + user), boot 20.0 s (3.9 s userspace) |

- 1463 packages installed; `linux` 7.2.11 booted, `linux-lts` 6.18.58 alongside; `intel-ucode 20260925-1`.
  "Remove installation files: SUCCESS". The slower install is the laptop's SATA SSD and Wi-Fi.
- Both `vulkan-intel` and `vulkan-radeon` kept, as they should be on Intel + AMD hardware. Vulkan lists the HD 620
  (Mesa Intel) and the R5 M330 (RADV); OpenGL (`eglinfo -p surfaceless`) on `radeonsi` with ACO.
- **Kernel taint 0:** the AMD OverDrive change (opt-in since this cycle) is confirmed on real AMD hardware. On the
  2026-10-01 install the same laptop was tainted `S` (CPU_OUT_OF_SPEC) by the old `ppfeaturemask`.
- `journalctl -b -p err`: only firmware noise (VMX/SGX off in BIOS, TDX), the Intel AC 3165 `wpa_supplicant`
  multicast lines, and the known `gkr-pam` line.

---

## 2026-10-28 (build 05:52) — v26.11.01, **`linux` + `linux-lts`**, bare metal **UEFI / systemd-boot** (metal-A, NVIDIA RTX 2060): **release candidate, NVIDIA entry**, **kiro-audit 132 / 0 / 0**

The same November build, installed from the **NVIDIA (`driver=nonfree`) boot entry** on a Turing card. This is the
first install of the open NVIDIA driver on a modern NVIDIA GPU: metal-D (RTX 3070, 2026-10-03) could only run the
live ISO. metal-A is an i7-7700K (Intel iGPU not in use) with a **GeForce RTX 2060 (TU106)** driving two 1080p
monitors (HDMI + DVI-D).

| Target (metal-A) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE, X11), entry 2 `driver=nonfree` | erase disk, btrfs (`@` subvolumes) + swap partition, unencrypted | UEFI / systemd-boot | Clean install in ~4m (43 jobs, none failed); **kiro-audit 132 PASS / 0 WARN / 0 FAIL**, zero failed units (system + user), boot 33.5 s (5.4 s userspace) |

- `nvidia-open-dkms` 615.78.08: DKMS modules built for `7.2.11-arch1-1` and `6.18.58-1-lts`; `nvidia-drm` modeset=Y
  and fbdev=Y; nouveau not loaded. chwd skipped as designed (it only runs on `nonfreechwd`), and no
  `99-kiro-free-nouveau.rules` survived the install. 1469 packages installed.
- Xorg on `nvidia_drv`, both monitors at 1920x1080 side by side; OpenGL `NVIDIA GeForce RTX 2060` with direct
  rendering; Vulkan on the NVIDIA driver; `vainfo` on the NVDEC backend of `libva-nvidia-driver` (H.264 and HEVC
  decode). This closes the installed half of the 2026-10-03 modern-NVIDIA gap for the `nonfree` entry.
- `journalctl -b -p err`: one kernel `WARNING` at `drm_sysfs_connector_property_event` from `nvidia-modeset`
  (`nv_drm_connector_update_topology_property`), once at boot. It is a driver-side warning in NVIDIA 615 on kernel
  7.2; the display is unaffected. Also the RTX 2060's USB-C controller (`ucsi_ccg` i2c timeout, no USB-C device) and
  the known `gkr-pam` line. None are Kiro issues.

---

## 2026-10-28 (build 05:52) — v26.11.01, **`linux` + `linux-lts`**, bare metal **UEFI / systemd-boot** (metal-B): **release candidate for 1 November**, **kiro-audit 131 / 0 / 0**

The November release build, installed on real Intel hardware. No shipped source changed since the v26.10.25 test:
the only differences are the version bump files. This run also covers **xfs**, which the earlier metal-B and VM runs
did not. `ISO_BUILD` 05:44:03, image written 05:52 (8m28s), `kiro-system-files` 26.10-12, `kiro-calamares-config`
26.10-11. metal-B is an i7-7700K with Intel HD 630 and 16 GB RAM, installed to a 250 GB SATA SSD.

| Target (metal-B) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE, X11) | erase disk, xfs + swap partition, zram, unencrypted | UEFI / systemd-boot 262.1 | Clean install in ~4m15s (43 jobs, none failed); **kiro-audit 131 PASS / 0 WARN / 0 FAIL**, zero failed units (system + user), boot 22.3 s (2.8 s userspace) |

- 1462 packages installed; `linux` 7.2.11 booted, `linux-lts` 6.18.58 alongside; `intel-ucode 20260925-1`.
  "Remove installation files: SUCCESS".
- `journalctl -b -p err`: hardware noise (SGX off in BIOS, TDX), the known `gkr-pam` line, and one xfs-only line:
  `systemd-fsck: fsck failed with exit status 8 … Ignoring error`. The initramfs `fsck` hook runs `fsck.xfs`, a
  `#!/bin/sh` script, and the systemd initramfs has no `/bin/sh` ("execute failed: No such file or directory").
  Harmless: xfs does no boot-time check anyway, and the kernel logs "Ending clean mount". Cosmetic follow-up: fsck
  pass `0` for xfs root in fstab would silence it.
- The fstab `logbsize=256k` for the xfs root does not take effect (mounted with `logbsize=32k`): root is mounted by
  the initramfs with default options and xfs can't change `logbsize` on remount. Cosmetic, not a failure.

---

## 2026-10-25 (build 06:12) — v26.10.25, **`linux` + `linux-lts`**, bare metal **UEFI / systemd-boot** (metal-B): **release dry run**, **kiro-audit 131 / 0 / 0**

Real-metal install of the v26.10.25 rebuild, used as a release dry run. Nothing that ships changed since v26.10.24:
the only commit since that test is its version bump. So this repeats the 2026-10-24 VM pass on real Intel hardware.
`ISO_BUILD` 06:03:49, image written 06:12 (8m33s), `kiro-system-files` 26.10-12, `kiro-calamares-config` 26.10-11.
metal-B is an i7-7700K with Intel HD 630 and 16 GB RAM, installed to a 250 GB SATA SSD.

| Target (metal-B) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE, X11) | erase disk, ext4 + 8 GB swapfile, zram, unencrypted | UEFI / systemd-boot 262.1 | Clean install in 4m06s (42 jobs, every job exit 0); **kiro-audit 131 PASS / 0 WARN / 0 FAIL**, zero failed units (system + user), boot 21.8 s (2.7 s userspace) |

- 1462 packages installed; `linux` 7.2.11 booted, `linux-lts` 6.18.58 alongside, both with boot entries;
  `intel-ucode 20260925-1`. `calamares` and `kiro-calamares-config` removed; "Remove installation files: SUCCESS".
- 131 rather than 132 checks: ext4 skips the btrfs/snapper check, the same as the 2026-09-12 metal-B run.
- `journalctl -b -p err`: only hardware noise (SGX off in BIOS, TDX, a USB descriptor `-71`) and the known `gkr-pam`
  line.
- Box state, not an ISO issue: the firmware still held a `LoaderEntryDefault` EFI variable from an old install
  (`…-6.6.7-arch1-1.conf`). The entry no longer exists, so systemd-boot fell back to the `loader.conf` default
  and booted 7.2.11. `bootctl set-default ""` clears it.

---

## 2026-10-24 (build 12:19) — v26.10.24, **`linux` + `linux-lts`**, VirtualBox **UEFI / systemd-boot**: **test build**, **kiro-audit 132 / 0 / 0**

First full install test since the v26.10.18 edition split. It covers the TIER 2 slimming of 2026-10-22, the
`python-pywal16` swap and the 470xx driver option (build default stays `open`). `ISO_BUILD` 12:11:08, image
written 12:19 (8m52s), `kiro-calamares-config` 26.10-11, `kiro-system-files` 26.10-12.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | btrfs (`@` subvolumes) + swap partition, unencrypted | UEFI / systemd-boot | Clean install in 4m29s (43 jobs); **kiro-audit 132 PASS / 0 WARN / 0 FAIL**, zero failed units, boot ~16 s |

- 1517 packages on the ISO, 1462 after install; `linux` 7.2.11 booted, `linux-lts` 6.18.58 alongside;
  `intel-ucode 20260925-1` / `amd-ucode 20260916-1`.
- `/kiro-check`: source-to-VM integrity CLEAN (no live-session survivors, sysctl, udev, `/usr/local/bin` and
  `system.conf.d` / `sysctl.d` all match source).
- `journalctl -b -p err`: only VirtualBox noise (vboxvideo, TDX) and the known `gkr-pam` line. The live session
  showed the known harmless `systemd-loop@…sr0` failure.

---

## 2026-10-03 (build 06:23) — v26.10.03, **`linux` + `linux-lts`**, bare metal **UEFI**, **live session only**: modern NVIDIA (RTX 3070) on boot entries 1 and 2

First real **Ampere** NVIDIA test. metal-D is a Ryzen 7 3700X / B550 desktop with a **GeForce RTX 3070 (GA104)** driving
three monitors (DP 1080p, HDMI 1440p, DP 1440p@144). It may only boot the live ISO, so nothing was installed.
`ISO_BUILD` 06:15:21, `nvidia_driver=open` (`nvidia-open-dkms` 615.71.09).

| Boot entry | Kernel driver | Display | Result |
|------------|---------------|---------|--------|
| 1 `driver=free` | **none** | `simpledrm` 1024x768, one output, llvmpipe | **FAIL**: no GPU driver loads in the live session |
| 2 `driver=nonfree` | `nvidia` (open) 615.71.09 | all 3 monitors at native resolution, laid out side by side | **PASS** |

**Entry 2 (`nonfree`): PASS.** DKMS module built for both `7.2.8-arch1-2` and `6.18.54-2-lts`; `nvidia-drm`
modeset=Y and fbdev=Y; `nvidia-smi` shows the RTX 3070 with Xorg + xfwm4 on it; OpenGL 4.6 NVIDIA with direct
rendering; Vulkan on the NVIDIA driver; HDMI/DP audio lists every monitor by name; zero failed units. This closes the
**live** half of the 2026-05-29 known gap (`nvidia-open-dkms` never run on modern NVIDIA hardware); the installed path
on modern NVIDIA stays untested, because metal-D cannot be installed on.

**Entry 1 (`driver=free`): FAIL in the live session.** The baked `nvidia-utils` ships
`/usr/lib/modprobe.d/nvidia-utils.conf` with `blacklist nouveau`, so udev never autoloads nouveau. The cmdline
`nouveau.modeset=1` does not undo a modprobe.d blacklist, and the entry itself `module_blacklist`s nvidia. Neither
driver loads: Xorg runs `modesetting` on `simpledrm` at a fixed 1024x768 with software rendering ("Refusing to try
glamor on llvmpipe"). Installs from entry 1 are not affected (`kiro_remove_nvidia` removes `nvidia-utils`), but every
NVIDIA user who boots the default entry of an ISO with `nvidia_driver` other than `none` gets this. Fix tracked in
MASTER_TODO §1.

**Entry 1 fix proven by hand** (second boot of entry 1, same ISO):
1. `sudo modprobe nouveau`: loads cleanly, GSP firmware 570.144 initialises, all four connectors probed, three
   monitors `connected`, `nouveaudrmfb` replaces `simpledrm`. After an SDDM restart Xorg drives all 3 monitors at
   native resolution (1440p@60, 1440p@144, 1080p).
2. OpenGL was still **llvmpipe**: `vulkan-nouveau` (NVK) is not on the ISO, and on Turing+ Mesa runs GL through zink
   on NVK. Installing the matching `vulkan-nouveau 1:26.2.4-1` and restarting SDDM gave
   `zink Vulkan 1.4 (NVIDIA GeForce RTX 3070 (NVK GA104))`, glamor up, Vulkan on NVK.

So entry 1 needs both a `modprobe nouveau` on `driver=free` and `vulkan-nouveau` on the ISO. The second also matters
for `driver=free` **installs** on modern NVIDIA, which otherwise end up on nouveau with software GL.

Also found:
- No VA-API driver for NVIDIA (`libva-nvidia-driver` not on the ISO), so browsers decode video on the CPU. VDPAU is
  present. Tracked in MASTER_TODO §1.
- `kiro-system-files` `etc/modprobe.d/nvidia.conf` sets `NVreg_UsePageAttributeTable=1`, which the open module rejects
  (`unknown parameter ... ignored`). Harmless; tracked in MASTER_TODO §1.
- systemd-networkd and NetworkManager both manage the wired interface in the live session (networkd reports it
  `configured`; the journal logs both changing the IPv6 sysctls). No user-visible effect; noted for review.
- Hardware/BIOS noise, not ISO issues: `amd_pstate` -19 (old BIOS, CPPC off), "No irq handler" lines, jc42 sensor
  false alarms, `set-wireless-regdom` exit 1 (no wifi card), the known autologin `gkr-pam` line.

---

## 2026-09-28 (build 13:03) — v26.10.01, **`linux` + `linux-lts`**, VirtualBox **UEFI / systemd-boot**: **final release ISO**, **kiro-audit 132 / 0 / 0**

Rebuild of the 10:47 image with no source change in `kiro-iso`, `kiro-calamares-config` or
`kiro-system-files` since that build (same `kiro-calamares-config` 26.09-06). `ISO_BUILD` 12:55:21,
image written 13:03 (8m39s).

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 132 PASS / 0 WARN / 0 FAIL**, zero failed units, boot ~8 s |

- 1461 packages; `linux` 7.2.7-arch1-1 booted, `linux-lts` alongside; `intel-ucode 20260925-1` / `amd-ucode 20260916-1`.
- `journalctl -b -p err`: only VirtualBox noise (vboxvideo, TDX) and the known autologin `gkr-pam` line.

---

## 2026-09-28 (build 10:47) — v26.10.01, **`linux` + `linux-lts`**, VirtualBox **UEFI / systemd-boot**: superseded by the 13:03 build, **kiro-audit 132 / 0 / 0**

Rebuild of the 09:27 image to pick up `kiro-calamares-config` 26.09-06 (installer slideshow: 29 desktops,
14 Wayland sessions, Miracle dropped). No other change. `ISO_BUILD` 10:39:28, image written 10:47.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | UEFI / systemd-boot 262-1 | Clean install; **kiro-audit 132 PASS / 0 WARN / 0 FAIL**, zero failed system or user units, boot ~11 s |

- 1461 packages; booted `linux` 7.2.7-arch1-1 from the default loader entry, `linux-lts` alongside.
- Installed system carries `intel-ucode 20260925-1` / `amd-ucode 20260916-1`.
- `journalctl -b -p err`: only VirtualBox noise (vboxvideo, TDX) and the known autologin `gkr-pam` line.
- `kiro-calamares-config` commit `9ca7d63` (10:28, ruff lint only: unused `re` import, a comment typo,
  a stray semicolon in `kiro_packages/main.py`) is not in 26.09-06; behaviour is identical, the next
  package rebuild picks it up.

---

## 2026-09-28 (build 09:27) — v26.10.01, **`linux` + `linux-lts`**, VirtualBox **UEFI / systemd-boot**: superseded by the 10:47 build, **kiro-audit 132 / 0 / 0**

Rebuild of the 08:49 image after the **release gate caught stale offline microcode**:
`kiro-calamares-config` bundled `intel-ucode` 20260812-1 while 20260925-1 was current. The bundle was
refreshed in both config repos, `kiro-calamares-config` 26.09-05 rebuilt into `kiro_repo` (09:22), and
the ISO rebuilt on top of it. No other change.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 132 PASS / 0 WARN / 0 FAIL**, zero failed units, boot ~14 s |

- ISO squashfs and the installed system both carry `intel-ucode 20260925-1` / `amd-ucode 20260916-1`;
  the audit confirms microcode is embedded in the initramfs by the mkinitcpio hook.
- Default kernel = the one booted live: `/etc/kiro/primary-kernel` = `linux`, its loader entry has
  sort-key `kiro-0` (`linux-lts` `kiro-1`), and it is the entry that booted.
- `journalctl -b -p err`: only VirtualBox noise (vboxvideo, TDX), the autologin `gkr-pam` line, and
  `pam_loginuid` from `VBoxService` (guest control login used for this check; sshd is off on a fresh install).

---

## 2026-09-28 (build 08:49) — v26.10.01, **`linux` + `linux-lts`**, VirtualBox BIOS / GRUB + **UEFI / GRUB**: **release ISO for v26.10.01**, **kiro-audit 133 / 0 / 0** on both

The image that ships on October 1. Only one change since the v26.09.24 release candidate that passed
bare-metal testing: `GRUB_DISABLE_BOOTNEXT=true` in `/etc/default/grub`. That stops grub 2.16's new
`31_efi_bootnext` script from listing every firmware boot entry (PXE, raw disks, CD-ROM, stale boot
managers) on the GRUB menu, which had pushed it onto a second page on a UEFI VirtualBox install.

| Target (VirtualBox) | Check | Result |
|---------------------|-------|--------|
| Live session (BIOS) | `/etc/default/grub` in the squashfs and on the running live system | `GRUB_DISABLE_BOOTNEXT=true` present; grub 2.16-1, `GRUB_DISTRIBUTOR="Kiro"` unchanged |
| Installed (BIOS / GRUB, ext4) | `/etc/default/grub` + generated `grub.cfg` | Setting survives Calamares (`GRUB_DISTRIBUTOR` rewritten to `'kiro'` by the installer, hence the lowercase title); menu = kiro Linux, Advanced options (`linux`, `linux-lts`), Restart, Shutdown; zero `EFI BootNext` entries |
| Installed (UEFI / GRUB, ext4, ESP on `/boot/efi`) | GRUB menu on screen + `grub.cfg` + `efibootmgr` | **One-page menu**: kiro Linux, Advanced options, UEFI Firmware Settings, Restart, Shutdown. Firmware still holds 4 entries (UiApp, CD-ROM, HARDDISK, `kiro`); running `31_efi_bootnext` without the setting would add **4** menu items, with it **0**. kiro-audit **133 / 0 / 0**, zero failed units, boot ~11 s |

- Both installed systems (XFCE, X11, ext4, 1465 packages, `linux` 7.2.7-arch1-1): **kiro-audit 133 PASS / 0 WARN / 0
  FAIL**, zero failed system or user units, boot to desktop in ~15 s. `journalctl -b -p err` holds only
  VirtualBox noise (`vboxvideo` vbva/hgsmi, TDX unsupported) and the known autologin `gkr-pam` line;
  Calamares.log has only the usual `mkdir /var/lock/dmraid` line.
- The lowercase "kiro Linux" GRUB title is intentional and was left as is.

---

## 2026-09-24 (build 07:49) — v26.09.24, **`linux` + `linux-lts`**, bare metal UEFI / systemd-boot, **LUKS-encrypted Btrfs**: **kiro-audit 138 / 0 / 0**

Same release-candidate image as the ext4 run below, installed on a second **bare-metal** test box
(Intel i7-7700K, real UEFI firmware) with the encrypted layout; 1459 packages on the installed system.

| Target (bare metal) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | Btrfs on LUKS, encrypted swap | UEFI / systemd-boot | Clean install; **kiro-audit 138 PASS / 0 WARN / 0 FAIL**, zero failed units |

- Root on `/dev/mapper/luks-…` subvol `@` (`noatime,compress=zstd:3`); the full subvolume set
  `@ @home @root @srv @cache @log @tmp @snapshots` created; swap on its own LUKS partition.
- Kernel cmdline carries `rd.luks.uuid=` + `rootflags=subvol=/@`; the passphrase prompt unlocked
  cleanly and booted `linux` 7.2.6-arch2-1 from the systemd-boot default entry (`linux-lts`
  6.18.53-1 alongside).
- No snapshot stack (`snapper` / `snap-pac`) — expected, it is an ATT opt-in. The 138 score is the
  known encrypted-Btrfs baseline (ext4 scores lower on the same image because the Btrfs checks
  don't apply).

Together with the ext4 run below, v26.09.24 is now verified on bare metal for both the plain and
the encrypted install paths.

---

## 2026-09-24 (build 07:49) — v26.09.24, **`linux` + `linux-lts`**, bare metal UEFI / systemd-boot: release candidate, **kiro-audit 132 / 0 / 0**

Release-shaped build (`ISO_BUILD` 07:49:21, built 07:56 in 7m45s, 6.3 GB), installed on a
**bare-metal** test box (Intel i7-7700K, real UEFI firmware) on **ext4, unencrypted**,
**UEFI / systemd-boot**; 1459 packages on the installed system.

| Target (bare metal) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 132 PASS / 0 WARN / 0 FAIL**, zero failed units |

- Booted `linux` 7.2.6-arch2-1 from the systemd-boot default entry; `linux-lts` 6.18.53-1 installed
  alongside.
- `intel-ucode 20260812-1` installed — the current upstream version.

### What this run clears

The last code commit in the ISO-affecting repos, `kiro-calamares-config` `cc423e9` (2026-09-19
07:38, the `amd-ucode` 20260910 → 20260916 bundle refresh), landed **after** the 2026-09-19 06:51
test build, so the release-readiness staleness check was red. This image postdates the rebuilt
`kiro-calamares-config 26.09-04` package (07:39), and the package's bundled microcode matches git.
**Caveat:** the test box has an Intel CPU, so the refreshed `amd-ucode` bundle was verified by
package contents only — not by an offline install on AMD hardware.

---

## 2026-09-19 (build 06:51) — v26.09.19, **`linux` + `linux-lts`**, **UEFI / GRUB**: the bootloader combination no earlier run covered, **kiro-audit 133 / 0 / 0**

Release-shaped build (`ISO_BUILD` 06:51:29, built 06:59 in 8m24s, 6.3 GB, **1508 packages on the
ISO** — not a TIER 3 stripped test image, so directly comparable to what v26.10.01 will be).
Installed in the VirtualBox VM on **ext4, unencrypted**, and — for the first time on a UEFI
machine — with **GRUB** rather than systemd-boot. 1465 packages on the installed system,
Calamares `3.4.3.20260822-841b4785-dirty`, install 07:06:08 → 07:09:36 (**3m28s**, 2 mkinitcpio
passes; logged in `BUILD_TIMES.md`).

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | UEFI / GRUB | Clean install; **kiro-audit 133 PASS / 0 WARN / 0 FAIL**, zero failed units |

### UEFI + GRUB: the gap in the matrix

Every earlier GRUB row in this log is a **BIOS** install, and every earlier UEFI row uses
**systemd-boot** — so UEFI+GRUB had never actually been exercised. It works:

- `kiro_bootloader` ran `grub-install --target=x86_64-efi --efi-directory=/boot/efi
  --bootloader-id=kiro` followed by `grub-mkconfig -o /boot/grub/grub.cfg` →
  `Configure bootloader: SUCCESS`
- `/boot/efi/EFI/kiro/grubx64.efi` present, and NVRAM `BootCurrent` points at the `kiro` entry on
  the ESP the system actually booted from
- `/boot/loader/entries` is empty — systemd-boot correctly **not** installed alongside, which is
  the branch the "remove GRUB if systemd-boot detected" step exists to get right
- the generated `grub.cfg` carries the themed `kiro Linux` top-level entry, an
  `Advanced options` submenu with `linux` and `linux-lts`, and the theme's UEFI Firmware Settings
  / Restart / Shutdown entries — and **no NVIDIA entries**, as expected for `nvidia_driver=none`

### Boot ordering: the default resolved to the primary kernel

`GRUB_DEFAULT=0`, `GRUB_TOP_LEVEL="/boot/vmlinuz-linux"`, `/etc/kiro/primary-kernel -> linux`.
The first boot after install (07:10:08) came up on `BOOT_IMAGE=/boot/vmlinuz-linux`
(7.2.6-arch2-1) — the default entry did what it should. The second boot (07:10:44) was a
deliberate pick of the `linux-lts` entry from the Advanced submenu and came up equally clean
(6.18.52-1-lts), so both halves of the pairing are known-good.

**Same caveat as the 2026-09-14 07:07 run:** the primary is also the higher-versioned kernel, so
plain version order and the intended order agree — this pairing cannot falsify a regression in the
ordering machinery. The falsifiable evidence remains the `linux-lts` + `linux-zen` run for UEFI and
the `grub_move_to_front` runs of 2026-09-13 for BIOS.

### What this run clears

Seven code commits landed after the 2026-09-14 test, which left the release-readiness staleness
check red. They are **in** this image — verified on the installed system rather than assumed:

- `kiro-system-files 26.09-09` ships the alsactl shell wrapper
  (`RUN+="/usr/bin/bash -c '/usr/bin/alsactl restore …'"`, commit `318ab3e`) and `--json` support
  in `kiro-audit` (`c32098a`)
- the image was built from `89dd407`, which contains the NVIDIA boot-entry strip (`cdb655b`)

So the 133/0/0 above genuinely covers them.

### Not clean: offline microcode is stale

The release-readiness run on the same day found `kiro-calamares-config` bundling
`amd-ucode-20260910-1` while upstream is `20260916-1` (`intel-ucode` is current, and the published
package matches git). That is not an install defect — this install is clean — but it is a **NO-GO
for shipping**: the bundle has to be refreshed in both `kiro-calamares-config` and
`kiro-calamares-config-next`, both packages rebuilt into `kiro_repo`, and **the ISO rebuilt
afterwards**, or every offline AMD install gets outdated microcode.

---

## 2026-09-14 (build 07:07) — v26.09.14 rebuild, **`linux` + `linux-lts`**, UEFI / systemd-boot: the production pairing, **kiro-audit 131 / 0 / 0**

Same-day rebuild (`ISO_BUILD` 07:07:53, built 07:16 in 8m31s, 6.3 GB) after realigning the local
`build-scripts/build.conf` to the tracked `build.conf.defaults` pairing, `linux linux-lts` — the
pairing planned for v26.10.01. Installed in the VirtualBox VM on **ext4, unencrypted**,
**UEFI / systemd-boot**; 1461 packages on the installed system.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 131 PASS / 0 WARN / 0 FAIL**, zero failed units |

### Boot ordering: correct, but not falsifiable

```
linux      7.2.4-arch1-2    sort-key kiro-0   (default) (selected)   <- primary, booted
linux-lts  6.18.51-1-lts    sort-key kiro-1
/etc/kiro/primary-kernel -> linux
```

The primary is also the higher-versioned kernel, so **plain version order and the plugin's order
agree**. The result is right, but this pairing cannot detect a `95-kiro-sort-key.install`
regression — remove the plugin and the default would not change. The falsifiable evidence for
UEFI remains the `linux-lts` + `linux-zen` run below, where the plugin had to override version
order; for BIOS/GRUB it is the `grub_move_to_front` runs of 2026-09-13. **Keep a
primary-lower-than-secondary pairing in the test rotation** — the production pairing alone cannot
prove the machinery still works.

### Audit count differs from the 06:52 run

131 PASS here vs 132 on the lts+zen install, both with 0 WARN / 0 FAIL. The full output of the
06:52 run was not captured, so the extra check was not identified; with zero failures on both it
is not treated as a regression. Capture complete `kiro-audit` output on paired runs in future so
the delta can be diffed.

---

## 2026-09-14 (build 06:52) — v26.09.14, **`linux-lts` + `linux-zen`**, UEFI / systemd-boot: the sort-key mechanism's hardest case, **kiro-audit 132 / 0 / 0**

> **Two different images shipped as `v26.09.14`.** The version string is derived from the build
> date, so the same-day rebuild at 07:07 reused the label with a different kernel pairing and
> overwrote the ISO in `kiro-Out`. This entry describes the **06:52** build only; the 07:07
> rebuild is logged in its own entry above.

Full (unstripped) v26.09.14 image (`ISO_BUILD` 06:44:01, 6.3 GB, 1508 packages on the ISO),
installed in the VirtualBox VM on **ext4, unencrypted**, **UEFI / systemd-boot**. 1461 packages
on the installed system. Install finished 07:00:23 (`Remove installation files: SUCCESS`),
Calamares 3.4.3.20260822-841b4785.

**Unlike the v26.09.12 and v26.09.13 runs, this is NOT a stripped test build.** The build tree's
`package-selection.conf` was not applied, so all 1508 packages shipped — this image is
release-shaped and directly comparable to what v26.10.01 will be, which the 1118-package
TIER 3 runs were not.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 132 PASS / 0 WARN / 0 FAIL**, zero failed units |

### The boot-ordering mechanism, tested where version-sort must lose

Every previous ordering run put the primary kernel first in a field where plain version sort
*might* have produced the same answer by luck. This pairing removes that luck:

```
linux-lts   6.18.51-1        <- primary (booted live), sort-key kiro-0, (default) (selected)
linux-zen   7.2.4.zen2-1     <- secondary,             sort-key kiro-1
```

The secondary kernel's version is **more than a full major release higher** than the primary's.
Any version-derived ordering — including Arch's stock `90-loaderentry`, which builds the sort-key
from the version — puts `7.2.4-zen2` above `6.18.51-lts`. systemd-boot nevertheless offers
`Arch Linux (6.18.51-1-lts)` as **(default) (selected)**, and the machine booted `6.18.51-1-lts`.

The full chain is verifiable on the installed system:

```
/etc/kiro/primary-kernel                     -> linux-lts          (written from the booted live kernel)
/etc/kernel/install.d/95-kiro-sort-key.install -> rewrites sort-key: kiro-0 primary, kiro-1 rest
bootctl list                                  -> kiro-0 = lts (default), kiro-1 = zen
uname -r                                      -> 6.18.51-1-lts
```

So `95-kiro-sort-key.install` is doing real, falsifiable work here: remove it and systemd-boot
would default to zen. This is the UEFI/systemd-boot counterpart to the `grub_move_to_front`
proofs logged for BIOS/GRUB on 2026-09-13.

### Microcode: still no `/boot/*-ucode.img`, still correct

`/boot` holds only the two `vmlinuz-*` and their initramfs. Both ucode packages are installed
(`amd-ucode 20260910-1`, `intel-ucode 20260812-1`) and the `microcode` mkinitcpio hook embeds
them in the early CPIO. Reads like a regression on every fresh-install audit; it is not.

The Calamares offline ucode bundles were verified on both sides for this build —
`/etc/calamares/packages/` on the ISO ships `amd-ucode-20260910-1` and `intel-ucode-20260812-1`,
matching `git ls-files` in kiro-calamares-config and the installed package versions. The §1 P1
staleness gate is satisfied for this image.

### Install-time cleanup clean

`/etc/calamares` is absent and `kiro-calamares-config` is no longer installed on the target —
`kiro_final` removed both as designed.

### Caveats

- One failed unit exists on the **live** ISO only (`systemd-loop@…sr0.service`), the VirtualBox
  CD-ROM loopback artifact. The installed system has zero failed units.
- VM install, so chwd/NVIDIA paths are the no-GPU branches.
- This run validates the `linux-lts` + `linux-zen` pairing. Production `build.conf.defaults`
  remains `linux linux-lts`; the local `build.conf` was realigned to that pairing after this run.

---

## 2026-09-13 — v26.09.13 rebuild, **`linux-xanmod-lts` + `linux-xanmod-x64v3`**, BIOS / GRUB: first **same-family** pairing, first XanMod install, **kiro-check 0 problems**

Fifth run of the day. Rebuilt v26.09.13 image (`ISO_BUILD` 08:42:53, 4.62 GB, 1118 packages) with
`kernel="linux-xanmod-lts linux-xanmod-x64v3"`, installed in the same BIOS VirtualBox VM on
**ext4, unencrypted** — directly comparable to the other runs of the day. Build took ~7 min
(08:42 → 08:49). `build.conf.defaults` was left at `linux linux-lts`, so this was a local-only
override; production defaults untouched.

**This is a stripped test build.** The build tree's `package-selection.conf` excludes **115
TIER 3 packages** (the kiro-iso-builder GUI profile) — the whole PRINTING & SCANNING and
BLUETOOTH groups, plus most optional apps. The canonical repo's copy of that file is **empty**
(ship everything), so a release build is a different, larger image. v26.09.12 was stripped the
same way, which is why the two are comparable to each other but neither is comparable to a
release ISO. 4.62 GB / 1118 packages is a figure for the stripped profile, not for v26.10.01.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | BIOS / GRUB | Clean install; **kiro-check 0 problems / 3 warnings**, zero failed units |

Booted `6.18.51-xanmod1-2-lts`. Both kernels come from **chaotic-aur**
(`linux-xanmod-lts 6.18.51-2`, `linux-xanmod-x64v3 7.2.5-1`), so they stay updatable on the
installed system the same way the cachyos pairing did.

### Two firsts for XanMod

Every previous pairing mixed two kernel *families* (lts+zen, lts+cachyos). This is the first run
where **both entries come from the same family**, and the first XanMod install on any path.

```
grub.cfg menu:
  kiro Linux
  Advanced options for kiro Linux
    kiro Linux, with Linux linux-xanmod-lts      <- lts FIRST
    kiro Linux, with Linux linux-xanmod-x64v3
uname -r: 6.18.51-xanmod1-2-lts
cmdline:  BOOT_IMAGE=/boot/vmlinuz-linux-xanmod-lts root=UUID=… rw quiet nowatchdog
          splash loglevel=3 audit=0 nvme_load=yes
```

Falsifiable exactly like the zen and cachyos pairings: x64v3 `7.2.5` beats lts `6.18.51` on
`version_sort -r`, so lts leading is `grub_move_to_front` doing real work — this time
discriminating between two filenames that differ only by suffix (`vmlinuz-linux-xanmod-lts` vs
`vmlinuz-linux-xanmod-x64v3`), the closest pair the ordering machinery has been given. Both
`vmlinuz-*` images and both `/etc/mkinitcpio.d/*.preset` files are present and correct.

### DKMS is the real result

The open question going in was whether out-of-tree modules would build against XanMod headers,
since the `-headers` packages install to a different path than the vanilla ones DKMS usually sees.
They do, for both kernels, on both the live ISO and the installed system:

```
live ISO:   broadcom-wl/6.30.223.271  6.18.51-xanmod1-2-lts   installed
            broadcom-wl/6.30.223.271  7.2.5-xanmod1-1-x64v3   installed
            nvidia/615.71.09          6.18.51-xanmod1-2-lts   installed
            nvidia/615.71.09          7.2.5-xanmod1-1-x64v3   installed

installed:  broadcom-wl only — nvidia correctly dropped (VM has no NVIDIA GPU)
```

### Microcode: no `/boot/*-ucode.img`, and that is correct

`/boot` holds only the two `vmlinuz-*`, the two `initramfs-*` and `grub/` — no
`intel-ucode.img`/`amd-ucode.img`, and `grub.cfg` carries no ucode `initrd` line, despite both
packages being installed. `HOOKS=(systemd autodetect microcode kms …)` means the **`microcode`
hook embeds it in the initramfs early-CPIO** (640 KiB, mkinitcpio 42, zstd). Not a regression;
worth stating because it reads like one on every fresh-install audit.

### kiro-check: source-to-VM integrity CLEAN

Install-time cleanup proven by `Remove installation files: SUCCESS` at 08:53:40 in
`Calamares.log`, with every live-env survivor gone (`10-archiso.conf`, `do-not-suspend.conf`,
`getty@tty1` autologin, `49-nopasswd_global.rules`, `sudoers.d/g_wheel`, archiso mkinitcpio
hooks). The two 0750 dirs were read under `sudo`, not absence-tested. Sysctl 11/11, udev 10/10,
24 `kiro-*` scripts + the `skell` symlink, no orphan man pages, no duplicate config in
`sysctl.d`/`system.conf.d`. All three source repos clean in git.

Three non-blocking warnings, none XanMod-related and none new:

- `cups-permissions.conf` errors twice per boot — the `cups` group does not exist, so the tmpfiles
  rule cannot apply. **This is an artifact of the stripped profile, not a source defect:** `cups`,
  `cups-filters` and `cups-pdf` are present and uncommented in `packages.x86_64` (PRINTING &
  SCANNING group) and the canonical `package-selection.conf` excludes nothing — the GUI profile
  used for this build drops them. A release build ships cups and the rule goes silent. Nothing to
  fix; expect this warning on every stripped test build.
  **Fixed 2026.10.18:** the rule's group field is now `-`, so the warning is gone on stripped
  builds too (CHANGELOG 2026.10.18).
- `/usr/local/bin/slstatus` is unowned — suckless `make install` from ohmychadwm landing outside
  pacman's file list.
- `vboxvideo: vbva_enable failed` / `hgsmi_get_mode_hints failed: -5` at early boot, on both live
  and installed. The driver binds anyway and mode-setting works (2560x1600 offered, auto-resize
  functional). **Not established whether XanMod introduced this** — it would need a side-by-side
  boot of the 07:28 `linux-lts linux-cachyos` image to tell.

**Not captured:** `kiro-audit` score and `systemd-analyze` boot timing — the VM was powered off
before those ran, so this entry has no comparable `133 / 0 / 0` figure.

---

## 2026-09-13 — v26.09.13 rebuild, **`linux-lts` + `linux-cachyos`**, BIOS / GRUB: cachyos on the GRUB path for the first time, **kiro-audit 133 / 0 / 0**

Fourth run of the day. Rebuilt v26.09.13 image (`ISO_BUILD` 07:28:52) with
`kernel="linux-lts linux-cachyos"`, installed in the same BIOS VirtualBox VM on **ext4,
unencrypted** — so the score is directly comparable to the first run of the day.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | BIOS / GRUB 2:2.14-1 | Clean install; **kiro-audit 133 / 0 / 0**, zero failed units |

Booted `6.18.51-1-lts`; boot 15.691s (1.408s kernel + 7.800s initrd + 6.482s userspace).
`133 / 0 / 0` is **identical to the `linux-lts linux-zen` ext4 run**, which is the expected result —
the kernel pairing changes nothing the audit counts.

### Two firsts for `linux-cachyos`

The only previous cachyos install was UEFI / systemd-boot, and its entry carries a scope caveat:
that pairing was the **identity case**, with `CANONICAL_KERNEL=linux-cachyos` equal to the primary,
so it could not show that the machinery discriminates. This run breaks both limits — cachyos is on
the **GRUB path for the first time**, and it is the **fallback rather than the primary**.

```
/etc/default/grub:  GRUB_TOP_LEVEL="/boot/vmlinuz-linux-lts"
/etc/kiro/primary-kernel:  linux-lts

grub.cfg menu:
  kiro Linux
  Advanced options for kiro Linux
    kiro Linux, with Linux linux-lts        <- lts FIRST
    kiro Linux, with Linux linux-cachyos
uname -r: 6.18.51-1-lts
```

Falsifiable in the same way as the zen pairing — cachyos `7.2.4` beats lts `6.18.51` on
`version_sort -r`, so lts leading is `grub_move_to_front` doing real work, this time on a kernel
filename (`vmlinuz-linux-cachyos`) the GRUB path had never seen. Both `vmlinuz-*` images and both
`/etc/mkinitcpio.d/*.preset` files are present and correct.

### The repo question: cachyos kernels stay updatable — via chaotic-aur, not cachyos

Going in, the concern was that installing a cachyos kernel would strand it: `[cachyos]` is commented
out on an installed system by default, so the kernel would have no update path. **Measured, the
concern does not materialise, but not for the reason expected:**

```
/etc/pacman.conf:106  [chaotic-aur]     <- enabled
/etc/pacman.conf:109  #[cachyos]        <- commented out, as designed

pacman -Si linux-cachyos
  Repository : chaotic-aur
  Version    : 7.2.4-1                  <- same version as installed
```

`chaotic-aur` carries `linux-cachyos` at the same version, so the installed kernel resolves and
updates normally with the cachyos repo left disabled. **Offering `linux-cachyos` as a kernel choice
does not require enabling `[cachyos]` post-install.** Worth recording explicitly, because the
opposite assumption is the natural one to make from the commented-out block.

### Noted, not attributed: initrd 7.800s

Initrd is up from 2.809s on the morning's ext4 run, with no encryption in play. It is **not**
attributable to the kernel pairing: both initramfs images are 18M, `HOOKS` is the standard
unencrypted line, and `systemd-analyze blame` puts 4.586s of it in `initrd-switch-root.service`
alone — host I/O contention on a machine that had been building ISOs throughout the session.
Single-sample VM timing; recorded so a future comparison does not read it as a regression.

### Feature status

| Behaviour | Status |
|---|---|
| `GRUB_TOP_LEVEL` reordering | proven against zen, under cryptodisk, with the snapshot stack, **and now against cachyos** |
| Primary ≠ canonical kernel (non-identity case) | **proven here on the GRUB path** |
| `linux-cachyos` update path with `[cachyos]` disabled | **proven — served by chaotic-aur** |
| Full-package ISO health, ext4 | 133 / 0 / 0, reproduced across two kernel pairings |

---

## 2026-09-13 — v26.09.13 encrypted btrfs + **snapshot stack opted in**: **kiro-audit 146 / 0 / 0**, and Kiro ships no `grub-btrfs`

Third run on the same **v26.09.13** image and the same encrypted-btrfs VM as the entry below, with
the one remaining variable flipped: the snapshot stack opted in through **ATT > Btrfs**. Nothing
else changed — same BIOS VM, same `kernel="linux-lts linux-zen"`, same LUKS2 container.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | btrfs on LUKS2, **snapshot stack installed** | BIOS / GRUB 2:2.14-1 | **kiro-audit 146 / 0 / 0**, zero failed units |

`snapper 0.13.1-3`, `snap-pac 3.0.1-3`, plus `btrfs-assistant` and `btrfsmaintenance`. ATT took a
baseline snapshot on opt-in (`#1 single … "ATT baseline"`). **+8 checks over the 138 of the default
encrypted install**, landing exactly on the 146-class score the previous entry predicted.

### The prediction that was wrong: there is no `grub-btrfs`

The previous entry closed by calling this "the first time `grub-btrfs` snapshot boot entries would
meet the `GRUB_TOP_LEVEL` reordering — the one interaction in this series that has never been
observed." **That interaction does not exist.** Kiro's snapshot stack is defined in
`archlinux-tweak-tool/btrfs.py` as

```python
PACKAGES = ("snapper", "snap-pac", "btrfs-assistant", "btrfsmaintenance")
```

`grub-btrfs` is deliberately not in it, `kiro-audit` never looks for it, and `grub-btrfsd.service`
comes back `not-found`. Measured on the installed system: **`grub.cfg` contains zero snapshot
entries**, and the boot menu is unchanged from the run before the opt-in —

```
kiro Linux
Advanced options for kiro Linux
  kiro Linux, with Linux linux-lts     <- lts still first
  kiro Linux, with Linux linux-zen
```

So snapshots on Kiro are a **rollback tool, not a boot-menu feature**. Nothing the snapshot stack
does can perturb `GRUB_TOP_LEVEL` ordering, because it never writes boot entries at all. That is a
stronger guarantee than the test was designed to look for, and it closes the question rather than
leaving it open.

### Kiro's snapshot policy, as the audit states it

```
PASS  TIMELINE_CREATE=no (Kiro policy — snapshots on pacman actions only)
PASS  snapper-timeline.timer not enabled (Kiro policy)
PASS  snapper-cleanup.timer enabled
PASS  btrfsmaintenance-refresh.path enabled (scrub · balance · trim)
PASS  snapper root config present (/etc/snapper/configs/root)
```

Snapshots are taken by `snap-pac` on pacman transactions; there is no hourly timeline. Cleanup and
btrfs maintenance are both live. Worth knowing before reading a future audit: **`snapper-timeline.timer`
showing `disabled` is a PASS, not a finding.**

### Score ladder for the v26.09.13 image

| Configuration | Score | What the delta is |
|---|---|---|
| ext4, unencrypted | 133 / 0 / 0 | baseline |
| btrfs on LUKS2, default | 138 / 0 / 0 | +5 encryption + layout checks |
| btrfs on LUKS2 + snapshot stack | **146 / 0 / 0** | +8 snapper / maintenance checks |

All three are the same ISO on the same VM, and each step changed exactly one thing. The ladder is
the useful artefact: **a Kiro audit score is only interpretable against its install configuration**,
and 146 is the ceiling for the full opt-in path.

### Feature status

| Behaviour | Status |
|---|---|
| Full-package ISO health — ext4 / encrypted / encrypted+snapshots | proven at 133 / 138 / **146**, all 0 FAIL |
| `GRUB_TOP_LEVEL` reordering | proven on ext4, under cryptodisk, **and with the snapshot stack live** |
| GRUB unlocking LUKS with `/boot` inside the container | proven (entry below) |
| Snapshot stack | **proven here — and shown not to touch the boot menu** |
| `grub-btrfs` snapshot boot entries | **not applicable — Kiro does not ship `grub-btrfs`** |

---

## 2026-09-13 — v26.09.13 full package set, **encrypted btrfs / BIOS / GRUB**: **kiro-audit 138 / 0 / 0**, GRUB unlocks LUKS and still reorders

Second run on the same **v26.09.13** image (full TIER 3 set, 1508 packages, 6.69 GB), same
VirtualBox VM still on `firmware="BIOS"`, same `kernel="linux-lts linux-zen"`. The only variables
changed against the ext4 run above are **filesystem and encryption** — deliberately, so the score
delta is attributable.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | **btrfs on LUKS2**, full-disk encryption | **BIOS / GRUB 2:2.14-1** | Clean install; **kiro-audit 138 / 0 / 0**, zero failed units |

Booted `6.18.51-1-lts`; boot 15.171s (1.662s kernel + **6.624s initrd** + 6.884s userspace).
Initrd is up from 2.809s on the ext4 run — that delta is the LUKS unlock, and it is the whole of
the regression in boot time. Root is `compress=zstd:3,space_cache=v2` on subvolume `@`, with the
Kiro layout pre-staged: `@ @home @root @srv @cache @log @tmp @snapshots`.

### The result that matters: `/boot` lives *inside* the LUKS container

`findmnt /boot` returns nothing — there is no separate boot partition. The kernels GRUB must
enumerate are inside the encrypted volume, so GRUB has to unlock LUKS itself before it can read a
kernel list at all:

```
/etc/default/grub:  GRUB_ENABLE_CRYPTODISK=y
/boot/grub/grub.cfg: cryptomount ×5
lsblk: sda1 crypto_LUKS -> luks-d475… (btrfs)
```

And the ordering work still holds on the far side of that unlock:

```
/etc/default/grub:  GRUB_TOP_LEVEL="/boot/vmlinuz-linux-lts"
/etc/kiro/primary-kernel:  linux-lts

grub.cfg menu:
  kiro Linux                            <- top-level entry
  Advanced options for kiro Linux       <- submenu
    kiro Linux, with Linux linux-lts    <- lts FIRST
    kiro Linux, with Linux linux-zen
uname -r: 6.18.51-1-lts
```

Same falsifiable pairing as before — zen `7.2.4.zen2` would win `version_sort -r` against lts
`6.18.51` — and lts still leads. `grub_move_to_front` is unaffected by cryptodisk.

Encryption checks all clean: LUKS2, `sd-encrypt` present in a `systemd`-based `HOOKS` line,
`/crypto_keyfile.bin` at `600 root:root`, one active dm-crypt mapping.

### 138, not 146 — the snapshot stack is opt-in

The prediction going in was that btrfs + LUKS would add roughly 13 checks and land near the
**146 / 0 / 0** of the 2026-08-25 run. It added **5**, for 138. The reason is visible in the audit
output itself:

```
PASS  /.snapshots subvolume mounted (Kiro layout pre-staged by Calamares)
PASS  Snapshot stack not installed — opt-in via ATT > Btrfs (expected default)
```

Calamares pre-stages the `@snapshots` subvolume, but `snapper`, `snap-pac` and `grub-btrfs` are
**not installed by default** — they are an opt-in from ATT. So a default encrypted-btrfs install
exercises the LUKS and layout checks but not the snapshot stack, and 138 is the correct ceiling for
it. The 08-25 run reached 146 because that stack was present. **These two numbers are not
comparable, and neither is a regression against the other.**

### Correction to the earlier "UEFI / GRUB" framing

The 08-25 entry is logged as `UEFI / GRUB`. That combination is no longer reachable:
`efiBootLoader: "systemd-boot"` is hardcoded in `kiro_bootloader.conf`, so a UEFI install always
takes the systemd-boot branch and the GRUB path runs only when `fw_type != "efi"`. **BIOS is now
the only way to exercise GRUB at all** — including GRUB-on-LUKS, as here. Any future plan that says
"UEFI + GRUB" needs rewriting as "BIOS + GRUB" or "UEFI + systemd-boot".

### Feature status

| Behaviour | Status |
|---|---|
| Full-package ISO health, ext4 | proven — 133 / 0 / 0 |
| Full-package ISO health, encrypted btrfs | **proven here — 138 / 0 / 0** |
| `GRUB_TOP_LEVEL` reordering | proven on ext4 and **now under cryptodisk** |
| GRUB unlocking LUKS with `/boot` inside the container | **proven here** |
| `netdev_budget_usecs` fix | proven (earlier runs) |
| Snapshot stack (snapper / snap-pac / grub-btrfs) | **still unexercised — opt-in via ATT > Btrfs** |

### Next

The snapshot stack is the remaining gap, and this install is the right host for it: opt in via
**ATT > Btrfs** on this same encrypted-btrfs system and re-audit. That should be the run that
reaches the 146-class score.

> **Followed up the same day — see the entry above.** It reached 146 / 0 / 0. This paragraph
> originally also predicted the run would be "the first time `grub-btrfs` snapshot boot entries
> would meet the `GRUB_TOP_LEVEL` reordering"; that was wrong. Kiro does not ship `grub-btrfs`, so
> no such interaction exists. Corrected here so the prediction is not read as a standing gap.

---

## 2026-09-13 — v26.09.13 lts+zen, **full package set**, BIOS / GRUB: first **kiro-audit 133 / 0 / 0**

First ISO of the day, and the first **built with the complete package set** — the
`package-selection.conf` exclusion list left empty, so the whole TIER 3 set shipped.
**1508 packages, 6.69 GB**, against the 4.44 GB of the previous day's lean KIB test images.
Built through KIB with `kernel="linux-lts linux-zen"`, installed in a VirtualBox VM still on
`firmware="BIOS"`, booting live **entry 1 (`linux-lts`, the primary)**.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | **BIOS / GRUB 2:2.14-1** | Clean install; **kiro-audit 133 / 0 / 0**, zero failed units |

Booted `6.18.51-1-lts`; boot 15.987s (1.724s kernel + 2.809s initrd + 11.453s userspace),
`graphical.target` at 11.411s. Root `/dev/sda1` ext4 on a 48.8 GB disk, 8 GB zram swap.
Carries `kiro-system-files 26.09-02`.

### The clean sweep — and what it proves about the earlier FAILs

Every prior run carried a residue of 3 FAIL / 4 WARN, consistently attributed to the
xfce-only edition selection: `ananicy-cpp` ×2, Bluetooth `AutoEnable`, `firewalld`, `tuned`.
That attribution was plausible but never tested, because every one of those runs was a lean
build with the apps deselected for speed.

This run removes the variable. With the full TIER 3 set shipped, **all five findings are gone
and the audit reports 133 PASS / 0 WARN / 0 FAIL.** The residue was a build-profile artifact
of the test images, not a defect in the distro. Worth stating plainly for future readers:
**a lean test ISO cannot produce a clean audit, and its FAILs should never be read as
regressions.** Only a full-package build is a valid input to a health verdict.

### Boot order — `GRUB_TOP_LEVEL` reordering holds on the full image

```
/etc/default/grub:  GRUB_TOP_LEVEL="/boot/vmlinuz-linux-lts"
/etc/kiro/primary-kernel:  linux-lts

grub.cfg menu:
  kiro Linux                            <- top-level entry
  Advanced options for kiro Linux       <- submenu
    kiro Linux, with Linux linux-lts    <- lts FIRST
    kiro Linux, with Linux linux-zen
uname -r: 6.18.51-1-lts
```

Same falsifiable pairing as the 09-12 run: `10_linux` sorts with `version_sort -r`, so zen
`7.2.4.zen2` would precede lts `6.18.51` on version order alone. lts leads regardless, at the
top level and inside the submenu — `grub_move_to_front` is unaffected by the larger package set.

### `netdev_budget_usecs` — still correct

`systemd-sysctl.service` **active**, `systemctl --failed` empty, and
`/proc/sys/net/core/netdev_budget_usecs` at the kernel default **6666** — the shipped
`-net.core.netdev_budget_usecs = 2000` key continues to no-op cleanly on `CONFIG_HZ=300` lts.

### Feature status

| Behaviour | Status |
|---|---|
| `apply_kernel()` fallback retarget | proven (earlier runs) |
| Primary = the kernel actually booted | proven both ways (earlier runs) |
| systemd-boot sort-key ordering | proven (earlier runs) |
| `GRUB_TOP_LEVEL` written, surviving, reordering | proven on BIOS — **re-confirmed here on the full image** |
| `netdev_budget_usecs` fix | proven on live medium and installed system |
| Full-package ISO health | **proven here — 133 / 0 / 0** |

> `kiro-audit` closes with its standing note that it targets bare metal and that VM artifacts
> may appear. On this run nothing appeared to discount.

---

## 2026-09-12 — v26.09.12 lts+zen, **BIOS / GRUB**: `GRUB_TOP_LEVEL` reordering proven, sysctl fix confirmed in a real install

Seventh and final run of the day. Rebuilt ISO (`kernel="linux-lts linux-zen"`) carrying
**`kiro-system-files 26.09-02`** — the first image with both the sort-key plugin *and* the
`netdev_budget_usecs` fix. Installed in a VirtualBox VM switched to `firmware="BIOS"`, booting live
**entry 1 (`linux-lts`, the primary)**.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | **BIOS / GRUB 2:2.14-1** | Clean install; **kiro-audit 124 / 4 / 3**, zero failed units |

Booted `6.18.51-1-lts`; boot 12.581s (1.494s kernel + 6.169s initrd + 4.918s userspace).

### `GRUB_TOP_LEVEL` actually reorders — the gap the 09-12 BIOS run left open

```
/etc/default/grub:  GRUB_TOP_LEVEL="/boot/vmlinuz-linux-lts"
/etc/kiro/primary-kernel:  linux-lts

grub.cfg menu:
  kiro Linux                            <- entry 0, set default="0"
  kiro Linux, with Linux linux-lts      <- submenu, lts FIRST
  kiro Linux, with Linux linux-zen
uname -r: 6.18.51-1-lts
```

`10_linux` builds its list with `version_sort -r`, descending, so **zen `7.2.4.zen2` would precede
lts `6.18.51` on version order alone**. lts appears first instead, both as the top-level entry and
inside the submenu — `grub_move_to_front` did its job. The earlier BIOS run (zen primary) could only
show that `GRUB_TOP_LEVEL` was written and survived; it could not show any effect, because zen won
the version sort anyway. This run separates the two.

Note for future readers: **GRUB's top-level entry is titled plainly `kiro Linux` with no kernel name**,
so the boot menu itself cannot tell you which kernel won. `uname -r`, the submenu order, or
`grub.cfg` are the readouts.

### The `netdev_budget_usecs` fix, confirmed twice

- **On the live medium, before installing.** The live session is itself `CONFIG_HZ=300` lts running
  `kiro-system-files 26.09-02`: `systemd-sysctl.service` **active**, `systemctl --failed` empty, and
  `/proc/sys/net/core/netdev_budget_usecs` left at the kernel default 6666.
- **On the installed system.** Same result, and **`kiro-audit` is back to 3 FAIL** from the 4 seen on
  the unfixed lts install — the `1 failed systemd unit(s)` entry is gone.

The shipped key now reads `-net.core.netdev_budget_usecs = 2000`.

The remaining 3 FAIL / 4 WARN are the familiar package absences from the xfce-only edition selection
(`ananicy-cpp` ×2, Bluetooth AutoEnable, `firewalld`, `tuned`), unrelated to any of this work.

### Feature status after seven runs

| Behaviour | Status |
|---|---|
| `apply_kernel()` fallback retarget | proven across three pairings, incl. the reverse-collision case |
| Primary = the kernel actually booted | proven **both ways** — entry 1 → lts, entry 4 → zen |
| systemd-boot sort-key ordering | proven against version order (lts `kiro-0`, `(default)`) |
| `GRUB_TOP_LEVEL` written and surviving | proven on BIOS |
| `GRUB_TOP_LEVEL` reordering | **proven here** |
| `netdev_budget_usecs` fix | proven on live medium and installed system |

### Methodological note worth keeping

Four of the seven runs produced a *correct-looking* result that proved nothing, because the primary
kernel also happened to win the version tiebreak. **A boot-order test is only meaningful when the
intended winner would lose on version order** — here, making `linux-lts` the primary against
`linux-zen`. The same applies to package delivery: three runs were compromised or nearly so by an
ISO shipping a stale `kiro-system-files`, so checking the version in the ISO's `.pkglist.txt` before
installing is now a standing precondition rather than an afterthought.

---

## 2026-09-12 — v26.09.12 lts+zen ISO, **fallback entry booted**: primary follows the booted kernel

Sixth run of the day, on the **same ISO** as the entry below (`kernel="linux-lts linux-zen"`), but
booting live **entry 4 — the fallback, `linux-zen`** — instead of entry 1. This is the first test of
the design decision behind the feature: the installed default follows the kernel the user actually
booted, not the ISO's build-time primary. Someone who picks the fallback because the primary will
not run on their hardware must not be handed a system that defaults back to it.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 123 / 4 / 3**, zero failed units |

Booted `7.2.4-zen2-1-zen`; boot 16.042s (2.249s kernel + 6.154s initrd + 7.638s userspace).

### The result, and why it is discriminating

```
/etc/kiro/primary-kernel:  linux-zen

title: Arch Linux (7.2.4-zen2-1-zen)  sort-key: kiro-0  (default) (selected)
title: Arch Linux (6.18.51-1-lts)     sort-key: kiro-1
```

Three candidate implementations predict different answers here, and only one matches:

| If the primary were taken from… | would give |
|---|---|
| the ISO's build-time first kernel | `linux-lts` |
| the old alphabetical `names[0]` (`sorted(glob(...))`) | `linux-lts` |
| **the kernel actually booted** | **`linux-zen`** ✓ |

**The menu order alone settles it**, because the previous entry established the control: on the very
same ISO, booting entry 1 produced `linux-lts` at `kiro-0` and lts **first despite its lower
version**. Had the primary been the build-time kernel or the alphabetical one, lts would have
topped the menu again here. It did not — the sort-keys are exactly inverted. Two runs off one ISO,
differing only in which live entry was chosen, producing opposite and correct orderings.

Both mkinitcpio presets are Calamares-generated, `95-kiro-sort-key.install` is present, and
`kiro-system-files 26.09-01` is installed.

### Incidental corroboration of the `netdev_budget_usecs` diagnosis

The entry below recorded `systemd-sysctl.service` failing on that ISO, diagnosed as
`net.core.netdev_budget_usecs = 2000` falling below linux-lts's `CONFIG_HZ=300` floor of 6666us.

**This run has zero failed units and one fewer audit FAIL (3, not 4)** — same ISO, same
`kiro-system-files 26.09-01` without the fix, the only difference being that the booted kernel is
`linux-zen` at `CONFIG_HZ=1000`, where 2000us is exactly on the floor and accepted. The failure
appearing and disappearing purely with the booted kernel is independent confirmation that the cause
is the HZ-derived floor and nothing else.

The remaining 3 FAIL / 4 WARN are the familiar package absences from the xfce-only edition
selection (`ananicy-cpp`, Bluetooth AutoEnable, `firewalld`, `tuned`).

### Still open

- **GRUB half, discriminatingly** — a BIOS install with **lts** as the booted primary would show
  whether `GRUB_TOP_LEVEL` actually reorders. Needs the VM's firmware set to BIOS; UEFI always takes
  the systemd-boot branch because `efiBootLoader: "systemd-boot"` is hardcoded.
- Re-test once `kiro-system-files` is rebuilt with the `-net.core.netdev_budget_usecs` fix.

---

## 2026-09-12 — v26.09.12 **`linux-lts` + `linux-zen`**, UEFI install: sort-key plugin proven, and a latent linux-lts sysctl bug found

Fifth run of the day, on a KIB-built ISO (file 18:55, 4.44 GB) with `kernel="linux-lts linux-zen"`.
**The first pairing whose primary loses the version tiebreak** — `linux-lts 6.18.51` sorts below
`linux-zen 7.2.4.zen2` — which is what finally made the result falsifiable. The three earlier runs
all had a primary that would have won on version order anyway, so "primary boots first" proved
nothing in any of them.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE) | ext4, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 122 / 4 / 4** (see below) |

Booted `6.18.51-1-lts`, 1068 packages, boot 12.155s (1.173s kernel + 4.508s initrd + 6.474s
userspace). Live boot entry 1 was used, so the primary kernel is what Calamares saw.

### The delivery gate, checked first this time

`kiro-system-files` **26.09-01** is on the ISO — the version carrying
`etc/kernel/install.d/95-kiro-sort-key.install`. The previous ISO shipped 26.08-04 because the
build's pacman sync beat the GitHub Pages republish, which produced a meaningless result. Checking
the `.pkglist.txt` before installing is now the standing precondition for this test.

### `apply_kernel()` — third distinct shape, correct

Read out of the ISO before booting: `01-archiso-linux.conf`, `02`, `02b`, `03` →
`vmlinuz-linux-lts`; `04-fallback.conf` → `vmlinuz-linux-zen`; `default 01-archiso-linux.conf`;
both kernels and both initramfs present. This is the exact inverse of the previous build's mapping,
which is the strongest evidence so far that the retarget is genuinely computed rather than
coincidentally right.

### Sort-key plugin — proven, and not by luck

```
title: Arch Linux (6.18.51-1-lts)      sort-key: kiro-0   (default) (selected)
title: Arch Linux (7.2.4-zen2-1-zen)   sort-key: kiro-1

.../4496…-6.18.51-1-lts.conf:sort-key   kiro-0
.../4496…-7.2.4-zen2-1-zen.conf:sort-key   kiro-1
loader.conf: default 4496…*            (unchanged glob)
```

**lts carries the lower version and still wins.** With `loader.conf` still holding the plain
`<machine-id>*` glob, the only thing that can put lts first is the sort-key — confirming both that
the plugin ran and that the glob resolves to the first entry in sort order. The full chain is
exercised: package ships the plugin → `kiro_kernel` writes `/etc/kiro/primary-kernel` (`linux-lts`)
→ `kernel-install` invokes the plugin → systemd-boot honours the result. Both mkinitcpio presets
are Calamares-generated.

### Found: `net.core.netdev_budget_usecs = 2000` fails `systemd-sysctl` on linux-lts

One failed unit — `systemd-sysctl.service`, *"Couldn't write '2000' to
'net/core/netdev_budget_usecs': Invalid argument"* — and the fourth `kiro-audit` FAIL is that unit.

The kernel enforces a floor of 2 jiffies, `2 * (1000000 / CONFIG_HZ)`. linux-zen and linux-cachyos
ship `CONFIG_HZ=1000`, giving a 2000us floor that our value sits exactly on; **linux-lts ships
`CONFIG_HZ=300`, so the floor is 6666us** and 2000 is rejected. Boundary probed on the running
kernel rather than inferred: 1000 / 2000 / 4000 rejected, 8000 / 10000 / 20000 accepted.

Every earlier install test booted a 7.2.4 HZ=1000 kernel, which is why four clean runs never saw
it — **the upcoming October `linux linux-lts` pairing would have shipped it**. Impact was limited:
`systemd-sysctl` continues past a rejected key, so `netdev_budget`, `vm.swappiness` and
`netdev_max_backlog` all applied; the cost was a permanently failed unit.

Fixed the same day in `kiro-system-files` by prefixing the key with `-` (skip on failure),
verified on this very install: unit `active`, `systemctl --failed` empty, other keys still applied.
**Needs a `kiro-system-files` rebuild to reach an ISO.**

### The other three audit FAIL/WARN are package absence

`ananicy-cpp` (2 FAIL), Bluetooth AutoEnable, `firewalld`, `tuned` — all absent from the ISO
because only the **xfce** edition was ticked on the KIB Editions screen, which also explains the
1068-package count against the morning's 1510. Not a regression.

### Still open

- **GRUB half, discriminatingly.** A BIOS install off this same ISO would show whether
  `GRUB_TOP_LEVEL` actually reorders: lts should become the top-level `menuentry 'kiro Linux'`
  despite zen sorting higher. The 09-12 BIOS run proved the value is written and survives, but its
  pairing could not prove the reordering had any effect.
- Re-test once `kiro-system-files` is rebuilt with the sysctl fix.

---

## 2026-09-12 — v26.09.12 zen+lts, **BIOS / GRUB** install: `GRUB_TOP_LEVEL` verified, menu order not yet discriminating

Same ISO as the entry below (`ISO_BUILD` Sat Sep 12 13:48:23 CEST 2026, file 13:55), installed a
second time in a **BIOS** VirtualBox VM to reach the GRUB path. `efiBootLoader: "systemd-boot"` is
hardcoded in `kiro_bootloader.conf`, so UEFI always takes the systemd-boot branch and GRUB runs only
when `fw_type != "efi"` — a BIOS install is the only way to exercise it, and it needs no rebuild.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE/ohmychadwm) | ext4, unencrypted | **BIOS / GRUB 2:2.14-1** | Clean install; **kiro-audit 124 / 4 / 3** (same package-absence set as the UEFI run) |

- Booted `7.2.4-zen2-1-zen`. 1072 packages, **zero failed units**, boot 11.294s
  (759ms kernel + 5.678s initrd + 4.856s userspace).
- `[core] [extra] [nemesis_repo] [chaotic-aur]` active.

### What the GRUB path showed

- **`/etc/default/grub` carries `GRUB_TOP_LEVEL="/boot/vmlinuz-linux-zen"` and it survives.** On the
  UEFI run the same line was written (proved in `Calamares.log`) and then removed — `kiro_final`
  deletes the GRUB package set, `/boot/grub` and every `/etc/default/grub*` when systemd-boot is in
  use. On BIOS it persists, which is the half UEFI could not show.
- `grub 2:2.14-1` is installed and **owns** `/etc/default/grub`, so writing that file can never
  leave an unowned file for a later `pacman -S grub` to collide with.
- `/etc/kiro/primary-kernel` reads `linux-zen` here too.
- `grub.cfg`: `set default="0"` (line 31), and entry 0 is the single top-level
  `menuentry 'kiro Linux'` (line 131) that `10_linux` builds from the first kernel in its list.

### Two corrections to what was previously written about this path

The `kiro-calamares-config` CHANGELOG originally reasoned from `grubcfg.conf`'s
`GRUB_DEFAULT: "saved"` and `GRUB_DISABLE_SUBMENU: true`. **Neither reaches the installed system.**
`/etc/default/grub` is owned by the `grub` package and `grubcfg` runs with `overwrite: false`, so
the installed copy keeps `GRUB_DEFAULT=0` and has no `GRUB_DISABLE_SUBMENU` at all:

- the default comes from a literal `set default="0"`, not from a `saved_entry` fallback — a more
  direct chain than the one described, and `grubenv` holds no `saved_entry`;
- a submenu **is** generated ("Advanced options for kiro Linux", line 148) holding both kernels. It
  does not affect which entry is 0.

Worth noting separately, and unrelated to the kernel work: **`grubcfg.conf`'s `defaults:` block is
largely inert on Kiro** for that same `overwrite: false` reason.

### Why "zen is first" is still not proof

`10_linux` sorts its kernel list with `version_sort -r`, descending. `7.2.4.zen2` beats `6.18.51`,
so **zen tops the menu with or without `GRUB_TOP_LEVEL`** — the same version-luck trap the UEFI run
hit on the systemd-boot side. This run proves the code executes, writes the correct value and
survives to the installed system; it does not prove the reordering has any effect.

**The discriminating test is a pairing whose primary loses the version sort** — build
`kernel="linux-lts linux-zen"` (lts primary) and confirm `menuentry 'kiro Linux'` is still built
from **lts** despite zen sorting higher. One line in `build.conf`.

### Still open

- The **sort-key plugin** (`kiro-system-files 26.09-01`) remains untested; it needs a
  UEFI/systemd-boot system, and the UEFI VM from the previous entry no longer exists.
- The same `linux-lts linux-zen` build would make **both** halves discriminating at once: lts as
  primary loses the version tiebreak under GRUB *and* under systemd-boot, so either mechanism
  working becomes visible rather than coincidental.

---

## 2026-09-12 — v26.09.12 KIB rebuild, `linux-zen` + `linux-lts`: the fallback retarget proven, sort-key plugin missed the ISO

Fourth run of the day, on a **KIB-built `v26.09.12` ISO** (ISO file 13:55, 4.44 GB, 1118 packages),
built with `kernel="linux-zen linux-lts"`. This is the pairing the previous entry called for: unlike
`linux-cachyos linux-zen` it is **not** the identity case, so `apply_kernel()` actually has work to do.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE/ohmychadwm) | ext4, unencrypted | UEFI / **systemd-boot** | Clean install; **kiro-audit 123 / 4 / 3** (see below — all package-absence, unrelated) |

### `c42c4cd` proven: the reverse-collision case

This is the first build where `PRIMARY_KERNEL` equals `CANONICAL_FALLBACK` (`linux-zen`). The
primary rewrite is a file-wide `s/linux-cachyos/linux-zen/g`, so afterwards the **main** menu
entries carry the very token the fallback rewrite keys on. Confining the fallback `sed` to the
`KIRO_FALLBACK_BEGIN/END` marker range is what stops it clobbering them — and that is exactly what
happened, verified by extracting the boot config from the ISO itself:

- `01-archiso-linux.conf`, `02-nvidianouveau.conf`, `02b-nvidiachwd.conf`, `03-nomodeset.conf`
  → `vmlinuz-linux-zen` (primary, untouched by the fallback pass)
- `04-fallback.conf` → `vmlinuz-linux-lts`, titled "fallback kernel linux-lts"
- syslinux `KIRO_FALLBACK` block → `LABEL arch_fallback`, `vmlinuz-linux-lts`
- all four images present: `vmlinuz-linux-{zen,lts}` + `initramfs-linux-{zen,lts}.img`

The 09-12 cachyos+zen run could not show this: there both tokens were already correct and Phase 9
rewrote nothing.

### The new default-kernel work — two thirds verified

- **`booted_kernel_package()` end to end.** The live session booted `7.2.4-zen2-1-zen`;
  `/usr/lib/modules/7.2.4-zen2-1-zen/pkgbase` reads `linux-zen`; the installed system's
  **`/etc/kiro/primary-kernel` reads `linux-zen`**. This is the mechanism the whole feature rests
  on, confirmed on a real live medium rather than on the workstation.
- **`set_grub_top_level()` fires with the right value.** From `/var/log/Calamares.log`:
  `[PYTHON JOB]: "Setting GRUB_TOP_LEVEL=\"/boot/vmlinuz-linux-zen\" in .../etc/default/grub"`.
- **`/etc/default/grub` is absent on the installed system, and that is correct.** `kiro_final`
  removes the GRUB package set, `/boot/grub` and every `/etc/default/grub*` file when
  `boot/efi/loader/loader.conf` shows systemd-boot is in use. So the file is written and then
  deliberately swept up. It also settles the "could this leave an unowned file for a later
  `pacman -S grub` to collide with" question in both directions: on systemd-boot nothing survives,
  and on a GRUB install the `grub` package owns the file.
- Both presets are Calamares-generated (`# ... generated by Calamares (kiro_kernel)`) and both
  kernels have an initramfs.

### The sort-key half was NOT tested — and would have looked like a pass

The ISO shipped **`kiro-system-files 26.08-04`**, not the `26.09-01` built at 13:46 carrying
`95-kiro-sort-key.install`. `/etc/kernel/install.d/` on the installed system is empty.
`kiro-calamares-config 26.09-03` *did* make it, which is why the two items above are real.

Cause: `nemesis_repo` is pulled from `https://erikdubois.github.io/nemesis_repo/$arch`, and the
build's pacman sync beat the GitHub Pages republish. The published DB was serving `26.09-01` when
checked shortly afterwards, so nothing was wrong with the package or the push — only the timing.

**The result is a false pass, which is the point worth recording.** With no plugin, both entries
keep `sort-key: kiro` and the tie falls to the version string — `7.2.4-zen2-1-zen` sorts above
`6.18.51-1-lts`, so zen came out `(default)` and the system booted zen. That is the intended
outcome arrived at by the old accident, and reading it as success would have been wrong. A rebuild
carrying `kiro-system-files 26.09-01` is still required; check the ISO's `.pkglist.txt` for the
version before trusting the next run.

### kiro-audit 123 / 4 / 3 — package absence, not regression

```
FAIL  ananicy-cpp not installed
FAIL  ananicy-cpp.service not enabled
WARN  firewalld not installed / firewalld.service not enabled
WARN  bluetooth not enabled
WARN  tuned-adm not found; cannot verify active profile
```

`ananicy-cpp`, `firewalld`, `tuned` and `bluez` are **absent from the ISO while being listed in
`build-scripts/package-selection.conf`**, and account for much of the 392-package gap against the
morning's 1510-package build. None of it touches the kernel work. Worth a separate look: if the
lighter set was chosen on the KIB Packages screen this is expected, and if it was not, the
selection file was not honoured.

### Still open

- **GRUB path end to end.** `efiBootLoader: "systemd-boot"` is hardcoded in `kiro_bootloader.conf`,
  so UEFI always takes the systemd-boot branch; GRUB runs only when `fw_type != "efi"`. A **BIOS**
  install off this same ISO covers it with no rebuild — expect `GRUB_TOP_LEVEL` to survive, zen
  first in `grub.cfg` (no submenu, `GRUB_DISABLE_SUBMENU: true`) and zen booted by default.
- **sort-key ordering**, once an ISO carries `kiro-system-files 26.09-01`.

---

## 2026-09-12 — v26.09.12 KIB rebuild, `linux-cachyos` + `linux-zen`: VirtualBox install — kiro-audit 132 / 0 / 0

Third run of the day, on a **KIB-built `v26.09.12` ISO** (`ISO_BUILD` Sat Sep 12 12:41:47 CEST 2026,
ISO file 12:50, 6.23 GB, 1510 packages). Purpose: exercise a **non-default kernel pairing** —
`kernel="linux-cachyos linux-zen"` instead of the shipped `linux linux-lts` — to answer whether a
user who wants the old kernels back, or a completely different pair, gets a working ISO and a
working install.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE/ohmychadwm) | **ext4**, unencrypted, ESP vfat at `/boot/efi` | UEFI / **systemd-boot 261.3** | Clean install; **kiro-audit 132 / 0 / 0** |

**Scope caveat — this pairing is the identity case for `c42c4cd`.** `CANONICAL_KERNEL=linux-cachyos`
and `CANONICAL_FALLBACK=linux-zen`, so `apply_kernel()` skipped the primary rewrite *and* took the
"already targets linux-zen — no rewrite needed" branch. Phase 9 rewrote **zero boot entries**; the
only file it touched was `packages.x86_64`. The run therefore validates the **as-shipped** boot tree
and the two-kernel install path, **not** the fallback-retarget logic. A pairing such as
`linux-zen linux-lts` is still needed to exercise that.

**ISO verified from the image itself** (`bsdtar` extraction, before any boot):
- `arch/boot/x86_64/` carries **both** `vmlinuz-linux-cachyos` + `vmlinuz-linux-zen` and **both**
  `initramfs-*.img` — a fallback entry pointing at a missing initramfs would have been silent.
- `loader.conf` → `default 01-archiso-linux.conf`; entries `01`, `02`, `02b`, `03` all reference
  `linux-cachyos` (the primary), `04-fallback.conf` references `linux-zen`.
- syslinux `KIRO_FALLBACK_BEGIN/END` block intact, `LABEL arch_fallback`, correct kernel + initrd.
- `kiro-polybar` absent from the pkglist (`aa20e34`).

**`apply_kernel()` scoping confirmed.** The KIB's clone still read `linux-cachyos` only in
`archiso/packages.x86_64` — `PACKAGES_FILE` resolves into `${buildFolder}`, so the repo tree was
left clean while the build copy got both kernels plus headers.

**Mid-install snapshot** (caught after `unpackfs`, before `kiro_kernel`): the target held four preset
files — the two **package-shipped** presets (`linux-cachyos.preset` 644 b, `linux-zen.preset` 616 b)
plus the two live-only artifacts (`kiro`, and the archiso `linux.preset` with `PRESETS=('archiso')`).
Useful because it shows the purge target is unambiguous in this pairing: neither installed kernel is
named `linux`, so the archiso `linux.preset` cannot be confused for a real one.

**Installed system:**
- `/etc/mkinitcpio.d/` holds exactly `linux-cachyos.preset` (173 b) and `linux-zen.preset` (165 b),
  **both** headed `# mkinitcpio preset file - generated by Calamares (kiro_kernel)`. Provenance, not
  mere presence: these replaced the larger package-shipped files seen mid-install, proving
  `kiro_kernel` ran on both kernels. `kiro` and `linux.preset` are gone.
- Both `vmlinuz-*` copied at 12:48 and both `initramfs-*.img` built at 12:55 (~18.5 MB each), so both
  presets are functional, not just present.
- **No stray `.claude` dirs** — `/.claude` and `/etc/pacman.d/.claude` absent (`0543fa3`, second
  confirmation, first on a KIB-built image).
- **`kiro-polybar` not installed.** 1465 packages, zero failed units, boot 10.642s (1.596 kernel +
  4.078 initrd + 4.967 userspace). `pacman -Qk`: no missing files.
- pacman.conf: `[core] [extra] [nemesis_repo] [chaotic-aur]` active; `#[cachyos]` and `#[multilib]`
  commented, both deliberate.

**Finding — the installed-system default kernel is not driven by `kernel=` order.** `bootctl list`
shows both BLS entries carrying the **identical `sort-key: kiro`**:

```
title: Arch Linux (7.2.4-1-cachyos) (default) (selected)   sort-key: kiro
title: Arch Linux (7.2.4-zen2-1-zen)                       sort-key: kiro
```

`kernel-install` generated the two entries symmetrically and systemd-boot broke the tie on the
version string alone, so `linux-cachyos` winning the default is **incidental**. Nothing propagates
the ISO's primary-kernel choice to the target: `kiro_kernel` stores it in globalstorage as
`kiroKernel`, but a grep across `kiro-calamares-config` finds no consumer outside the CHANGELOG.
On the live medium first-in-`kernel=` *is* authoritative (`loader.conf` default); on the installed
system it is not. A pairing whose version strings sort the other way would boot the secondary kernel
by default — relevant before the October `linux` + `linux-lts` pairing ships.

Related: `kiro_kernel.detect_kernels()` returns `sorted(glob(...))` — alphabetical, not primary
order — and `run()` stores `names[0]` as the "primary". For cachyos+zen the two orders coincide, so
this run could not surface it; `linux-zen linux-lts` would (primary zen, sorted gives lts first).
Latent only while nothing reads `kiroKernel`.

**No repo risk from the cachyos kernel.** `linux-cachyos` resolves from **chaotic-aur**, which is
enabled on the installed system, so the kernel stays updatable even though `[cachyos]` itself is
commented out by default.

---

## 2026-09-12 — v26.09.12 ISO: VirtualBox install — `linux.preset` fix verified, kiro-audit 131 / 0 / 0

Second run of the day, on the **rebuilt `v26.09.12` ISO** (`ISO_BUILD` Sat Sep 12 08:33:18 CEST
2026). Purpose: confirm the `kiro_final` fix that stops Calamares deleting the installed `linux`
kernel's mkinitcpio preset, plus the two fixes the morning's metal-B run flagged as un-shipped.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE/ohmychadwm) | **ext4**, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 131 / 0 / 0** |

**The preset fix, verified end to end:**
- `/etc/mkinitcpio.d/` holds **both** `linux.preset` (157 b) and `linux-lts.preset` (165 b).
- Both read `# mkinitcpio preset file - generated by Calamares (kiro_kernel)`, with
  `ALL_kver='/boot/vmlinuz-linux'` and `.../vmlinuz-linux-lts`. Provenance matters: this proves the
  preset **survived `kiro_final`**, rather than being regenerated later by Arch's
  `90-mkinitcpio-install.hook` (which writes a 588-byte stock file). That distinction is what made
  the earlier metal-B run look like a false pass.
- `mkinitcpio -P` built from **both** presets, and both initramfs were rewritten (08:45 → 08:51),
  so the preset is functional and not merely present.
- `kiro-audit` went from **130 / 0 / 1** (`FAIL linux.preset missing`) on the 07:45 build to
  **131 / 0 / 0** here.

Also confirmed on the installed system (the two defects the morning run found un-shipped):
- **No stray `.claude` dirs** — `/.claude` and `/etc/pacman.d/.claude` absent (`0543fa3`).
- **`kiro-polybar` not installed**, no polybar config anywhere (`aa20e34`).
- Zero failed units. Boot 9.761s (899ms kernel + 1.626s initrd + 7.234s userspace).

Packages carrying the fixes were verified by **extraction, not version number**:
`kiro-calamares-config-26.09-02` (builddate 08:31) contains the patched
`kiro_final/main.py` with no `linux.preset` removal entry, and its bundled offline microcode is
`amd-ucode-20260910-1` + `intel-ucode-20260812-1`, matching the repo HEAD after `cb8a761`.

---

## 2026-09-12 — Dev v26.09.11 ISO: first bare-metal ext4 / systemd-boot run (metal-B) — kiro-audit 131 / 0 / 0, two un-shipped fixes confirmed

The **`v26.09.11` dev ISO** (`ISO_BUILD` Fri Sep 11 18:33:54 CEST 2026, ISO file 18:41) installed on
**real hardware** (metal-B — i7-7700K, Intel HD630, Samsung SSD 860 EVO 500GB, ASUS STRIX Z270H,
real UEFI firmware). The two previous entries were both VirtualBox, so this is the **first
bare-metal ext4 / systemd-boot run in this log** — the 08-25 entry covered btrfs + LUKS + GRUB, so
the two runs validate different install paths and neither supersedes the other.

| Target (metal-B) | FS / encryption | Bootloader | Result |
|------------------|-----------------|------------|--------|
| Kiro default (XFCE/ohmychadwm) | **ext4**, unencrypted | UEFI / **systemd-boot 261.3** | Clean install; **kiro-audit 131 / 0 / 0** |

The 131 (vs 146 on 08-25) is **not** lost coverage: metal-B is ext4, so the btrfs/snapper and LUKS
sections do not apply — the audit says so itself ("Root filesystem is ext4, not btrfs — snapshot
stack not applicable").

Shipped-content verification on the installed system:
- **Release identity:** `/etc/dev-rel` `ISO_RELEASE=v26.09.11`, `ISO_CODENAME=kiro`.
- **pacman.conf:** `[core] [extra] [nemesis_repo] [chaotic-aur]` active; `#[cachyos]` correctly
  commented (opt-in post-install) and `#[multilib]` commented — both deliberate. `kiro_repo` does
  not leak to the target.
- **Boot:** 19.738s total (7.213 firmware + 5.471 loader + 1.782 kernel + 1.932 initrd + 3.338
  userspace); `graphical.target` at 3.260s. Secure Boot disabled, TPM2 absent.
- **Kernels:** `linux` and `linux-lts` both present with initramfs; running `7.2.4-arch1-2`.
- **Zero failed units** (`systemctl --failed` empty). 1460 packages. SDDM, NetworkManager and
  bluetooth enabled. `pacman -Qk`: no missing files.
- **Journal, priority ≤3, whole boot: three lines, all benign** — `x86/cpu: SGX disabled or
  unsupported by BIOS`, `virt/tdx: TDX not supported by the host platform` (CPU feature probes) and
  `sddm-helper: gkr-pam: unable to locate daemon control file` (gnome-keyring PAM at greeter time,
  cosmetic).

**Two defects found — both already fixed in git, neither in this ISO:**
1. **Stray `.claude` tooling dirs reached the installed root.** `/.claude/.cc-writes` and
   `/etc/pacman.d/.claude/.cc-writes` are present, empty, root-owned and **unowned by any package**
   (`pacman -Qo /.claude` → "No package owns"). This is the defect `0543fa3` fixes by stripping them
   from the build tree before mkarchiso — that commit landed at **19:47**, about 74 minutes *after*
   this ISO was built, so the image predates its own fix. First confirmation that the dirs survive
   Calamares onto a target, not just the live medium.
2. **`kiro-polybar` shipped with no polybar.** The package was installed (25 config files under
   `/etc/skel/.config/polybar/`), but the `polybar` binary was never on the ISO and nothing
   autostarts it — no reference in the ohmychadwm session autostart, `/etc/xdg/autostart/`,
   `.xprofile` or `.xinitrc`. Removed from both package lists the next morning (`aa20e34`).

**Consequence for release readiness:** this run does **not** clear the staleness gate. It validates
`c42c4cd` (kernel-agnostic fallback boot entry, committed 09-11 11:08, so baked into this 18:33
build) in the field, but `0543fa3` and `aa20e34` have never existed inside any ISO — only a fresh
build plus a fresh install test can cover those.

---

## 2026-08-25 — Production v26.08.25 release ISO: VirtualBox install — GRUB + LUKS + btrfs, kiro-audit 146 / 0 / 0

The **`v26.08.25` release ISO** (`ISO_BUILD` Tue Aug 25 06:44:05 CEST 2026, ISO file 06:52)
installed in **VirtualBox**. First logged run of the **encrypted btrfs** path — the previous
entry covered ext4/unencrypted, so this exercises LUKS, GRUB and the subvolume layout for the
first time in this log.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE/ohmychadwm) | **btrfs on LUKS** (full-disk encryption) | UEFI / **GRUB** | Clean install; **kiro-audit 146 / 0 / 0** |

**Second consecutive run with zero FAIL and zero WARN**, and across a different install path
(GRUB/LUKS/btrfs rather than systemd-boot/ext4), which is the more meaningful result — the
146 checks include the encryption and btrfs paths the 08-23 run never touched.

Delta verification — the three commits made after the v26.08.23 test are baked in and applied:
- **`kiro-system-files` 26.08-02 → 26.08-04.** `8cbac77` (drop distro attribution from the seven
  shipped tuning configs) and `3621ef6` (`kiro-audit`: rename the imports section to
  "Hardening & tuning"). All seven `/etc` configs verified clean on the installed system —
  no `Adopted from` headers, no dead `garuda-comparison-2026-05-28.md` pointer; `kiro-audit`
  reports 0 occurrences of the old name and carries the renamed section.
  *Note:* the fix nearly missed this ISO — `26.08-03` was built seven minutes **before**
  `8cbac77` landed, so the shipped package still had the old text while reporting the expected
  version. Caught by extracting the config out of the `.pkg.tar.zst` rather than trusting
  `pacman -Q`; `26.08-04` (built 06:28) carries it.
- **`kiro-calamares-config`** `5f6478f` — sidebar current-step style keys renamed for
  Calamares 3.4. Installer ran to completion with correct branding.

Live-session verification (before install), which an installed system cannot show:
- **`kiro-trust-desktop-launchers` confirmed working end-to-end** — the fix for this shipped in
  `calamares-…-17` on 08-22 but had only ever been checked against package contents, because the
  script installs under `/home/liveuser` and runs only in a live session. On this boot the user
  unit ran and exited `0/SUCCESS`, the script is mode `0755`, and `cal-kiro.desktop` carries the
  exec bit, `metadata::trusted: true` and an `xfce-exe-checksum` matching its own sha256 — the
  value Thunar 4.20 actually tests. Calamares launches from the desktop icon with **no
  "Untrusted application launcher" prompt** (confirmed by Erik clicking it).
- **`ohmychadwm` unowned-binary fix confirmed on a fresh ISO.** The only unowned binary in
  `/usr/local/bin` is `slstatus`, which is correct — it is packaged nowhere else and must be
  built there. No unowned `ohmychadwm` shadowing the packaged `/usr/bin/ohmychadwm`.

Shipped-content verification on the installed system:
- **Release identity:** `/etc/dev-rel` `ISO_RELEASE=v26.08.25`.
- **kiro_final cleanup:** `"Remove installation files: SUCCESS"` and
  `"Disable cachyos repo: SUCCESS"` in `/var/log/Calamares.log`. `/etc/calamares` gone;
  `calamares`, `mkinitcpio-archiso` and `kiro-calamares-config` all absent post-install.
  `/etc/ssh/sshd_config.d/` holds only `20-systemd-userdb.conf` and `99-archlinux.conf` —
  `10-archiso.conf` absent. No `liveuser` account on the target.
- **pacman.conf:** `[core] [extra] [nemesis_repo] [chaotic-aur]` active; `#[cachyos]` correctly
  commented (opt-in post-install, per `kiro_final` step 9); `#[multilib]` commented, which is
  deliberate — Kiro is not targeting a gaming audience. **`kiro_repo` does not leak to the
  target**, which closes the long-standing open question in Kiro-HQ's CLAUDE.md.
- **btrfs layout:** `@`, `@home`, `@root`, `@srv`, `@cache`, `@log`, `@tmp`, `@snapshots` —
  `snapper 0.13.1-3` installed and already holding 3 snapshots.
- **systemd-oomd:** enabled and active.
- **Zero failed units** (`systemctl --failed` empty).

**Observation, not a failure:** the running kernel is `7.1.9-zen1-2-zen` while
`linux-cachyos 7.2.0-1` is also installed — on this GRUB install the default entry resolved to
zen rather than cachyos. Worth confirming whether the GRUB entry ordering is intended, since the
systemd-boot path may order them differently.

---

## 2026-08-23 — Production v26.08.23 release ISO: VirtualBox install — default install, kiro-audit 132 / 0 / 0

The **`v26.08.23` release ISO** (`ISO_BUILD` Sun Aug 23 06:19:44 CEST 2026, ISO file 06:27)
installed in **VirtualBox** (UEFI, NAT, ext4, unencrypted). This run validates the three
ISO-affecting changes committed after the v26.08.22 build.

| Target (VirtualBox) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE/ohmychadwm) | **ext4**, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 132 / 0 / 0** |

**First run with zero FAIL and zero WARN.** The single FAIL of the v26.08.22 real-metal run was
the `check_microcode()` false positive; the fix shipped in this ISO and the check now reports
`PASS  Microcode embedded in the initramfs by the mkinitcpio 'microcode' hook`.

Delta verification — every change committed between the two builds is baked in and applied:
- **`kiro-system-files` 26.08-01 -> 26.08-02** (pkglist and installed system agree).
  - `kiro-audit` carries `microcode_in_initramfs()` and the new branch fires — PASS, not the old FAIL.
  - Orphaned `kiro-install-tools` documentation gone: no man page, no leftover files owned by the package.
- **`kiro-calamares-config` 26.08-05 -> 26.08-06** — the `hostname.template` revert. The pkgrel
  bump is the evidence that the corrected `users.conf` shipped; the config itself is removed at
  install time, so it cannot be read back afterwards. Cross-check on the installed system:
  `/var/log/Calamares.log` contains no `kiro-x8664` and no `kiro-systemproductname` — the two names
  the rejected templates would have produced — and the hostname actually set matches the stock
  `${first}-${product}` expansion.
- Also refreshed by the rebuild: `linux-cachyos` 7.1.8-1 -> **7.2.0-1**, `linux-zen` 7.1.8.zen1-3 ->
  **7.1.9.zen1-2**, `mesa` 26.1.8 -> **26.2.1**, `poppler` 26.07 -> **26.08**,
  `cachyos-ananicy-rules-git`, `inkscape`, `jansson`, `libdeflate`, `oh-my-zsh-git`, the two Nerd Fonts.

Shipped-content verification on the installed system:
- **Release identity:** `/etc/dev-rel` `ISO_RELEASE=v26.08.23`.
- **kiro_final cleanup:** `"Remove installation files: SUCCESS"` in `/var/log/Calamares.log`;
  `/etc/ssh/sshd_config.d/` holds only `20-systemd-userdb.conf` and `99-archlinux.conf` —
  `10-archiso.conf` absent; `/etc/calamares` gone; `calamares` and `mkinitcpio-archiso` not installed;
  `kiro-calamares-config` correctly removed post-install (the old 2026-05-18 FAIL stays fixed).
- **fstab:** efi `defaults,umask=0077`, ext4 root `defaults,noatime`. No `/tmp` tmpfs line — expected,
  the virtual disk reports as rotational and `tmpOptions` only applies its `ssd` branch to a
  non-rotational root. Not a regression.
- **Boot:** 19.3s (kernel 2.2s + initrd 6.2s + userspace 11.0s); `graphical.target` after 9.1s.
  No failed systemd units. **0 pending updates.**
- `sshd` is `disabled`/inactive on a fresh install — as designed; `kiro-enable-ssh` is the opt-in.
  This audit ran over the VirtualBox guest-control channel, so the guest was not modified to test it.
- `pacman -Qk`: only the known cosmetic `amd-ucode.img` absence (the anti-downgrade guard skips the
  standalone image; the blob is in the initramfs early cpio) plus root-only `bind` zone files.

This validates the **v26.08.23 production release ISO in VirtualBox**.

## 2026-08-22 — Production v26.08.22 release ISO: REAL-METAL install — default install, 0 real FAIL

The **`v26.08.22` release ISO** (`ISO_BUILD` Sat Aug 22 11:46:57 CEST 2026, ISO file 11:54,
build 8m53s) installed on a **real-metal test box** (Intel, Samsung SSD 870 EVO 500GB, real UEFI
firmware). This is the test that validates every ISO-affecting commit landed since the 2026-06-30
v26.07.01 run — 20 non-doc commits across `kiro-iso` (6), `kiro-calamares-config` (7) and
`kiro-system-files` (7), including the bootctl-failure gate and the microcode anti-downgrade guard.

| Target (real metal) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| Kiro default (XFCE/ohmychadwm) | **ext4**, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 131 / 0 / 1** |

**The single kiro-audit FAIL was a false positive in the audit itself, not a defect** —
`check_microcode()` looked only for a standalone `/boot/*-ucode.img` and did not recognise
Arch's `microcode` mkinitcpio hook, which embeds the vendor blob in the initramfs early cpio.
Microcode was verified working: `intel-ucode 20260812-1` (current — the anti-downgrade guard
held, no rollback to the May blob), `kernel/x86/microcode/GenuineIntel.bin` present in the early
cpio, and the kernel log shows `microcode: Updated early from: 0x000000e2` to
`Current revision: 0x00000100`. `kiro-audit` was fixed the same day to detect the hook layout.

Shipped-content verification on the installed system:
- **Release identity:** `/etc/dev-rel` `ISO_RELEASE=v26.08.22`.
- **Package currency:** the ISO pkglist carries every package changed since v26.08.20 —
  `kiro-calamares-config` 26.08-02 -> **26.08-05**, `kiro-system-files` 26.07-08 -> **26.08-01**,
  `archlinux-tweak-tool-gtk4` 26.08-01 -> **26.08-02**, `calamares` -16 -> **-17**.
- **New mount options applied end-to-end:** `/etc/fstab` matches the rewritten `mount.conf` /
  `fstab.conf` exactly — efi `defaults,umask=0077`, ext4 root `defaults,noatime`, swap `defaults`,
  and `/tmp` as tmpfs `defaults,noatime,mode=1777` (SSD root, so the `ssd` branch of `tmpOptions`).
- **kiro_final cleanup:** `"Remove installation files: SUCCESS"` in `/var/log/Calamares.log`;
  `10-archiso.conf`, `do-not-suspend.conf`, getty autologin and the polkit/sudoers live-env rules
  all confirmed removed; no archiso hooks in `mkinitcpio.conf`.
- All 11 hardening sysctl values, all 10 udev rules, 24/24 `kiro-*` scripts + the `skell` symlink,
  no orphan man pages, no duplicate `sysctl.d` / `system.conf.d` files.
- Kernels `linux-cachyos` 7.1.8-1 (+ `linux-zen` fallback); boot 21.3s; 0 pending updates;
  `pacman -Qk` clean.

This validates the **v26.08.22 production release ISO on real metal**.

## 2026-06-30 — Production v26.07.01 release ISO: first REAL-METAL install (metal-A) — default install, 0 FAIL

The same **`v26.07.01` release ISO** validated earlier in VirtualBox, now installed on **real
hardware** (metal-A — physical box, Samsung SSD 860 EVO 500GB, real UEFI firmware). This is the
bare-metal counterpart to the VBox test below: it confirms the production release installs and
boots cleanly off real firmware/storage, not just the emulated path. Default-edition install
validated over SSH (`<user>@<ip>`):

| Target (real metal) | FS / encryption | Bootloader | Result |
|---------------------|-----------------|------------|--------|
| **metal-A** Kiro default (XFCE/ohmychadwm) | **ext4**, unencrypted | UEFI / systemd-boot 261.1 | Clean install; **kiro-audit 133 / 0 / 0** |

Verification on the installed system:
- **Release identity:** `/etc/dev-rel` `ISO_RELEASE=v26.07.01`, `ISO_BUILD=Tue Jun 30 01:18:30 PM CEST 2026` — identical ISO to the VBox run.
- **kiro-audit 133 / 0 / 0** (one PASS more than the VBox run's 132 — the extra check is hardware-dependent, present on real metal / N-A in the VM).
- **fish default end-to-end:** installed `erik` login shell = `/bin/fish`.
- Kernels `linux-cachyos` 7.1.2-3 (+ `linux-zen` 7.0.14 fallback); sessions `ohmychadwm` / `xfce` / `xfce-wayland`; UEFI / systemd-boot 261.1; boot 18.6s; 0 failed units.
- Service baseline: firewalld active+enabled (zone `public`), `cups.socket` enabled+active, `logrotate.timer` enabled+active, tuned `throughput-performance` (ppd inactive), all 10 udev rules present.
- Signing: Kiro key **TRUSTED**, global `SigLevel = Required DatabaseOptional`.
- Name-leakage clean (only `/home/erik` archive-doc prose under `kiro-assistant/knowledge`, not config).
- Host `<host>` (installer left default hostname). NIC quiet (no e1000e/ethtool noise). Only benign journal lines (`alsactl restore` exit 19, `gkr-pam` first-login keyring note).

This validates the **v26.07.01 production release ISO on real metal** in addition to the VBox run.

## 2026-06-30 — Production v26.07.01 release ISO: fish default + Kiro-menu reorg — default install, 0 FAIL

The **actual `v26.07.01` release ISO** (`ISO_BUILD` Tue Jun 30 13:18, ISO file 13:25) — built today
via the new `version_override` knob and installed via Calamares. This supersedes the 2026-06-28 RC
test: it validates the same fish default **plus** the `kiro-system-files` **26.06-116** menu
reorganization that landed 2026-06-29 (after the RC test) and ships in this ISO. Default-edition
install validated over SSH (`<user>@<vm-host>`):

| Target (VBox) | FS / encryption | Bootloader | Result |
|---------------|-----------------|------------|--------|
| **Kiro default** (XFCE/ohmychadwm) | **ext4**, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 132 / 0 / 0** |

Shipped-content verification on the installed system:
- **Release identity:** `/etc/dev-rel` `ISO_RELEASE=v26.07.01`, `ISO_BUILD=Tue Jun 30 01:18:30 PM CEST 2026`.
- **fish default end-to-end:** installed `erik` login shell = `/bin/fish`. fish-stack present:
  `fish 4.7.1`, `starship 1.26.0`, `fish-tweak-tool 26.06-32`, `kiro-starship 26.06-06`,
  `kiro-fish-config 26.06-10`; `seahorse 47.0.1` (keyring GUI) present.
- **Kiro-menu reorg (the content that postdated the RC test):** `kiro-system-files 26.06-116`
  installed; `/usr/share/desktop-directories/kiro-apps.directory` present; all four
  `kiro-link-*.desktop` launchers carry `Categories=X-Kiro;` (moved out of the Internet menu into
  the Kiro menu). **This clears the distro-test staleness check** for kiro-system-files commits
  `8c29d4e` / `9d08636` / `93dcf8d`.
- **Calamares cleanup clean:** `calamares` binary removed (`pacman -Q` = not found); `/etc/calamares`
  gone.
- Kernels `linux-cachyos` 7.1.2-3 (+ `linux-zen` 7.0.14 fallback); sessions `ohmychadwm` / `xfce` /
  `xfce-wayland`; UEFI / systemd-boot; ZRAM 8G zstd; 0 failed units; boot 16.6s; host
  `<vm-host>`, VirtualBox (oracle).

This validates the **v26.07.01 production release ISO** on the default edition and clears the
distro-test staleness check for everything shipping in it.

## 2026-06-28 — Production v26.06.28: fish default (Starship + fish-tweak-tool) — default install, 0 FAIL

Production `kiro-iso` **v26.06.28** (`ISO_BUILD` 11:03) — the **July-1 `v26.07.01` release candidate**
in everything but the version string (the release-day build bumps the version only). It carries the
completed **bash → fish default**: the live `liveuser` and the installed user both log into fish, with
the **Starship** prompt and the **fish-tweak-tool** GUI now shipped. Default-edition install validated
over SSH (`<user>@<vm-host>`):

| Target (VBox) | FS / encryption | Bootloader | Result |
|---------------|-----------------|------------|--------|
| **Kiro default** (XFCE/ohmychadwm) | **ext4**, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 132 / 0 / 0** |

Shipped-content verification on the installed system:
- **fish is the default shell end-to-end:** installed `erik` login shell = `/bin/fish` (via
  `kiro-calamares-config` `users.conf shell: /bin/fish`); the live ISO's `liveuser` is also `/bin/fish`.
- **fish-stack present:** `starship 1.25.1`, `fish-tweak-tool 26.06-23`, `kiro-starship 26.06-06`,
  `kiro-fish-config 26.06-09`, `kiro-shells 26.06-103` (meta), `fish 4.7.1` — the new prompt engine,
  preset and GUI all land. `seahorse 47.0.1` (keyring GUI) also present.
- **Calamares cleanup clean:** calamares binary, `mkinitcpio-archiso`, `memtest86+`,
  `kiro-calamares-tweak-tool` and `kiro-calamares-config-next` all removed; `/etc/calamares` gone;
  no autologin / nopasswd survivors.
- Kernel `linux-cachyos` 7.1.2-2 (+ `linux-zen` fallback); sessions `ohmychadwm` / `xfce` /
  `xfce-wayland`; UEFI / systemd-boot; ZRAM 8G zstd; 0 failed units; boot 15.6s; host `<vm-host>`,
  VirtualBox (oracle).

This validates the v26.06.28 production ISO on the default edition and **clears the distro-test
staleness check** for the fish-default release shipping as `v26.07.01` on 2026-07-01.

## 2026-06-14 — Production v26.06.14: AI assistant + signed-package enforcement + sdl2-compat pre-seed — default install, 0 FAIL

Production `kiro-iso` **v26.06.14** (`ISO_BUILD` 07:45, ISO file 07:54) carrying the day's shipped
changes: the new **AI TOOLS** TIER-3 group (`kiro-assistant` + `claude-code`), the **`sdl2-compat`
pre-seed** (kills the first-`-Syu` sdl2 replace prompt), and — promoted from `-next` —
**package-signature enforcement** (global `SigLevel = Required DatabaseOptional`; signed
`nemesis_repo`/`kiro_repo` verified out of the box). Default-edition install validated over SSH
(`<user>@<vm-host>`):

| Target (VBox) | FS / encryption | Bootloader | Result |
|---------------|-----------------|------------|--------|
| **Kiro default** (XFCE/ohmychadwm) | **ext4**, unencrypted | UEFI / systemd-boot | Clean install; **kiro-audit 133 / 0 / 0** |

Shipped-content verification on the installed system:
- **AI tools present:** `kiro-assistant 26.06-04` + `claude-code 2.1.175-1` installed — the new
  **AI TOOLS** group lands as expected.
- **sdl2-compat pre-seed:** `sdl2-compat 2.32.70-1` installed and `pacman -Q sdl2` resolves to it
  (`Provides`) — no old `sdl2`, so the first `-Syu` has nothing to replace.
- **Signed-package enforcement:** `/etc/pacman.conf` carries `SigLevel = Required DatabaseOptional`
  — signed repos verified out of the box.
- **kiro-link menu + Onboard themes:** all four `kiro-link-*.desktop` entries and all five
  `Kiro *.theme` Onboard themes present (from `kiro-system-files 26.06-34`).
- Sessions `xfce` / `xfce-wayland` / `ohmychadwm`; host `<vm-host>`, VirtualBox (oracle).

This validates the v26.06.14 production ISO on the default edition and **clears the distro-test
staleness check** for the day's shipped changes.

## 2026-06-11 — New Budgie ISO: CTT menu-launch fix + encrypted-btrfs and regular installs — both boot, 0 real FAIL

New `kiro-iso` build carrying the **calamares-tweak-tool menu-launch fix** (`.desktop` dropped
bare `sudo` for `pkexec`; no `exec` so the menu launcher doesn't leave pkexec a dead parent;
socket-based Wayland detection — see `kiro-calamares-tweak-tool` CHANGELOG 2026.06.11). On the
live **Budgie/Wayland** ISO, CTT now launches **from the menu** (previously did nothing) and
Calamares launches. Two installs off this ISO, both UEFI, validated over SSH (`<user>@<vm-host>`):

| Target (VBox) | FS / encryption | Bootloader | Result |
|---------------|-----------------|------------|--------|
| **Kiro** (Budgie edition) | **btrfs + LUKS2/argon2id** (aes-xts-plain64) | UEFI / systemd-boot | Booted = LUKS unlocks at boot; full `@`/`@home`/`@root`/`@snapshots`/`@log`/`@cache`/`@srv`/`@tmp` subvol layout; Calamares.log clean; **kiro-audit 4 FAIL = all edition artifacts** (see note) |
| **Kiro default** (XFCE/ohmychadwm) | **ext4**, unencrypted | UEFI / systemd-boot 260.2 | Clean default install; no LUKS; Calamares.log clean; **kiro-audit 0 / 0 / 0** |

- **CTT encrypted-btrfs path validated end-to-end:** `cryptsetup luksDump /dev/sda2` = **LUKS2 +
  argon2id**, root is **btrfs** with the standard subvol scheme, and the system **boots** — so the
  installed bootchain unlocks the LUKS2/argon2id volume. Exactly CTT's headline claim.
- **The encrypted box's 4 kiro-audit FAILs are NOT install failures:** `ohmychadwm not installed`
  / `xfwm4 not installed` / `ohmychadwm.desktop missing` / `xfce.desktop missing`. `kiro-audit`
  hardcodes the default **XFCE + ohmychadwm** edition; this install is a **Budgie** edition, so
  those checks miss. Real install health is clean (Calamares log, btrfs, LUKS2, boot all correct).
  → **Fixed same day:** `kiro-audit` `check_desktop()` is now edition-agnostic + Wayland-aware
  (scans `/usr/share/xsessions` + `/usr/share/wayland-sessions`; passes on any session) — see
  `kiro-system-files` CHANGELOG 2026.06.11. Rebuild `kiro-system-files` to clear these on Budgie.

**Re-verified on the FINAL ISO (`v26.06.11`, 08:35 build — new `kiro-audit` shipped).** A fresh
**encrypted-btrfs** install, this time the **default XFCE + ohmychadwm** edition (sessions
`xfce` / `xfce-wayland` / `ohmychadwm`), VirtualBox UEFI:

| Check | Result |
|-------|--------|
| Encryption | `/dev/sda2` **LUKS2** / aes-xts-plain64; btrfs root unlocks at boot ✓ |
| Subvolumes | full `@ @home @root @srv @cache @log @tmp @snapshots` ✓ |
| Bootloader | UEFI / **systemd-boot 260.2** ✓ |
| **kiro-audit (new tool)** | **136 PASS / 0 WARN / 0 FAIL** ✓ |

This is the **first installed-system run of the edition-aware audit + live-guard build**, and it
comes back **0 FAIL** — confirming all four 2026-06-11 `kiro-audit` fixes ship clean on a real
install: edition-agnostic desktop check, `/run/archiso` live-guard, cachyos-enabled→PASS, and
`MAKEFLAGS` `nproc-1`/`nproc-2`→PASS. No false FAILs.

## 2026-06-09 — Production v26.06.09: new custom Calamares modules + WM editions — 4 installs, both firmware paths, 0 FAIL

Production `kiro-iso` **v26.06.09** (`ISO_BUILD` 20:58, ISO file 21:04) carrying the day's two big shipped changes: the **WM/desktop editions system** (`build-the-iso.sh` `apply_editions()` + `### >>> EDITION-BLOCK >>>` blocks in `packages.x86_64`, promoted from `-next`) and a **ground-up Calamares installer rewrite** in `kiro-calamares-config` — three new custom Python modules **`kiro_bootloader`** (974-line, replaces stock bootloader), **`kiro_displaymanager`** (1101-line, replaces stock displaymanager), and **`kiro_packages`** (832-line, replaces stock packages) — plus the production package-name fix in `kiro_packages.conf`/`kiro_final`. Validated across four installs covering **both firmware paths** and **both bootloader branches of the new `kiro_bootloader`**:

| Target | Firmware / bootloader | New modules ran | Result |
|--------|----------------------|-----------------|--------|
| VirtualBox VM (oracle) | UEFI / systemd-boot | `kiro_bootloader`/`kiro_displaymanager`/`kiro_packages` all ran; `Bootloader: systemd-boot` → SUCCESS | **kiro-audit 134 / 0 / 0** |
| **metal-A** (real metal, Intel HD630) | UEFI / systemd-boot | all three ran; systemd-boot branch → SUCCESS | **135 / 0 / 0**; install 3m21s |
| **metal-B** (real metal, i7-7700K, Intel HD630) | UEFI / systemd-boot | all three ran; systemd-boot branch → SUCCESS | **139 / 0 / 0**; install 4m21s |
| **Medion** (real metal, MEDION P7624, Fermi GT 620M + Intel) | **BIOS / grub** | all three ran; **GRUB branch executed** — `Bootloader: grub (bios)` → `grub-install --target=i386-pc --recheck --force /dev/sda` → `grub-mkconfig -o /boot/grub/grub.cfg` → SUCCESS | **134 / 2 / 0**; install 5m58s |

- **New `kiro_bootloader` validated on BOTH branches:** systemd-boot (VM + metal-A + metal-B) and **GRUB/BIOS (Medion)** — `grub-install i386-pc → /dev/sda` + `grub-mkconfig` both ran to SUCCESS on real BIOS metal. This was the decisive gap: the rewrite's GRUB branch had no v26.06.09 validation until Medion.
- **New `kiro_displaymanager` + `kiro_packages`** ran on every target; package-removal cleanup correct (production names — `kiro-calamares-config`/`kiro-calamares-tweak-tool`/`calamares` removed, GRUB removed on systemd-boot).
- Medion's 2 WARN are `NVIDIA Fermi present but nvidia-open-dkms / nvidia-utils not installed` — **expected/benign** (Fermi can't use the open driver; chwd correctly routes it to nouveau). `GRUB boot-safety hooks installed` PASS on the grub box.
- Install times recorded in [BUILD_TIMES.md](BUILD_TIMES.md) (metal-A 3m21s, metal-B 4m21s, Medion 5m58s).

## 2026-06-08 — Production v26.06.08: GRUB boot-safety + spice-vdagent — 4 installs, both firmware paths, 0 FAIL

Production `kiro-iso` **v26.06.08** (built 15:13) carrying the day's two new features: **`kiro-bootloader-grub` 26.06-04** (self-healing GRUB — pacman hooks re-run `grub-install`/`grub-mkconfig` on grub/kernel updates), **`spice-vdagent` 0.23.0** (QEMU/SPICE host↔guest clipboard), the updated **`kiro-calamares-config`** (`kiro_final`: spice in the `qemu` cleanup profile + combined `kiro-bootloader-grub`+`grub` removal on systemd-boot), and **`kiro-system-files` 26.06-21** (new `kiro-audit` GRUB boot-safety check). Validated across four installs, both firmware paths:

| Target | Firmware | Result |
|--------|----------|--------|
| KVM VM (vda) | BIOS / grub | `kiro-bootloader-grub` kept; `kiro-grub-install -> /dev/vda`; both hooks fire on a `grub` reinstall; `spice-vdagent` kept |
| KVM VM | UEFI / systemd-boot | `grub` + `kiro-bootloader-grub` stripped together; `spice-vdagent` kept (kvm) |
| **Medion** (real metal, MEDION P7624, SATA, Fermi GPU) | BIOS / grub | pkg + both helpers; `kiro-grub-install -> /dev/sda`; **kiro-audit: `PASS GRUB boot-safety hooks installed`** — 134 PASS / 2 WARN / 0 FAIL (the 2 WARN = NVIDIA Fermi on nouveau, expected) |
| **metal-A** (real metal, Intel HD630) | UEFI / systemd-boot | `grub` + `kiro-bootloader-grub` + `spice-vdagent` **all stripped**; **kiro-audit 135 / 0 / 0** |
| **metal-B** (real metal, Intel HD630) | UEFI / systemd-boot | identical to metal-A; **kiro-audit 135 / 0 / 0** |

- **Disk auto-detection** proven on `sda` (VirtualBox + Medion) and `vda` (QEMU) — never the old hardcoded `/dev/sda`.
- **Removal correctness** confirmed in `Calamares.log`: on systemd-boot it logs *"systemd-boot detected. Removing GRUB"* (grub + hook pkg together); on bare metal *"Virtualization type: none"* strips all VM profiles (so spice-vdagent goes too); on kvm only vmware+vbox are stripped (spice-vdagent kept).
- **New `kiro-audit` check** shows `PASS GRUB boot-safety hooks installed` on a real grub system (Medion) and stays correctly **silent** on systemd-boot — audit baseline clean (0 FAIL on every target).

## 2026-06-07 — Production ISO (19:40 rebuild): encrypted + line-3 chwd + new mirror-refresh — 139 PASS / 0 / 0

VM `Kiro-normal` (VirtualBox), installed from the **production `kiro-iso` 19:40 rebuild** (`ISO_BUILD` 19:40) carrying `kiro-calamares-config` **26.06-08**. That package (commit `97a2eb5`) newly brought the **entire chwd online mirror-refresh feature into production** (`_TRUSTED_MIRRORS` / `_ensure_cdn_first` / `_refresh_driver_mirrors` + greppable logging — 83-line add); the earlier 16:23 prod ISO / `26.06-07` had the nvidia fix but no mirror-refresh. The feature was first validated on `-next` (Kiro-E-jfs 390xx) and is here confirmed on production. Full-disk-encrypted layout, boot line 3 `driver=nonfreechwd`. One install exercised four things, all green:

| Target | Result |
|--------|--------|
| nvidia removal (line 3) | open stack removed (`nvidia-open-dkms nvidia-settings nvidia-utils`); post-install only `linux-firmware-nvidia` |
| mirrors update | `chwd: pacman -Sy … OK`; mirrorlists already CDN-led → left unchanged |
| chwd | `--autoconfigure` ran on `vboxvideo` (VM profile), install completed |
| encryption | 2× **LUKS2** — root `sda2`→ext4 + encrypted swap `sda3`; `aes-xts-plain64`/`argon2id`; `sd-encrypt` hook; `/crypto_keyfile.bin` 600 root:root; 2 active dm-crypt maps |
| **kiro-audit** | **139 PASS / 0 WARN / 0 FAIL** |

**New chwd logging validated** (`kiro-calamares-config-next`, this session) — the greppable block renders correctly in a real install:
```
chwd: ──────── mirror refresh ────────
chwd: cachyos-mirrorlist unchanged (already CDN-led or absent)
chwd: chaotic-mirrorlist unchanged (already CDN-led or absent)
chwd: pacman -Sy … OK
chwd: ─────────────────────────────────
```
The CDN-lead correctly reports `unchanged` because the ISO's mirrorlists already lead with the trusted CDN (baked by `host-prep.sh`), and `pacman -Sy … OK` shows the sync result. This is the production behaviour now (mirrored to `kiro-calamares-config` 26.06-08 via `97a2eb5`), validated here on a real install.

**Bare-metal confirmation on the 19:40 / `26.06-08` release ISO** (metal-A + metal-B reinstalled from it, both Intel HD 630):
| Box | Boot | nvidia outcome | kiro-audit |
|-----|------|----------------|------------|
| **metal-A** | line 1 `free` | open stack removed (chwd skipped); only `linux-firmware-nvidia` left | **136 PASS / 0 WARN / 0 FAIL** |
| **metal-B** | line 2 `nonfree` | baked `nvidia-open-dkms/settings/utils` **kept** (chwd + removal both skipped — correct for nonfree) | **134 PASS / 1 WARN / 0 FAIL** |

metal-B's single WARN is `nvidia-open-dkms installed but no NVIDIA GPU detected` — **expected/benign**: line 2 deliberately keeps the baked driver, and metal-B has only an Intel iGPU, so the audit correctly notes the driver is installed-but-unused (the mirror image of Medion's line-3 `NVIDIA GPU present but nvidia-open-dkms not installed`). Together with the Kiro-normal encrypted line-3 install above, the 19:40 release ISO is now validated across **all three boot entries (free / nonfree / nonfreechwd) plus full-disk encryption**.

---

## 2026-06-07 — Release check: fresh full install from `kiro-v26.06.07` ISO — 134 PASS / 0 / 0

Ran `/kiro-ready` against the production `kiro-v26.06.07` ISO (built 16:29) and did a clean end-to-end install from the live medium into the `Kiro-normal` VirtualBox guest (UEFI/systemd-boot, unencrypted ext4 root). Installed-system `kiro-audit`: **134 PASS / 0 WARN / 0 FAIL** ("all checks passed") — same clean baseline as v26.06.06.

| Stage | Result |
|-------|--------|
| **Live-ISO** boot | clean (hostname `kiro`, `liveuser`) |
| **Installed** kiro-audit | **134 PASS / 0 WARN / 0 FAIL** |
| NVIDIA removal on non-NVIDIA HW | driver stack absent post-install (only `linux-firmware-nvidia` firmware remains); `kiro_remove_nvidia` ran, install completed |

**Honest scope note on today's `kiro_remove_nvidia` fix (`kiro-calamares-config@41d9388`):** this install does **NOT** exercise the fix. The normal ISO bakes in the **open** stack under its real package names (`nvidia-open-dkms` / `nvidia-utils` / `nvidia-settings`, `nvidia_driver=open`). On that ISO the old hardcoded-name code and the new discovery code behave identically — both find the three real names and remove them. The bug the fix addresses only triggers on a **390xx/580xx** ISO, where `nvidia-utils` is a *provide* (`nvidia-390xx-utils`) that `pacman -Q` matches but `pacman -Rns` does not. No 390xx/580xx ISO was built or shipped today (`kiro-Out/` holds only `kiro-v26.06.07-x86_64.iso`), so the fix's actual target path remains **untested** — but it is not in this release. The fix lives in the `kiro-calamares-config` *package*, not the `kiro-iso` repo; when a 390xx/580xx ISO is next built, confirm the package carrying `41d9388` is baked in and test that install path then.

**Other `/kiro-ready` gates:** 5 repos' committed code pushed (only doc/internal files uncommitted — `kiro-iso` BUILD_TIMES.md/RELEASES.md, `kiro-iso-next` CHANGELOG.md); no §1/§3 P1 TODO blockers; iso↔iso-next drift all intentional variant pairs (calamares/-next, config/-next, plymouth/-nemesis); production ISO (16:29) postdates latest non-doc commit (15:06); name-leakage scan **0 Tier-1 / 0 Tier-3** (only Tier-2/4 maintainer-script + doc hygiene); CHANGELOG documents the day's changes.

**Bare-metal confirmation — metal-A (real Intel HD 630, boot line 1 `driver=free`):** clean install from the same `v26.06.07` ISO (`ISO_BUILD` 16:23). `kiro-audit` **135 PASS / 0 WARN / 0 FAIL**. `Calamares.log` shows `kiro_remove_nvidia` running the **new** discovery code: `"Removing NVIDIA packages: nvidia-open-dkms nvidia-settings nvidia-utils"` → `pacman -Rns --noconfirm` removed the open stack in one transaction (~1 GB; dkms removed for both `7.0.11-1-cachyos` and `7.0.11-zen1-1-zen`). Post-install only `linux-firmware-nvidia` remains. Confirms the fixed module runs correctly on metal — but the open stack uses *real* names, so this still does not exercise the 390xx/580xx provide-resolution path.

**Bare-metal confirmation — metal-B (real Intel HD 630, boot line 1 `driver=free`):** same `v26.06.07` ISO, identical result — `kiro-audit` **135 PASS / 0 WARN / 0 FAIL**; `Calamares.log` shows `driver=free` → `"Removing NVIDIA packages: nvidia-open-dkms nvidia-settings nvidia-utils"` then `"Skipping chwd because 'driver=free'"`. Two independent metal boxes (metal-A + metal-B) now confirm the production open ISO.

**Bare-metal — Medion (real NVIDIA Fermi GT 620M + Intel iGPU, boot line 3 `driver=nonfreechwd`):** installed from the **production open** `v26.06.07` ISO (confirmed: `390xx` appears **0×** in `Calamares.log`; baked stack removed was `nvidia-open-dkms nvidia-settings nvidia-utils`). `kiro_remove_nvidia` removed the open stack, then chwd ran and routed the Fermi card to **nouveau** (`> Successfully installed intel`; active `i915` + `nouveau`). `kiro-audit` **133 PASS / 2 WARN / 0 FAIL** — the 2 WARN (`NVIDIA GPU present but nvidia-open-dkms not installed`, `nvidia-utils not installed`) are **expected/benign** for a legacy-NVIDIA-on-nouveau box (open driver intentionally removed; Fermi can't use it). This validates the **line-3 nonfreechwd path + chwd nouveau routing on real NVIDIA hardware** — but it is the open stack under real names, so it still does **not** exercise the 390xx/580xx provide-resolution path. **Audit-refinement TODO:** kiro-audit should treat nouveau-on-legacy-NVIDIA as valid instead of warning.

**★ 390xx provide-resolution fix — PROVEN (the decisive test).** VM `Kiro-E-jfs`, installed from the **`kiro-next-v26.06.07`** ISO (`nvidia_driver=390xx`, `ISO_BUILD` 17:42), boot line 3 `driver=nonfreechwd`. `Calamares.log` shows `kiro_remove_nvidia` discovered the baked **390xx** stack by real name and removed it in one transaction:
```
"Removing NVIDIA packages: nvidia-390xx-dkms nvidia-390xx-settings nvidia-390xx-utils"
.. Running ("pacman","-Rns","--noconfirm","nvidia-390xx-dkms","nvidia-390xx-settings","nvidia-390xx-utils")
nvidia-390xx-dkms 390.157-21  -27.19 MiB ; nvidia-390xx-utils -106.63 MiB ; nvidia-390xx-settings -1.51 MiB  → removed
```
**Install completed** (`kiro_final` ran, no abort); post-install only `linux-firmware-nvidia` remains; **`kiro-audit` 134 PASS / 0 WARN / 0 FAIL**. This is exactly the case the old hardcoded code broke: `pacman -Q nvidia-utils` resolved the provide (`nvidia-390xx-utils`) but `pacman -Rns nvidia-utils` could not → `target not found` → `nvidia-remove-failed` → **install aborted**. The fix (`installed_nvidia_stack()` via `pacman -Qq`, removing real variant names) resolves it — confirmed end-to-end on a real 390xx install. (`kiro-calamares-config@41d9388` / `-next@a7bcd09`.) **580xx** variant is the analogous path (same code, same provide mechanism); validate similarly when a 580xx ISO is installed.

**Verdict:** production `v26.06.07` (normal/open ISO) verified release-ready by full install (VM + metal-A + metal-B metal + Medion metal/line-3). Today's `kiro_remove_nvidia` install-blocking fix is **PROVEN** on the 390xx provide-resolution path (Kiro-E-jfs) — install no longer aborts on 390xx/580xx ISOs; the staleness gate for `41d9388` is cleared by this logged test. 580xx pending the same check.

---

## 2026-06-06 — Release GO: fresh full install from `kiro-v26.06.06` ISO — 134 PASS / 0 / 0

Ran `/kiro-ready` against the production `kiro-v26.06.06` ISO and did a clean end-to-end install from the live medium into a VirtualBox guest (UEFI/systemd-boot, unencrypted ext4 root). All release gates green → **GO, "you are ready to release."**

| Stage | Result |
|-------|--------|
| **Live-ISO** kiro-audit | 108 PASS / 6 WARN / **22 FAIL** — all expected live-medium state (kernels in squashfs, calamares present-to-install-from, ppd/tuned pins applied at install, archiso leftovers). Not blockers. |
| **Installed** kiro-audit | **134 PASS / 0 WARN / 0 FAIL** — "all checks passed". |
| Sysctl staleness verify | `/etc/sysctl.d/99-kiro-optimizations.conf` md5 `d6394931…` on the installed system is **byte-identical to `kiro-system-files@5cf21bf` HEAD** — confirms the 2026-06-06 sysctl reshuffle shipped and is tested, not stale. |

`/kiro-ready` full tally: 5 repos clean+pushed; no §1/§3 P1 TODO blockers; iso↔iso-next drift all intentional (`-next`/`-nemesis` package variants + a comment reflow in `partition.conf`); production ISO (built 08:13) postdates the latest non-doc commit (07:31, version-bump trio only); name-leakage scan **0 Tier-1/Tier-3** (only Tier-4 maintainer-script hygiene). `kiro-system-files 26.06-15` installed.

**Verdict:** production `v26.06.06` verified release-ready by full install. This supersedes the post-upgrade syscheck below as the stronger same-day evidence.

---

## 2026-06-06 — `kiro-system-files 26.06-15` post-upgrade syscheck on `Kiro-normal` VM — clean

Ran `/kiro-syscheck` against the `Kiro-normal` VirtualBox guest after upgrading **`kiro-system-files 26.06-14 → 26.06-15`** (`pacman -Syu`, hooks ran clean) on the freshly-installed v26.06.06 ISO (built same day 07:28, unencrypted ext4 root, systemd-boot/UEFI). The change is fully healthy — nothing in the journal, audit, or unit state traces back to it, and every artifact the package ships verified present and correct.

| Area | Result |
|------|--------|
| **kiro-audit** | **134 PASS / 0 WARN / 0 FAIL** ("all checks passed") |
| Failed units | 0 (`systemctl --failed` + audit) |
| Udev rules | all 10 present (60→68); IO schedulers correct |
| Systemd drop-ins | all 6 kiro drop-ins present (logind/system/journald/coredump/user/oomd) |
| Power | `ppd_base_profile=performance`, tuned active (`throughput-performance`), ppd inactive |
| Firewall | firewalld active+enabled, zone `public` |
| Printing | `cups.socket` enabled+active; `cups.service` inactive-until-triggered (correct) |
| Log rotation | `logrotate.timer` enabled+active |
| NIC | clean — zero ethtool/e1000e noise |
| CachyOS repo | `#[cachyos]` commented out (opt-in, as shipped) |
| Name leakage | **no Tier-1 leak** — `/etc/skel` and package-owned files clean; the only `/home/erik` hits are `.fehbg` + `/etc/passwd`, expected because this VM's user is literally named `erik` (the caveat case) |

Benign noise only, all pre-existing VM/live artifacts (not regressions from this change): `vboxsf 'tag'` / `vbg err -78` kernel lines, `pktsetup sr0` + `alsactl card0 exit 19` udev workers, `gkr-pam` keyring, Calamares `chcon`/EFI-no-ESP/`autoLoginUser` install-log warnings. One `sddm-helper crashed (exit 1)` appeared at the **reboot boundary** (SIGTERM, reboot.target queued) — transient, the current session logged in fine.

**Source state at test time:** `kiro-system-files` clean (matches deployed 26.06-15); `kiro-iso` only `M BUILD_TIMES.md` (internal build record, not a deploy gap); `kiro-calamares-config` clean.

**Verdict:** `kiro-system-files 26.06-15` verified clean on VM. Note: `/etc/os-release` reads stock "Arch Linux" by design (Kiro builds on Arch, keeps the Arch identity/logo) — not a branding gap.

---

## 2026-06-04 — Production ISO: three install modes (unencrypted / LUKS-ext4 / LUKS-btrfs) all PASS on VM

Tested the new **production** `kiro-iso` across three VirtualBox guests in parallel, covering the disk-layout matrix Calamares offers. All three booted into the installed system and pass `kiro-audit` clean (0 WARN / 0 FAIL):

| VM | Disk layout | Root unlock | kiro-audit |
|----|-------------|-------------|------------|
| `Kiro-normal`  | unencrypted, `sda2` → ext4 root | n/a | **132 PASS / 0 / 0** |
| `Kiro-E-ext4`  | LUKS: `sda2` → `crypto_LUKS` → ext4 root | passphrase | **132 PASS / 0 / 0** |
| `Kiro-E-btrfs` | LUKS: `sda2` → `crypto_LUKS` → btrfs root (subvols incl. `/.snapshots`, `/var/cache`); **separate encrypted swap** on `sda3` → `crypto_LUKS` → swap | passphrase | **133 PASS / 0 / 0** |
| `Kiro-E-xfs`   | LUKS: `sda2` → `crypto_LUKS` → xfs root; **separate encrypted swap** on `sda3` → `crypto_LUKS` → swap | passphrase | **133 PASS / 0 / 0** |
| `Kiro-E-jfs`   | LUKS: `sda2` → `crypto_LUKS` → jfs root (zram swap only) | passphrase | **132 PASS / 0 / 0** |

(The five baseline counts above are pre-`check_disk_format`; with that section added the same installs read 133/137/139/138/137 — see the follow-up note below.)

Notes:
- **LUKS version: LUKS2** on every encrypted container (both VMs, root **and** swap), confirmed via `cryptsetup luksDump`. Cipher `aes-xts-plain64`, 512-bit key, PBKDF **argon2id** (1 GiB memory cost) — modern Calamares defaults, not legacy LUKS1/PBKDF2.
- The btrfs-encrypted install lays down **two LUKS2 containers** — one for the btrfs root, a separate one for swap — both unlock and mount correctly. The `/.snapshots` subvolume is present (Calamares pre-stages the Kiro btrfs layout); snapshot stack remains opt-in via ATT (audit PASS, expected default).
- The btrfs run audits at **133** vs 132 for the two ext4 runs — the +1 is the two btrfs-specific checks (`/.snapshots` mounted + snapshot-stack-opt-in) replacing the single "root is ext4, not btrfs" check.
- No encryption-specific failures: no boot-time unlock errors, no failed units, package integrity intact on all three.

**Verdict:** encrypted (ext4 + btrfs) and unencrypted production installs all verified on VM.

**Follow-up shipped same day:** `kiro-audit` gained a `check_disk_format` section (kiro-system-files) that now asserts the encryption directly — LUKS2 per container, `sd-encrypt`/`encrypt` initramfs hook, `/crypto_keyfile.bin` 600 root:root, active dm-crypt mapping — plus INFO lines reporting the chosen root fstype/cipher. `kiro-report` got a matching `section_encryption` (root fs · LUKS2/N-containers · encrypted-swap yes/no), redaction-safe. Re-verified live on **all five VMs** with the new section: normal-ext4 133, LUKS-ext4 137, LUKS-btrfs 139, LUKS-xfs 138, LUKS-jfs 137 — all 0 WARN / 0 FAIL. Both checks read the root fstype generically, so xfs and jfs work with no fs-specific code. `/kiro-syscheck` inherits the asserts via its existing kiro-audit call.

**Bare-metal confirmation (two real machines, same v26.06.04 ISO):**
- **metal-A** — tested across two reinstalls, both **0 WARN / 0 FAIL**, "all checks passed":
  - unencrypted ext4 → **134 PASS** (`check_disk_format` reports `ext4 (unencrypted)`);
  - reinstalled btrfs-encrypted (LUKS2 root + separate encrypted swap) → **148 PASS** (LUKS2 ×2, `sd-encrypt` hook, keyfile 600, 2 dm-crypt mappings; snapshot stack opt-in installed & passing). kiro-report: `btrfs · LUKS2 (2 containers) · encrypted swap yes`, 0 UUID leaks.
- **metal-B** (`<ip>`, **encrypted** ext4-on-LUKS2 + separate encrypted swap, 2 containers) — **139 PASS / 0 WARN / 0 FAIL**, "all checks passed". On real hardware the encryption asserts all pass (LUKS2 ×2, `sd-encrypt` hook, `/crypto_keyfile.bin` 600 root:root, 2 active dm-crypt mappings); kiro-report shows `ext4 · LUKS2 (2 containers) · encrypted swap yes` with 0 raw UUIDs after redaction.

This **closes the bare-metal encrypted gap** — full-disk LUKS is now verified on real hardware, not just in VMs. No VM-artifact caveat on either box. Encrypted layouts now proven across ext4/btrfs/xfs/jfs (VM) plus encrypted-ext4 on metal (metal-B).

---

## 2026-05-31 — 3-mode NVIDIA driver: `nonfree` (UEFI) + `nonfreechwd` (BIOS) installs verified on VM; real-NVIDIA conflict case still pending

After the staleness clearance below was written, two functional changes shipped on 2026-05-31:
the **3-mode NVIDIA driver** (`free` / `nonfree` / `nonfreechwd` — boot-menu entries plus the
`kiro_remove_nvidia` + `chwd` gating in kiro-calamares-config) and the **kiro-skell split**
(edu-system-files; a user maintenance command, not boot/install logic).

Per-path status of the NVIDIA modes:

- **`driver=free`** (strip NVIDIA → mesa, open stack) — proven (2026-05-28 bare-metal baseline).
- **`driver=nonfree`** (keep the baked `nvidia-open-dkms`, no chwd) — proven on real modern NVIDIA hardware,
  and **VM install PASS (UEFI/systemd-boot, 2026-05-31).** `kiro_remove_nvidia` logged "Keeping NVIDIA packages
  … (baked nvidia-open-dkms)" → SKIPPED; `chwd` logged "Skipping chwd because 'driver=nonfree'". nvidia kept,
  chwd not run — exactly as designed.
- **`driver=nonfreechwd`** (chwd `--autoconfigure`) — **VM install PASS (logic verified).** First test on a
  VirtualBox guest, new ISO (UUID `2026-05-31-13-03-36`), "NVIDIA proprietary, auto-detect" entry; the
  updated `kiro-calamares-config` modules were confirmed baked in. From `/root/.cache/calamares/session.log`:
  `kiro_remove_nvidia` fired on `nonfreechwd` → `pacman -Rns --noconfirm nvidia-open-dkms nvidia-utils
  nvidia-settings` removed them (-131.99 MiB) → `Remove NVIDIA packages: SUCCESS`; then `chwd
  --autoconfigure` ran (`Start chwd` → `End chwd`, no `chwd-failed`/conflict). Confirms the remove-then-chwd
  clean-slate ordering works. **Still pending:** the NVIDIA *card* conflict case (chwd → `nvidia-open-dkms`
  on a modern card, or → `470xx`/`390xx` on an older one) — a VM routes to the `virtualbox` profile, so no
  NVIDIA driver was installed; Medion (Fermi) can only route to nouveau, never exercise this. Needs a real
  modern/mid NVIDIA box.

**Unrelated finding (not a blocker) — installed default kernel differs by firmware path:** the
**UEFI/systemd-boot** install defaults to **linux-cachyos** (correct, matches policy); the **BIOS/GRUB**
install defaults to **linux-zen** (booted system reported `7.0.10-zen1-1-zen`). cachyos should be the
post-install default on both — GRUB-path-only ordering issue, tracked for a post-launch fix. Both kernels
install and boot fine; this is a default-selection nit, not a failure.

**Verdict:** the 3-mode gating is **verified on VM** — `nonfree` (UEFI: nvidia kept, chwd skipped) and
`nonfreechwd` (BIOS: nvidia removed, chwd ran clean), with `free` per the 2026-05-28 baseline. **The one
remaining open verification** is chwd's proprietary NVIDIA install on real hardware (modern card →
`nvidia-open-dkms`, older → `470xx`/`390xx`) — a VM can't exercise it and Medion (Fermi) can't either.

---

## 2026-05-31 — v26.05.31 staleness clearance — no functional changes since 2026-05-28 test

All commits to `kiro-iso`, `kiro-calamares-config`, and `edu-system-files` since the 2026-05-28 bare-metal test (128 PASS / 0 WARN / 0 FAIL) are cosmetic only: trailing newline fixes on efiboot entries and `services-systemd.conf`, plus the version bump to `v26.05.31`. No shipped config, package list, or installer logic changed. The 2026-05-28 test result stands as the functional baseline for this release.

**Verdict:** test result carries forward — staleness cleared for v26.05.31 release.

---

## 2026-05-29 — chwd NVIDIA routing on Medion (nonfree path) — **PARTIAL: routing PASS, `nvidia-open-dkms` path untested** — real metal (Optimus laptop, UEFI)

**Environment:** Test install on **Medion** (`<host>`), an Optimus laptop — Intel HD (2nd-gen) iGPU + NVIDIA **GF108M / GeForce GT 620M** (Fermi, PCI `10de:0de9`). Booted with the **non-free** GRUB entry (`driver=nonfree`). Transcribed into the test log from the `bdca88b` findings so the chwd integration shipping in production has a logged test (was previously only in the kiro-iso CHANGELOG).

**chwd routing — PASS.** Calamares log confirms `Kernel parameter 'driver' = nonfree` → `chwd --autoconfigure`, which made the right per-device calls: `intel` for the iGPU and **`nouveau` for the GT 620M**. chwd's device DB classifies that Fermi card as nouveau (not 390xx), so it never attempted a proprietary driver — pulled `nouveau-fw` + mesa/opencl and finished cleanly. Installed system runs Intel `i915` + Xorg `modesetting`; display healthy.

**Patched chwd shipped — PASS (by inspection).** Installed box carries **`chwd 1.21.0-4`** (our patched build); `/var/lib/chwd/db/pci/graphic_drivers/profiles.toml` shows the patched `[nvidia-open-dkms]` block (`nvidia-open-dkms` + per-kernel `-headers`, old `${kernel}-nvidia-open` prebuilt logic gone). `linux-cachyos-nvidia-open` not installed.

**KNOWN GAP — `nvidia-open-dkms` proprietary path NOT exercised.** Medion's Fermi card routed to nouveau, so the `nvidia-open-dkms` profile never fired. The modern-NVIDIA + nonfree scenario (chwd selects `nvidia-open-dkms`, DKMS **builds** not just `added`, `nvidia-smi` works, no `linux-cachyos-nvidia-open`) is confirmed present/correct in config but **never run end-to-end**. Needs a box with a modern NVIDIA GPU that chwd routes to that profile. **Open at launch — documented limitation; install is non-fatal (nouveau fallback), and `nvidia-open-dkms` is known to build on 7.0 kernels.**

**KNOWN DEAD — `nvidia-390xx` (390.157) cannot build on the 7.0 kernel.** Manual DKMS build fails `nvidia/os-interface.c:1136: error: 'screen_info' undeclared` (removed from modern kernels); the EOL 390 branch is non-viable. For Fermi-class cards, **nouveau is the only working driver** — which is what chwd picks. The `nvidia_driver=390xx` ISO option + chwd `nvidia-dkms-390xx` profile are effectively dead; `470xx` likely the same (verify). A card routed there gets a driverless (non-fatal) system. See MASTER_TODO §1.

**Verdict:** chwd integration itself is sound and tested for the nouveau/Intel cases. The proprietary `nvidia-open-dkms` install is shipped-but-unverified — a known, documented launch limitation, not a brick risk.

---

## 2026-05-28 — cachyos+zen, **first bare-metal install, all-green** — real metal (UEFI, Intel desktop + Samsung 860 EVO SSD)

**Environment:** Live ISO `v26.05.28` booted on a bare-metal Intel desktop (UEFI/systemd-boot, Samsung 860 EVO 250GB). Install monitored over SSH from the dev box after `kiro-enable-ssh` on the live session. The Calamares cleanup wave from the morning's VM session carried over cleanly — no `qemu-guest-agent` or `virtualbox-guest-utils` left over after the chroot cleanup.

**Boot + install:** PASS end-to-end. Reboot into `linux-cachyos 7.0.10` is clean; SDDM + XFCE come up; sshd off by default on the installed system (correct).

**Score: 128 PASS / 0 WARN / 0 FAIL** (`kiro-audit`) — **first-ever zero-WARN result**. The long-standing `multilib missing` WARN was removed earlier today (multilib intentionally out of scope for Kiro), so this is the first audit that runs entirely silent. Coverage now includes the full Garuda-imports surface: oomd drop-ins (system + user slice), mei/mei_me blacklist, `btusb reset=1`, zswap disabled, NM `unmanaged-lo`, sysctl baseline (8 values), resolved mDNS off (avahi owns mDNS), key-file permissions, cgroup delegation, ananicy-cpp, firewalld, logrotate.timer, ZRAM 4G zstd, all 10 udev rules.

**Boot time (kiro-audit info):** firmware 13.6s + loader 5.4s + kernel 2.1s + userspace 4.0s = **25.2s total**. Firmware dominates on bare metal as expected (vs ~1s on a VM).

**Failed units: 0. NIC noise: 0. Calamares Python tracebacks: 0.** Only first-boot baseline noise: `alsactl restore` exit 19 on card0/card1 (no saved state yet — normal on a freshly-installed system), `bluetoothd` hci0 default-config, `gkr-pam: unable to locate daemon control file` (well-known SDDM/gnome-keyring cosmetic).

**Fixes from earlier sessions that held on bare metal:**
- Cmdline-dedup ([kiro-calamares-config](../kiro-calamares-config) `8195c9f`) — bootloader audit clean, no duplicate `rw root=UUID=`.
- `cups.socket` enabled by Calamares (2026-05-26 fix) — socket active, service inactive-until-triggered as designed.
- `logrotate.timer` enabled by Calamares (2026-05-26) — file-based log rotation persists across reboot.
- `firewalld` default-on (2026-05-25 ufw→firewalld swap) — `active`+`enabled`, zone `public`.
- `linux-cachyos` boot default, `linux-zen` fallback — both kernels installed, both initramfs files generated, both systemd-boot loader entries written.
- `kiro-enable-ssh` flow: `pacman -Sy` + openssh reinstall + firewalld rule add (firewalld correctly logged `ALREADY_ENABLED: ssh` since the rule was already present in the default zone).

**Post-install actions performed during the session:**
- `pacman -Syu` picked up `archlinux-tweak-tool-gtk4-git 368→370` + `exfatprogs 1.4.0→1.4.1`. 1 pending update remains.
- `kiro-enable-ssh` to make the installed system reachable for follow-up syscheck.

**Hardware quirks (informational only, none actionable):** SGX disabled in BIOS; MDS / MMIO Stale Data / VMSCAPE SMT mitigation advisories at boot (standard Intel/SMT); Samsung 860 EVO kernel ATA quirks auto-applied (`noncqtrim`, `zeroaftertrim`, `noncqonati`, `nolpmonati`); `intel_pmc_core` BAR-overlap notice (common Intel platform-driver chatter).

**Verdict:** Bare-metal milestone unlocked. The 2026-05-28 cachyos+zen ISO is now proven on both VirtualBox and real Intel desktop hardware, with a strictly cleaner audit than every prior VM run. The "two physical machines to test next" item from the prior entry is now half-cleared — one more bare-metal pass would close it.

---

## 2026-05-28 — cachyos+zen, **fixes verified** — VirtualBox VM (UEFI, Intel i7-10700K)

**Environment:** Same "Kiro" VirtualBox VM, UEFI/systemd-boot. New ISO built after [kiro-calamares-config](/home/erik/KIRO/kiro-calamares-config) commits `8195c9f` (multi-kernel install fixes: cmdline dedup + mkinitcpio churn cut) and `b49668c` (.gitignore for makepkg artifacts), plus [calamares-3.4.2.r4.g841b478-6](/home/erik/KIRO-PKG-BUILD/calamares-3.4.2.r4.g841b478-6/) package carrying the bootloader/main.py `list()` defensive copy. Calamares `3.4.3.20260528-841b4785-dirty`. Host: <vm-host>.

**Boot + install:** PASS, both fixes verified.

### Results vs the morning's baseline install

| Metric                                | Baseline (07:21 install) | Post-fix (08:43 install) |
|---------------------------------------|--------------------------|--------------------------|
| `==> Building image` passes in log    | 10 (5 hook-fires × 2 kernels) | **2** (1 explicit Calamares pass × 2 kernels) |
| Install duration (Calamares start→end) | ~4 min                   | **~40 sec**              |
| `/etc/kernel/cmdline`                 | duplicated `rw root=UUID=…` | **single** `rw root=UUID=…` |
| zen entry `options` line              | duplicated                | **clean**                |
| cachyos entry `options` line          | clean (first call)        | clean                    |
| `kiro-audit`                          | 117 / 1 WARN / 0 FAIL     | 117 / 1 WARN / 0 FAIL    |
| Failed systemd units                  | 0                        | 0                        |

### Evidence in the log (`/var/log/Calamares.log`)

```
1171: [PYTHON JOB]: "Suppressed upstream mkinitcpio pacman hook:
      /tmp/calamares-root-.../etc/pacman.d/hooks/90-mkinitcpio-install.hook -> /dev/null"
1189: [PYTHON JOB]: "  Suppress mkinitcpio hook: SUCCESS"
1733: [PYTHON JOB]: "  Restore mkinitcpio hook: SUCCESS"
```

The two `==> Building image` passes are the official Calamares `initcpiocfg` + `Creating initramfs with mkinitcpio…` job — exactly the source-of-truth pass that has to run. All four redundant hook-triggered passes from the morning install (`kiro_remove_nvidia` DKMS removal, `pacman -Rs mkinitcpio-archiso`, two `kiro_ucode` microcode triggers) are now silently suppressed. `kiro_final` then removes the `/dev/null` symlink so the user's first `pacman -Syu` rebuilds initramfs normally on kernel upgrades.

### Boot-loader entries (both clean)

`/boot/efi/loader/entries/`:

- `db6392…-7.0.10-1-cachyos.conf` — current entry, `sort-key=kiro`, single-clean cmdline
- `db6392…-7.0.10-zen1-1-zen.conf` — selectable from menu, single-clean cmdline (was duplicated in baseline)

Both inherit the same `quiet nowatchdog rw root=UUID=… resume=UUID=… systemd.machine_id=…`, only the `linux`/`initrd` paths differ per kernel.

### Not tested this session (queued for bare-metal pass)

- Two physical machines to test next per [README + RESUME flow](RESUME-not-applicable).
- Picking zen as the default at install (would need a build with `kernel="linux-zen linux-cachyos"` reversed — current test boots cachyos by default and zen from the menu only).

### Dev-side wins from the same session (not user-visible)

- `kiro-calamares-config-*.pkg.tar.zst` size dropped from **97 MB** to expected ~5–7 MB after stripping the makepkg `calamares/` bare-clone artifact from the package source.
- `kiro-enable-ssh` now does `pacman -Sy` first and (on the live ISO only) sets `liveuser`'s password to a known value so SSH actually works after the one-command opt-in — verified the live-ISO gate via `/run/archiso/bootmnt` is a no-op on the installed system (this install correctly logged "Not on live ISO… skipping").

---

## 2026-05-28 — cachyos+zen default kernels — VirtualBox VM (UEFI, Intel i7-10700K)

**Environment:** "Kiro" VirtualBox VM, UEFI/systemd-boot. Live ISO built today after the [build-the-iso.sh:101](build-scripts/build-the-iso.sh) `kernel=` flip from `linux-lqx` → `linux-cachyos linux-zen`. Calamares 3.4.3.20260528-841b4785-dirty. Host: <vm-host>.

**Boot:** PASS — live ISO boots `7.0.10-1-cachyos` (cachyos = first in the space-separated `kernel=` list = live-boot per the [build-the-iso.sh:101](build-scripts/build-the-iso.sh) contract). XFCE desktop comes up clean, "Install kiro" launcher pre-trusted (the launcher-trust fix from earlier today held).

**Install:** PASS — Calamares completes end-to-end. `START CALAMARES` 07:20:53 → final `Saving files…` 07:24:50 = **~4 minutes total install**. Both kernels (`linux-cachyos` + `linux-zen`) + their `-headers` land in the target; both initramfs files generated; both systemd-boot loader entries written.

**Score: 117 PASS / 1 WARN / 0 FAIL** (`kiro-audit`). The WARN is the expected/intentional `multilib missing from pacman.conf`. **This validates today's kernel-agnostic kiro-audit work end-to-end on a kernel we had never tested with the audit before** — the previous lqx-hardcoded code would have produced 6 spurious FAILs on cachyos.

**Boot loader:** systemd-boot 260.1-2-arch, current entry `e6033dc5...-7.0.10-1-cachyos.conf`. Two entries on disk in `/boot/efi/loader/entries/` — cachyos (default, `sort-key=kiro`) + zen (selectable). Boot time: 14.066s total (kernel 6.745s + userspace 7.321s).

**Kernel-agnostic chain proven end-to-end:**
- Build side: [kiro-iso/build-scripts/build-the-iso.sh](build-scripts/build-the-iso.sh) `apply_kernel()` rewrote `packages.x86_64` + every boot loader template from a single `kernel=` variable.
- Install side: `kiro_kernel` Calamares module detected both kernels from the live medium, wrote slim `PRESETS=('default')` presets for each (NO fallback ever built — wins half the mkinitcpio time for free).
- Audit side: kernel-agnostic `kiro-audit` (today's change) validates whatever's installed via `/usr/lib/modules/*/pkgbase`.

### Findings

**[BUG, cosmetic] zen boot-loader entry has duplicated `rw root=UUID=…`**

The cachyos `.conf` cmdline is clean:
```
options    quiet nowatchdog rw root=UUID=021e749f-… systemd.machine_id=…
```
The zen `.conf` cmdline has `rw root=UUID=…` twice:
```
options    quiet nowatchdog rw root=UUID=021e749f-… rw root=UUID=021e749f-… systemd.machine_id=…
```
Root cause: `/etc/kernel/cmdline` on the installed system **itself** is duplicated (`quiet nowatchdog rw root=UUID=… rw root=UUID=…`). cachyos entry was generated first (clean cmdline) → clean entry; zen entry generated after the duplication → carries the dupes. So one of Calamares' modules is writing `/etc/kernel/cmdline` twice (appending instead of overwriting on the second pass) — likely `kiro_before` or `initcpiocfg` re-running. Boot-functional (kernel ignores duplicate params) but ugly and will compound on future kernel installs. **Fix candidate:** locate the second writer in `kiro-calamares-config`, switch from append to write-or-overwrite.

**[PERF] mkinitcpio ran FIVE times during install — 10 kernel builds total**

Search `==> Building image from preset` in `/var/log/Calamares.log` returns five passes:
1. ~07:23:?? — during `kiro_remove_nvidia` / `kiro_before` window (after `kiro_kernel` writes presets)
2. 07:24:08 — Calamares's own `Creating initramfs with mkinitcpio…` job (24/41), running `mkinitcpio -P`
3. 07:24:16 — triggered by `pacman -Rs --noconfirm mkinitcpio-archiso`
4. 07:24:26 — triggered by `kiro_ucode` (microcode reinstall)
5. ~07:24:35 — second pass after another microcode-related action

Each pass builds both kernels → 10 builds. The slim-preset win is already taken (every pass is `'default'` only, no fallback). The remaining churn is consolidation: defer mkinitcpio until the LAST preset/cmdline change, then run `mkinitcpio -P` once. Standard mechanism: symlink `/etc/pacman.d/hooks/90-mkinitcpio-install.hook` → `/dev/null` in the chroot during install, run it explicitly at the end. Estimated save: ~30-60s of a ~4min install.

**[PERF] microcode reinstall churns mkinitcpio twice on its own**

`kiro_ucode` triggers two mkinitcpio runs in the same job — `intel-ucode-20260512-1 is up to date -- reinstalling` followed by `warning: could not get file information for boot/intel-ucode.img`. Whatever `kiro_ucode` is doing (install correct ucode, remove wrong one) is firing the pacman mkinitcpio hook twice. Same fix as above resolves it.

**[INFO] /syscheck needs no updates**

Erik asked whether `/syscheck` needs updating. It does not — the spec at [~/.claude/commands/syscheck.md](file:///home/erik/.claude/commands/syscheck.md) has zero kernel-name hardcoding. Its kernel-related checks delegate to `journalctl -k` (kernel-agnostic) and `kiro-audit` (now kernel-agnostic). All 17 items work unchanged on cachyos/zen.

**[INFO] Calamares.log warnings — all known-benign**

`chcon` ×8 (no `chcon` on Kiro per `project_calamares_chcon_benign`), transient "EFI but no ESP" before partitioning, Qt UI warnings, `WARNING: Unknown GS key autoLoginUser` (Calamares config key it doesn't recognise — minor cleanup item, not a defect), `Possibly missing firmware for module: 'adf7242'/'softing_cs'` (obscure modules, standard Arch noise). Zero Python tracebacks, zero failed jobs.

**Failed systemd units after first boot:** zero.

**Pending updates at test time:** 0.

**Not tested this session (queued for next two machines):** bare-metal install (Erik will burn the ISO and test on two physical machines next), zen as the **default** (would need a second build with `kernel="linux-zen linux-cachyos"` reversed — current test boots zen only from the boot loader menu).

---

## 2026-05-28 — hardened-kernel live ISO (VirtualBox, UEFI) — launcher-trust focus

**Environment:** "Kiro" VirtualBox VM, UEFI. Live ISO built with `kernel="linux-hardened"`. Kernel `7.0.9-hardened1-1-hardened`.

**Boot:** PASS — live hardened kernel boots to the XFCE desktop; `kernels` reports `7.0.9-hardened1-1-hardened`. Validates the kernel-agnostic selector + `kiro_kernel` on the live side for a 4th kernel family.

**Launcher trust (session focus):**
- airootfs autostart approach found **broken** — helper shipped `644` (lost `+x` through the overlay), so the "Untrusted application launcher" prompt persisted.
- Reworked to a systemd **user** service shipped via the `calamares` package. Body **proven**: `systemctl --user start kiro-trust-launchers` → launcher trusted → Calamares launches, no prompt.
- Auto-fire did **not** happen unattended: service `enabled` but `inactive (dead)` — XFCE doesn't activate `graphical-session.target`. **Fix applied** (unit → `default.target`); **pending** verification on a rebuilt/republished calamares ISO.

**Not tested this session:** full Calamares install + `kiro-audit` (focus was launcher trust); hardened install-side (`kiro_kernel` copying `vmlinuz-linux-hardened` to the target) still to confirm.

---

## 2026-05-25 — v26.05.25 — the test box (bare metal, UEFI, Intel)

**Environment:** the test box — bare-metal Kiro on ASUS STRIX Z270H GAMING, Intel Core i7-7700K, Intel I219-V NIC (e1000e), UEFI/systemd-boot. Kernel `linux-lqx 7.0.10-lqx1-1-lqx`. Installed from the `v26.05.25` ISO (built Mon May 25 14:04 CEST).

**Boot:** PASS — UEFI boot via systemd-boot.
**Boot time:** 24.176s total (firmware 13.376s + loader 5.434s + kernel 1.655s + userspace 3.709s). Firmware POST dominates; Kiro's own userspace is 3.7s.

**Install:** Calamares bare-metal install completed. Post-install cleanup verified via `pacman.log`: `grub` removed (systemd-boot), VM-guest packages removed (`open-vm-tools`, `qemu-guest-agent`, `virtualbox-guest-utils`), live-only `kiro-calamares-config` removed, and `do-not-suspend.conf` removed on install (new `kiro_final` cleanup).

**Score: 110 PASS / 1 WARN / 0 FAIL** (`kiro-audit`). The single WARN is multilib intentionally disabled (re-enabled via one click in ATT — not a defect).

**Comprehensive retest — three audits run:**
- **`/syscheck`** — clean. NIC e1000e quiet (the `62-network-optimization.rules` fix from v26.05.24 is holding — no ethtool errors). 0 failed units. firewalld active + enabled (zone `public`). tuned active / power-profiles-daemon inactive, profile `balanced`. All 10 udev rules present. ZRAM 4G/zstd active. All 8 sysctl security baselines correct.
- **`/kiro-check`** — Source-to-installed integrity **CLEAN**. `10-archiso.conf` removed on install, all live-env survivors cleaned, no config drift, all 18 `edu-system-files` scripts present (under their current `kiro-` prefixed names).
- **`Calamares.log`** — no errors or tracebacks. Only benign warnings: `chcon` ×8 (upstream SELinux-distro noise, no `chcon` on Kiro), a transient "EFI but no ESP" before partitioning, and Qt/firmware cosmetics.

**Finding — cosmetic, not a defect:** hostname left at the install default `<user>-systemproductname` (DMI-derived `<username>-<product>`). Install-time choice, user-overridable with `hostnamectl set-hostname`; did not affect any subsystem (it did mean the chosen `.local` mDNS name didn't resolve until set).

**Pending updates at test time:** 0

---

## 2026-05-24 — v26.05.24 (kiro-next) — the test box (bare metal, UEFI, Intel)

**Environment:** the test box — bare-metal Kiro on ASUS STRIX Z270H GAMING, Intel Core i7-7700K, Intel I219-V NIC (e1000e), UEFI/systemd-boot. Kernel `linux-lqx 7.0.10-lqx1-1-lqx`. Installed from the `kiro-next-v26.05.24` ISO (built Sun May 24 12:45 CEST). Resume/swap config also cross-checked on a VirtualBox guest.

**Boot:** PASS — UEFI boot via systemd-boot.
**Boot time:** 17.8s total (firmware 6.9s + loader 5.4s + kernel 1.7s + userspace 3.8s); graphical.target at 3.8s userspace.

**Install:** Calamares completed with a **dedicated swap partition** chosen during partitioning (new `kiro-calamares-config-next` feature). Post-install audit via `kiro-audit` (SSH):

**Score: 92 PASS / 0 WARN / 0 FAIL**

**Hibernate / suspend (the focus of this build):**
- **Suspend (S3):** PASS on bare metal.
- **Hibernate → resume (S4):** PASS on bare metal. Resume config verified correct: `resume` hook present in the built initramfs and ordered after `block`/before `filesystems`; kernel cmdline `resume=UUID=` matches the swap partition; `/sys/power/state` includes `disk`; swap ≥ RAM. The `Unable to resume from device … offset 0, continuing boot process` line on a *cold* boot is expected (no saved image present), not a failure.
- **VirtualBox note:** hibernate could **not** be validated in the VM — `vmwgfx` aborts the freeze with `Can't hibernate while 3D resources are active` (exit -16) whenever VMSVGA 3D acceleration is enabled. This is a VirtualBox virtual-GPU limitation, **not** a distro bug; bare metal (above) is the authoritative test.

**Finding — fixed (cosmetic):** Two boot-time `ethtool` errors from `62-network-optimization.rules` on the I219-V — `ethtool -C … rx-frames/tx-usecs/tx-frames` (exit 1) and `ethtool -K … gso on` (exit 92). The rule wrongly applied server-NIC knobs to all `e1000e` devices. Networking was unaffected. Fixed in `edu-system-files` commit `36b4f77` (split e1000e to `rx-usecs` only, dropped from GSO line). **Shipped** in the v26.05.24 ISO rebuilt the same day at 16:53 (after the 14:48 commit) — the corrected rule and a clean boot (no ethtool errors) were confirmed on the installed VM via `/kiro-ready` on 2026-05-24.

**Pending updates at test time:** 0

---

## 2026-05-19 — v26.05.19 — VirtualBox (UEFI, Intel, NAT)

**Environment:** VirtualBox 7.x, UEFI firmware, Intel CPU (6 cores), NAT networking with SSH port forwarding host:<port>→guest:22

**Boot:** PASS — UEFI boot via systemd-boot, linux-lqx 7.0.9-lqx1-1-lqx kernel loaded

**Install:** Calamares install completed. Post-install audit via `kiro-audit` (SSH):

**Score: 93 PASS / 0 WARN / 0 FAIL**

Notable passing checks vs previous build:
- `kiro-calamares-config-next` removed — previously FAIL, now PASS
- SSH override (`10-archiso.conf`) absent on installed system — PASS
- CUPS permissions (`classes.conf`, `printers.conf`) 600 — PASS
- All 8 sysctl security values correct — PASS
- ZRAM: zstd, 4G, active — PASS
- No failed systemd units — PASS
- Package integrity (`pacman -Qk`) — PASS

**Boot time:** 10.9s (kernel 3.0s + userspace 7.8s)
**Pending updates at test time:** 0

---

## 2026-05-18 — v26.05.18.01 — VirtualBox (UEFI, Intel, NAT)

**Environment:** VirtualBox 7.x, UEFI firmware, Intel CPU (amd-ucode correctly absent), NAT networking with SSH port forwarding 2222→22

**Boot:** PASS — UEFI boot via systemd-boot, linux-lqx 7.0.9-lqx1-1-lqx kernel loaded

**Install:** Calamares install completed. Post-install audit via `audit.sh`:

| Check                                              | Result   |
|----------------------------------------------------|----------|
| Kernel (linux-lqx running)                         | PASS     |
| Boot files (vmlinuz-linux-lqx, initramfs)          | PASS     |
| Microcode (intel-ucode, no amd-ucode)              | PASS     |
| mkinitcpio (no archiso hook, has microcode/kms)    | PASS     |
| linux-lqx.preset exists, linux.preset removed      | PASS     |
| PipeWire stack complete, pulseaudio absent         | PASS     |
| calamares + mkinitcpio-archiso removed             | PASS     |
| kiro-calamares-config removed                      | **FAIL** |
| Calamares live-only artifacts cleaned up           | PASS     |
| /root permissions 700, sudoers.d 750, polkit 750   | PASS     |
| EDITOR=nano, Bluetooth AutoEnable=true             | PASS     |
| makepkg.conf optimized (MAKEFLAGS, PKGEXT, !debug) | PASS     |
| Pacman repos (nemesis_repo, chaotic-aur, multilib) | PASS     |
| ohmychadwm + XFCE desktop entries                  | PASS     |
| SDDM edu-simplicity theme                          | PASS     |
| User groups (wheel, audio, video, storage…)        | PASS     |
| Services (NetworkManager, sddm, bluetooth)         | PASS     |
| shadow/gshadow 400 permissions                     | PASS     |
| NVIDIA (correctly absent, no GPU)                  | PASS     |
| systemd-boot installed                             | PASS     |
| Package integrity (pacman -Qk)                     | PASS     |

**Score:** 63 PASS, 1 WARN (/etc/calamares dir leftover — caused by FAIL below), 1 FAIL

**Known issue:** `kiro-calamares-config` not removed post-install — `kiro_final` removal step fails silently (pacman lock race suspected). Package is manually removable. Does not affect system functionality.

**BIOS/syslinux boot path:** Not tested (VirtualBox uses UEFI). See TODO.md.
