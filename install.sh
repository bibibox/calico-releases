#!/bin/sh
# Calico 已迁移到 https://github.com/bibibox/calico
# 这个地址只为旧命令保留：下载并运行新的安装脚本，参数和环境变量原样传过去。
set -eu

url=https://bibibox.github.io/calico/install.sh
if command -v curl >/dev/null 2>&1; then
  script=$(curl -fsSL --retry 2 "$url")
else
  script=$(wget -qO- "$url")
fi || { echo "calico: 下载安装脚本失败：$url" >&2; exit 1; }
printf '%s\n' "$script" | sh -s -- "$@"
