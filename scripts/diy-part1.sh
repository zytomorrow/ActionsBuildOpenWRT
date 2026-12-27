#!/bin/bash

# 使用 op-packages（原 kwrt-packages 已被 GitHub DMCA 下架）
echo "src-git openwrt_kiddin9 https://github.com/kiddin9/op-packages.git;main" >> feeds.conf.default

# Vantage 主题、Dashboard 及其翻译；固定在最新 release tag，避免跟随 main 漂移
echo "src-git vantage https://github.com/anothaDev/luci-theme-vantage.git;v1.4.1" >> feeds.conf.default

# luci-app-mihomo
# echo "src-git mihomo https://github.com/morytyann/OpenWrt-mihomo.git;main" >> "feeds.conf.default"
