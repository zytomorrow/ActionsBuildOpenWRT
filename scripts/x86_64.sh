#!/bin/bash
set -e

# Modify default IP
#sed -i 's/192.168.1.1/192.168.50.5/g' package/base-files/files/bin/config_generate
sed -i 's/192.168.1.1/10.0.10.1/g' package/base-files/files/bin/config_generate

# These three LuCI apps are not available from the ImmortalWrt feeds or
# kiddin9/op-packages for 25.12.2, so pull their maintained source directly.
clone_package() {
	local name="$1"
	local repo="$2"
	local ref="${3:-}"

	[ -d "package/$name" ] && return 0
	if [ -n "$ref" ]; then
		git clone --depth 1 --branch "$ref" "$repo" "package/$name"
	else
		git clone --depth 1 "$repo" "package/$name"
	fi
	rm -rf "package/$name/.git"
}

clone_package luci-app-advancedplus https://github.com/sirpdboy/luci-app-advancedplus.git
clone_package luci-app-log-viewer https://github.com/OneNAS-space/luci-app-log-viewer.git v1.5.0-r5
clone_package luci-app-turboacc https://github.com/Arthur97172/luci-app-turboacc.git 1.3.5-r1

# op-packages 的 luci-app-homebox 把发行号写进了 PKG_VERSION（1.0.1-r4），
# 25.12 的 apk 打包会再拼一次 PKG_RELEASE，得到非法版本 1.0.1-r4-r1。
# 拆成正常的 PKG_VERSION=1.0.1 + PKG_RELEASE=4。
homebox_makefile="feeds/openwrt_kiddin9/luci-app-homebox/Makefile"
if [ -f "$homebox_makefile" ]; then
	sed -i -e 's/^PKG_VERSION:=1\.0\.1-r4$/PKG_VERSION:=1.0.1/' \
	       -e 's/^PKG_RELEASE:=1$/PKG_RELEASE:=4/' "$homebox_makefile"
fi
