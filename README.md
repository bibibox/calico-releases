# Calico

Calico 把你电脑上的编程助手和工作会话放在一个网页里管理。只用一台电脑时，装一个 Hub 就能开始。要接入其他电脑，再把它们作为 Node 加入。

支持 macOS 和 Linux，提供 arm64 与 amd64 的预编译程序。安装 Calico 无需 GitHub 账号或 Go。要使用具体的编程助手，请先在终端安装并登录对应的 CLI。

## 在本机安装

```sh
curl -fsSL https://bibibox.github.io/calico-releases/install.sh | sh -s -- hub
```

默认只监听本机。用浏览器打开 [本机 Hub](http://127.0.0.1:7789/)，首次登录令牌在 `~/.calico/token`。不要把令牌或带令牌的链接发给别人。

安装程序会将 Calico 放到 `~/.local/bin`，并为当前用户启动后台服务。macOS 使用 launchd，Linux 优先使用 systemd 用户服务。请确保 `~/.local/bin` 在 PATH 中。

[查看安装脚本](install.sh) · [下载发行包和 SHA-256 校验值](https://github.com/bibibox/calico-releases/releases/latest)

### 安装会改动什么

- 数据和本机凭据位于 `~/.calico`。更新前请备份重要数据。
- 安装程序会检查 [herdr](https://herdr.dev/)，缺失或版本过旧时会尝试安装或升级。默认会为检测到的 Claude Code 和 Antigravity CLI 补装缺失的 herdr 集成，默认不安装 Codex hook。要跳过自动安装集成，将上面命令中管道右侧改为 `CALICO_NO_INTEGRATION=1 sh -s -- hub`。
- macOS 可能在程序首次访问受保护目录或更换版本后询问权限，请按实际需要决定。

## 连接其他电脑

只在可信网络中开放 Hub，默认 HTTP 连接没有加密。跨网络使用时请通过 VPN 或配置 HTTPS 反向代理。首次安装时可用下列命令绑定指定的网卡地址，请将示例 IP 替换为 Hub 实际地址。

```sh
curl -fsSL https://bibibox.github.io/calico-releases/install.sh | sh -s -- hub --addr 192.168.1.10:7789
```

在 Hub 网页的「设备」页选择「连接一台电脑」，复制含配对码的命令，在另一台电脑执行。不要公开配对码。

## 更新

自动更新默认关闭。在「设备」页打开后，Hub 会在空闲时更新到同一大版本内的新正式版。跨大版本需要手动更新。也可以在终端运行以下命令。

```sh
calico update --check   # 只检查新版本
calico update           # 更新本机
calico update --all     # 更新已连接的在线设备和 Hub
```

下载或校验失败时，原程序会保留。若新版本无法启动，请保留数据目录和日志，从 [Releases](https://github.com/bibibox/calico-releases/releases) 找到原版本。确认数据格式兼容后，可把安装命令中管道右侧改为 `CALICO_VERSION=v0.1.0 sh -s -- hub`，将示例版本号换成原版本。不要用旧数据库直接覆盖新增的会话。

源码开发版和正式版不会自动互相覆盖。要在一台电脑上分别体验两者，请使用不同的系统用户，避免共用后台服务和数据目录。

## 来源

Calico 基于 [Collie](https://github.com/lihuanyu0w0/collie) 独立演进。原作者 lihuanyu0w0 的署名及许可见 [LICENSE](LICENSE)。
