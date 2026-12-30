# 《原基》简体中文补丁

**[下载 v1.0.1 中文补丁 ZIP](https://github.com/zhangchuancheng/primordia-zh-cn/releases/download/v1.0.1/primordia-zh-cn-v1.0.1.zip)**　·　[版本记录](https://github.com/zhangchuancheng/primordia-zh-cn/releases)　·　[校验文件](https://github.com/zhangchuancheng/primordia-zh-cn/releases/download/v1.0.1/primordia-zh-cn-v1.0.1.zip.sha256)　·　[反馈问题](https://github.com/zhangchuancheng/primordia-zh-cn/issues/new?template=feedback.md)

[Primordia](https://store.steampowered.com/app/227000/)　·　Steam · Windows · Build 27697428　·　补丁所在盘至少留出 2 GB

中文对白、物品和谜题提示，包含问讯亭、数据袋与《人之福音》五组对页。保留原版英文配音，中文版独立保存进度。

![甲板上的开场对白](screenshots/opening.png)

## 安装与启动

补丁需要本机已安装的游戏。请下载上方 ZIP，完整解压后再操作。

1. 把补丁完整解压到独立、可写的文件夹。在 Steam 库中右击 Primordia，选择「管理 → 浏览本地文件」，复制地址栏里的路径。
2. 双击 **Start.cmd**，粘贴路径并按回车。也可以把游戏文件夹或 `Primordia.exe` 拖到脚本上。首次运行会复制游戏并生成中文书页。
3. 等校验完成。在标题画面保留 **ENGLISH**，直接点 **START GAME**，进入游戏后显示中文。以后仍用 `Start.cmd` 启动。

## 本版更新

**v1.0.1**　启动时会检查已有副本的程序、主资源、语音、书页、字库和译文。文件缺失或内容不符时会指出受影响的文件并说明如何重建。兼容 v1.0.0 的副本和存档。

## 游戏内实测截图

| 圣所外的恒信 | 大都会的对话选项 |
|:---:|:---:|
| ![圣所外的恒信](screenshots/faith.png) | ![大都会的对话选项](screenshots/choices.png) |

| 《人之福音》中文对页 | 问讯亭与英文查询词 |
|:---:|:---:|
| ![《人之福音》中文对页](screenshots/gospel.png) | ![问讯亭与英文查询词](screenshots/kiosk.png) |

## 汉化范围

汉化剧情对白、选项、物品、数据袋、问讯亭及《人之福音》。保留与谜题有关的大小写、错拼、藏头字母和部分英文排版。部分图片、标题按钮及片尾署名仍为英文。

## 存档、更新与卸载

- `Ctrl+S` 保存，`Ctrl+L` 读取，`Esc` 或 `O` 打开设置。请同时备份补丁目录中的 `saves` 和 `shared`。
- 中文版不自动导入原版进度，不接入 Steam 云存档和成就。更新时退出游戏，把新版解压到新目录，生成新副本后关闭游戏，把备份复制到对应位置，先保留目标目录已有进度。
- 从 Steam 可启动原版。卸载时先备份存档，再移除补丁目录。请勿分发生成的 `game` 目录。

## 常见问题

**问讯亭该输入什么？** 使用英文输入。`HELP` 查看帮助，`MORE` 和 `BACK` 翻页，`MENU` 返回首页，`EXIT` 退出。

**提示中文副本不完整？** 关闭游戏并备份 saves、shared。只把补丁目录下的 game 文件夹改成未用过的名字，如 game-old，再双击 Start.cmd，选择原版目录重建。留足新副本的空间，确认读档无误后再处理旧副本。

**首次校验失败？** 确认游戏版本匹配，在 Steam 验证游戏文件完整性，重新下载并解压补丁。

**如何校验下载包？** 同时下载 ZIP 和同名的 `.sha256` 文件。在下载目录打开 PowerShell，运行 `Get-FileHash -Algorithm SHA256 .\primordia-zh-cn-v1.0.1.zip`，核对输出与校验文件中的 64 位值。若不一致，请重新下载。

## 测试与反馈

译表共 6,921 条，字库检查覆盖 2,201 种字符。分段走到片尾，再读档完成另一条结局。测试覆盖法院、问讯亭、代码输入和车站机关，以及 12 项读档测试。部分对白和过场跳过，未穷举全部支线和结局。修订版另测了五类资源缺失时的拦截。

欢迎在 [Issues](https://github.com/zhangchuancheng/primordia-zh-cn/issues) 提交[问题反馈](https://github.com/zhangchuancheng/primordia-zh-cn/issues/new?template=feedback.md)。请附上补丁版本、游戏 Build、场景、物品、输入内容及操作步骤，有报错时请保留原文。截图请遮住个人信息，涉及剧情请在标题标记剧透。

## 制作与授权

Small Screen Han 使用[缝合像素字体](https://github.com/TakWolf/fusion-pixel-font)的简体中文字形，调整度量并改名。见 [字体许可与署名](fonts-licenses/)。`book.delta` 记录书页需要替换的像素位置与调色板索引。

本项目为非官方玩家汉化，需自行拥有游戏。补丁不含游戏本体。原作及相关素材归各自权利人所有。详见[使用与授权说明](LICENSE.md)。
