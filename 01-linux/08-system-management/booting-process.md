# Linux Booting Process

Booting = powering up the entire system and starting the OS at kernel level.

**Flow:** Power On → BIOS/UEFI → POST → Boot device selection → GRUB (bootloader) → Kernel + initramfs → systemd (PID 1) → System services → Login screen

## 1. Power-On & Hardware Initialisation
- When you press the power button, electrical power flows and wakes up the CPU.
- The CPU begins executing instructions from a fixed firmware location.

## 2. BIOS / UEFI Starts
- BIOS (older) / UEFI (modern) firmware runs its own internal code.
- It initialises essential hardware: CPU, RAM, keyboard, disk controller, GPU.
- BIOS = Basic Input Output System
- UEFI = Unified Extensible Firmware Interface

## 3. POST (Power-On Self-Test)
- Firmware checks that basic hardware works.
- Detects memory, disk, CPU and ensures no major faults.
- On error: beeps / error messages.

## 4. Boot Device Selection
- BIOS/UEFI reads the boot order (SSD → HDD → USB → Network).
- Finds a bootable device.

## 5. Load Bootloader
- BIOS: loads the MBR (Master Boot Record) from the first sector of the disk.
- UEFI: loads a `.efi` bootloader file (like `grubx64.efi`) from the EFI System Partition (ESP).
- The bootloader's job is to boot a kernel.
- In Linux the bootloader is usually **GRUB**.

## 6. GRUB (Bootloader)
- Reads its config: `/boot/grub2/grub.cfg` (path can vary by distro).
- Loads:
  - Linux kernel → `/boot/vmlinuz-*`
  - initramfs → temporary initial filesystem
  - Kernel parameters → `quiet`, `root=/dev/...`, `ro`, `console=ttyS0`, etc.
- What GRUB does:
  - Displays the GRUB menu
  - Lets the user choose a kernel or recovery mode
  - Passes the chosen kernel + parameters to the CPU

## 7. Kernel Initialisation
- Once loaded into RAM, the kernel begins:
  - Sets up memory management
  - Detects CPU, initialises drivers
  - Starts hardware subsystems (PCI, USB, storage)
  - Uses initramfs to detect disk, filesystem, NVMe, LVM and mount the root filesystem
- It spawns the first user-space process → **PID 1**.

## 8. initramfs (Initial RAM Filesystem)
- A small temporary filesystem used before the real root filesystem is available.
- Has basic drivers: storage, RAID, LVM, filesystem modules.
- Purpose: load disk drivers, decrypt the disk (if encrypted), mount the root filesystem.
- Once the real root filesystem is mounted, initramfs is discarded.

## 9. PID 1 → systemd Starts
- The very first user-space process is systemd: `/usr/lib/systemd/systemd`
- Historically this was `init` (SysVinit on older systems); modern Linux uses systemd (AL2023, RHEL, Fedora, Ubuntu, Debian).
- systemd responsibilities:
  - Mount filesystems
  - Bring up networking
  - Start all system services
  - Manage targets (runlevels)
  - Handle logging (`journald`)

## 10. Starting System Services
- systemd starts services in parallel.
- Examples: `sshd`, NetworkManager, firewalld, docker, crond.

## 11. Login Prompt Appears
- Finally, Linux hands control to the user.
- GUI systems: GDM / KDM / LightDM loads the graphical login.
- Server systems: console login on TTY (tty1, tty2, etc.) or SSH for remote access.
- SSH login is allowed once networking is up.

## Interview one-liner
"When power is switched on, BIOS/UEFI runs POST and finds a bootable device, loads GRUB, GRUB loads the kernel and initramfs into RAM, the kernel mounts the root filesystem and starts systemd as PID 1, systemd starts services, and finally the login prompt appears."

## Quick self-check
1. What is the difference between BIOS and UEFI boot?
2. Why is initramfs needed before mounting the real root filesystem?
3. What is PID 1 in modern Linux, and what does it do?
## Flowchart

```mermaid
flowchart TD
    A["Power On"] --> B["BIOS / UEFI"]
    B --> C["POST"]
    C --> D["Boot Device Selection"]
    D --> E["GRUB Bootloader"]
    E --> F["Kernel + initramfs"]
    F --> G["Root Filesystem Mount"]
    G --> H["systemd - PID 1"]
    H --> I["System Services"]
    I --> J["Login Screen"]
```
