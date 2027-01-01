# ActionsBuildOpenWRT
Build OpenWRT By Github Actions

目前自用版本。

源代码为ImmortalWrt；防火墙为nftables。


## 已安装插件

### x86_64

- luci-app-adguardhome 
- luci-app-advancedplus 
- luci-app-attendedsysupgrade 
- luci-app-cpu-perf 
- luci-app-cpu-status 
- luci-app-ddns-go 
- luci-app-diskman 
- luci-app-fileassistant 
- luci-app-filebrowser-go 
- luci-app-firewall 
- luci-app-interfaces-statistics 
- luci-app-log-viewer 
- luci-app-mihomo 
- luci-app-msd_lite 
- luci-app-netdata
- luci-app-opkg 
- luci-app-ramfree 
- luci-app-syscontrol 
- luci-app-tailscale 
- luci-app-taskschedule 
- luci-app-temp-status 
- luci-app-ttyd 
- luci-app-turboacc 
- luci-app-upnp 
- luci-app-vlmcsd 
- luci-app-wechatpush 
- luci-app-wolplus 
- luci-app-xupnpd 

### Raspberry Pi 4 Model B

- luci-app-adguardhome 
- luci-app-advancedplus 
- luci-app-attendedsysupgrade 
- luci-app-cpu-perf 
- luci-app-cpu-status 
- luci-app-ddns-go 
- luci-app-diskman 
- luci-app-fileassistant 
- luci-app-filebrowser-go 
- luci-app-firewall 
- luci-app-interfaces-statistics 
- luci-app-log-viewer 
- luci-app-mihomo 
- luci-app-msd_lite 
- luci-app-netdata
- luci-app-opkg 
- luci-app-ramfree 
- luci-app-syscontrol 
- luci-app-tailscale 
- luci-app-taskschedule 
- luci-app-temp-status 
- luci-app-ttyd 
- luci-app-turboacc 
- luci-app-upnp 
- luci-app-vlmcsd 
- luci-app-wechatpush 
- luci-app-wolplus 
- luci-app-xupnpd 

## 已安装主题

- luci-theme-maofan（猫饭，x86_64；来自 `openwrt_kiddin9` feed，依赖 `luci-app-maofan` 和 `maofan-data`）
- luci-theme-vantage（x86_64；含 luci-app-vantage Dashboard 和简体中文翻译）

## 更新日志

### 20270101

- x86_64：新增 Tailscale 管理界面 `luci-app-tailscale`（来自已有的 `openwrt_kiddin9` feed，v2.0.5-r10）及简体中文翻译 `luci-i18n-tailscale-zh-cn`
- 该 LuCI 应用自带 ucode 后端和 Tailscale 二进制在线更新器，会在首次配置时自行下载 `tailscale` 可执行文件，因此不再单独选择 packages feed 的 `tailscale` 包；两者都会安装 `/etc/init.d/tailscale` 和 `/etc/config/tailscale`，同时选择会文件冲突
- x86_64：新增猫饭主题 `luci-theme-maofan`（来自已有的 `openwrt_kiddin9` feed，v1.3.6-r8），随包带入它依赖的 `luci-app-maofan` 和 `maofan-data`
- 猫饭主题的 uci-defaults 只注册主题、不切换默认主题，首次启动仍选用 Vantage；需要时在 LuCI「系统 → 语言和界面」里切换到猫饭
- x86_64：`config/x86_64.config` 的 `CONFIG_TARGET_ROOTFS_PARTSIZE` 由 1024 调到 13000（MiB）。根文件系统分区 p2 从 1G 变成约 12.7G，overlay（`/overlay`）由 865.7M 扩到约 12.5G，13.4G 的 `nvme0n1` 基本用满
- 分区表随之变化，sysupgrade 会提示 `Partition layout has changed. Full image will be written.` 并改写整盘（配置备份放 p1，首次启动由 `79_move_config` 还原）；也可以直接 `gzip -dc ...-squashfs-combined-efi.img.gz | dd of=/dev/nvme0n1`
- 整盘镜像未压缩约 13.9G（`KERNEL_PARTSIZE 256 + ROOTFS_PARTSIZE 13000`），多出来的都是 0，gzip 后体积基本不变

### 20261228

- x86_64：内置 Vantage 主题（`luci-theme-vantage` v1.4.1）、Dashboard（`luci-app-vantage`）和简体中文翻译
- 新增 `anothaDev/luci-theme-vantage` feed 并固定到 `v1.4.1`，首次启动自动选用 Vantage

### 20261227

- x86_64：BIOS 的 DMI 是 `Default string` 占位符时，把 LuCI / Vantage 显示的型号改为 `Intel N100`（`files/etc/rc.local`，仅 x86_64 生效）
- x86_64：`/etc/rc.d/S95smartd` 启动时被清掉，改由 `/etc/rc.local` 兜底启动 smartd
- x86_64：安装 zsh 时默认使用 zsh 登录——`files/etc/uci-defaults/98-root-shell-zsh` 首次启动把 root 的登录 shell 从 `/bin/ash` 改为 `/usr/bin/zsh`，并新增 `files/etc/zsh/zshrc` 配置 zsh 原生彩色提示符（修复登录后提示符显示 `\[\e]0;\u@\h: \w\a\]...` 原始转义的问题）
- x86_64：内核开启 BTF（`CONFIG_KERNEL_DEBUG_INFO_BTF=y`，同时显式关闭 `CONFIG_KERNEL_DEBUG_INFO_REDUCED`），并加入 `kmod-sched-bpf`

### 20250205

确定树莓派4B的插件

### 20250114

初始版本。
