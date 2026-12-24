# Calico 已迁移

Calico 已经开源，代码、安装包和文档都在 [bibibox/calico](https://github.com/bibibox/calico)。这个仓库不再发布新版本，只保留旧安装包，供旧版本完成升级。

## 更新已安装的 Calico

在 Hub 所在的电脑上运行 `calico version` 查看当前版本，再按版本更新：

- **v0.2.2 及以后**：更新一次。
- **v0.1.0 至 v0.2.1**：更新两次。第一次到 v0.2.2，确认版本变成 v0.2.2 后，再更新一次到最新版。

```sh
calico update         # 只有一台电脑
calico update --all   # 有多台电脑，或 Linux 没有 systemd 用户服务
```

也可以在「设备」页更新。已打开自动更新的 Hub 会自己走完这两步，其他电脑仍需在「设备」页更新，或用 `--all`。数据和设置会保留。

## 安装

```sh
curl -fsSL https://bibibox.github.io/calico/install.sh | sh -s -- hub
```

本仓库的旧安装地址仍然可用，会转到上面的新脚本。重新运行安装命令时，请带上原来的 `--addr` 和 `--url`，否则 Hub 会恢复为只监听本机。

v0.2.1 及更早的安装包只能从[本仓库的 Releases](https://github.com/bibibox/calico-releases/releases) 手动下载，`CALICO_VERSION` 不能再指定这些版本。

## 来源

Calico 基于 [Collie](https://github.com/lihuanyu0w0/collie) 独立演进。原作者 lihuanyu0w0 的署名及许可见 [LICENSE](LICENSE)。
