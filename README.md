# 《原基》Primordia 简体中文补丁

[下载 v1.0.0 补丁（约 4 MB）](https://github.com/zhangchuancheng/primordia-zh-cn/releases/download/v1.0.0/Primordia-zh-CN-v1.0.0.zip)　·　[所有版本](https://github.com/zhangchuancheng/primordia-zh-cn/releases)　·　[反馈问题](https://github.com/zhangchuancheng/primordia-zh-cn/issues)

适用于 [Steam 版 Primordia](https://store.steampowered.com/app/227000/Primordia/) 的 Windows 正式版 **Build 27697428**。保留英文配音，提供简体中文对白、选项、物品、数据袋、问讯亭和《人之福音》五组对页。需要自行安装正版游戏。

![克里斯平在甲板上向霍雷肖汇报寻找零件的结果](screenshots/opening.png)

## 安装与启动

1. 把下载的 ZIP 完整解压到一个单独、可写的文件夹，预留至少 2 GB 空间。无需覆盖 Steam 原目录。
2. 在 Steam 库中右击 **Primordia**，选择 **管理 → 浏览本地文件**，复制地址栏中的文件夹路径。
3. 双击补丁里的 **Start.cmd**，粘贴游戏路径，按回车。也可把游戏文件夹或 `Primordia.exe` 拖到 `Start.cmd` 上。
4. 首次启动会校验文件，创建独立副本，并用本机资源生成中文书页。**标题画面保留 ENGLISH，点击 START GAME**。进入游戏后就会显示中文。

以后双击 `Start.cmd` 进入中文版。通过 Steam 启动仍是原版。若校验失败，请核对游戏版本并在 Steam 中验证文件完整性。

## 游戏内实测截图

| 圣所外的恒信 | 大都会的对话选项 |
| :---: | :---: |
| ![恒信谈记忆和信仰](screenshots/faith.png) | ![向排队的机器人打听消息](screenshots/choices.png) |
| **《人之福音》中文对页** | **问讯亭首页** |
| ![带插图的中文书页](screenshots/gospel.png) | ![问讯亭显示中文说明与英文查询词](screenshots/kiosk.png) |

问讯亭用英文输入。与解谜有关的大小写、错拼、藏头字母和部分英文排版都保留在原位置。可输入 `HELP` 查看帮助，`MORE` 和 `BACK` 翻页，`MENU` 返回首页，`EXIT` 退出。部分图片、标题按钮和片尾署名仍为英文。

## 存档与卸载

- `Ctrl+S` 保存，`Ctrl+L` 读取，`Esc` 或 `O` 打开设置。
- 中文版使用补丁目录中的 `saves` 和 `shared`。不自动导入原版进度，不接入 Steam 云存档和成就。
- 重装或卸载前先备份这两个文件夹。删除补丁目录即可移除中文版。

## 测试范围

译表共 6,921 条，字库检查覆盖 2,201 种字符。走查时从新游戏分段玩到片尾，读档后走通了另一条结局。主线实测包括法院逻辑题、问讯亭隐藏线索、代码输入和车站机关。校订期间跳过了部分对白和过场，未穷举全部支线和结局。

最终译包在原版引擎和 SDL 上通过 12 项读档测试，覆盖早期和大都会的手动档、自动档及中英文互读。实测截图取自汉化走查，未展示谜底和结局。

## 补丁内容与署名

本项目为非官方中文补丁。游戏、角色和截图的相关权利归原权利人所有。发布包不含游戏程序、原版资源包、配音或玩家存档。书页文件 `book.delta` 只记录需要替换的像素位置与调色板索引。安装时生成的 `game` 目录含本机的正版数据，请勿分发。

Small Screen Han 字库基于 [缝合像素字体](https://github.com/TakWolf/fusion-pixel-font) 简体中文字形调整度量并改名。字体的许可与署名见 [fonts-licenses](fonts-licenses)。

如遇错字、截断或谜题异常，请在 [Issues](https://github.com/zhangchuancheng/primordia-zh-cn/issues) 附上补丁版本、场景、操作步骤和截图。涉及剧情时请标明剧透。
