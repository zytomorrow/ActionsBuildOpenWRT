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
- luci-app-tailscale-community 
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

- x86_64：Tailscale 改用 packages feed 的 `tailscale`（1.106.4-r2）加 luci feed 的 `luci-app-tailscale-community` 及简体中文翻译 `luci-i18n-tailscale-community-zh-cn`
- 放弃 `openwrt_kiddin9` 的 `luci-app-tailscale`（2.0.5-r10）：它的 init 不设置 `TS_DEBUG_FIREWALL_MODE`，`tailscaled` 默认按 iptables 模式写规则，而本固件只有 `iptables-zz-legacy`、没有 `ip6tables`，因此启动后不可用；`tailscale` 包的 init 默认 `fw_mode=nftables`，与 fw4 一致。两者都提供 `/etc/init.d/tailscale`，不能同时选择
- x86_64：关闭 `openwrt_kiddin9`、`vantage`、`video` 三个 feed 的 apk 仓库条目（`CONFIG_FEED_*=n`）——它们的 `packages.adb` 没有发布在 downloads.immortalwrt.org，`apk update` 会报 404 / unexpected end of file；这些 feed 的包仍从源码编进固件
- x86_64：内置 Vantage 仓库签名公钥 `/etc/apk/keys/vantage-signing.pem`，修复路由器 `customfeeds.list` 里的 anothadev 仓库在刷机丢 key 后报 UNTRUSTED signature
- x86_64：修复 `homebox` 无法启动——`homebox` 包只装了 `/usr/bin/homebox`，没有 init 脚本和配置；新增 `/etc/init.d/homebox`（procd 启动 `homebox serve --host 0.0.0.0 --port 3300`）和 `/etc/config/homebox`（`enabled` 开关），LuCI「服务 → Homebox」页面随之可用
- x86_64：新增猫饭主题 `luci-theme-maofan`（来自已有的 `openwrt_kiddin9` feed，v1.3.6-r8），随包带入它依赖的 `luci-app-maofan` 和 `maofan-data`
- 猫饭主题的 uci-defaults 只注册主题、不切换默认主题，首次启动仍选用 Vantage；需要时在 LuCI「系统 → 语言和界面」里切换到猫饭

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
