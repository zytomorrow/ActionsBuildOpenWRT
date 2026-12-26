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
