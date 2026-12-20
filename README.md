# grub-cachyos-nvidia

### !! Use only on [CachyOS](https://cachyos.org) or other Arch-based !!

Custom [GRUB](https://www.gnu.org/software/grub/) config and install script for [CachyOS](https://cachyos.org) with NVIDIA GPUs. Sets up a 3s timeout FullHD boot menu and adds kernel tweaks for lower latency and better frame pacing.

### What's inside

install.sh backs up your current /etc/default/grub, replaces it with the tuned grub config, and updates /boot/grub/grub.cfg.
Main tweaks in /etc/default/grub:
```ini
GRUB_TIMEOUT='3'
GRUB_TIMEOUT_STYLE=menu
GRUB_GFXMODE=1920x1080,auto
GRUB_THEME='/usr/share/grub/themes/cachyos/theme.txt'
GRUB_CMDLINE_LINUX_DEFAULT='nvidia-drm.modeset=1 nvidia_drm.fbdev=1 nvidia.NVreg_UsePageAttributeTable=1 nvidia.NVreg_EnablePCIeGen3=1 idle=nomwait threadirqs preempt=full nowatchdog nmi_watchdog=0 tsc=reliable clocksource=tsc split_lock_detect=off transparent_hugepage=always quiet loglevel=0 rd.systemd.show_status=auto rd.udev.log_level=3'
```

* **NVIDIA:** `nvidia-drm.modeset=1`, `nvidia_drm.fbdev=1`, `NVreg_UsePageAttributeTable=1`, `NVreg_EnablePCIeGen3=1` (X11/DRM KMS + PAT + PCIe Gen3)

* **Kernel & Latency:** `preempt=full`, `threadirqs`, `idle=nomwait`, `split_lock_detect=off`, `transparent_hugepage=always`, `tsc=reliable`, `clocksource=tsc`, `nowatchdog`, `nmi_watchdog=0`

* **Menu:** CachyOS theme in 1920x1080, 3s timeout, OS Prober enabled

### Resources
* [CachyOS](https://cachyos.org) 
* [GNU GRUB](https://www.gnu.org/software/grub/) 
* [Arch Wiki (NVIDIA)](https://wiki.archlinux.org/title/NVIDIA)
* [Arch Wiki (GNU GRUB)](https://wiki.archlinux.org/title/GRUB)

### Requirements

• **OS:** CachyOS (or Arch-based)

• **GPU:** NVIDIA (`nvidia` / `nvidia-open`)

• **Boot:** GRUB (UEFI / GPT)

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/xfcruger/grub-cachyos-nvidia.git
   ```

2. Go to directory:
   ```bash
   cd grub-cachyos-nvidia
   ```

3. Make executable and run:
   ```bash
   chmod +x install.sh
   ./install.sh
   ```

4. Reboot your system:
   ```bash
   systemctl reboot
   ```

### Verification

After reboot, check active kernel flags:
```bash
cat /proc/cmdline
```

### License

Distributed under the [MIT License](LICENSE). See `LICENSE` for more information.

