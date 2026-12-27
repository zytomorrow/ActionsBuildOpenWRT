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

- luci-theme-argon 

## 更新日志

### 20261227

- x86_64：BIOS 的 DMI 是 `Default string` 占位符时，把 LuCI / Vantage 显示的型号改为 `Intel N100`（`files/etc/rc.local`，仅 x86_64 生效）
- x86_64：`/etc/rc.d/S95smartd` 启动时被清掉，改由 `/etc/rc.local` 兜底启动 smartd

### 20250205

确定树莓派4B的插件

### 20250114

初始版本。
