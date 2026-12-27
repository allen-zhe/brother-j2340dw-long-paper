# Brother MFC-J2340DW 长纸打印工具

我这台 J2340DW 一填超过 431.8 毫米的纸长，驱动就给改回去了。后来发现，改配置里的一行就能把上限调到 1200 毫米。这个小工具把修改和还原都做成了双击就能用的脚本。

**[免费下载工具和测试页](https://github.com/allen-zhe/brother-j2340dw-long-paper/releases/download/v1.0.3/J2340DW-LongPaper.zip)**

自己装、自己解锁都免费。找人代装可以付人工费，对方得先告诉你自己装不花钱。打印店照常接单收费。

## 怎么用

我用的是 Windows 11 64 位，兄弟原厂驱动 2.11.0.0。配置文件对不上的话，工具会停下来。

1. 完整解压 ZIP，等打印任务结束，关掉打印软件。建议先备份下方列出的配置文件。
2. 双击 **Enable.cmd**，看完提示按 Y 继续，按 N 退出。继续后会申请管理员权限，同一台电脑上用这个驱动的打印队列都会生效。
3. 双击 **Check.cmd**。看到 297 × 1200 mm 和各项 OK，说明驱动接受了新尺寸。检测不会出纸。
4. 重新打开打印软件，进打印首选项，选自定义纸张。想改回去就双击 **Restore.cmd**。

我验证了 Windows 能接受 1.2 米的页面，还没用整张 1.2 米的纸跑完实机测试。长纸超出这款机器的官方规格，可能卡纸。请按[兄弟的进纸说明](https://support.brother.com/g/s/id/htmldoc/mfc/mfc2340dw/chne/html/GUID-22CCC0F2-E0DB-496E-BAF0-A491E9FF715F_27.html)一次只放一张平整的纸，别用胶带拼接。

## 下载长纸测试页

点击尺寸下载单页 PDF。完整压缩包的 test-pages 文件夹也包含全部四张。

| PDF 下载 | 用途 |
| --- | --- |
| [210 × 500 mm](https://github.com/allen-zhe/brother-j2340dw-long-paper/releases/download/v1.0.3/210x500mm.pdf) | 首次试打，检查能否越过 431.8 mm |
| [297 × 800 mm](https://github.com/allen-zhe/brother-j2340dw-long-paper/releases/download/v1.0.3/297x800mm.pdf) | 检查宽幅走纸 |
| [210 × 1200 mm](https://github.com/allen-zhe/brother-j2340dw-long-paper/releases/download/v1.0.3/210x1200mm.pdf) | 测试 210 mm 宽的长纸 |
| [297 × 1200 mm](https://github.com/allen-zhe/brother-j2340dw-long-paper/releases/download/v1.0.3/297x1200mm.pdf) | 测试驱动允许的最大尺寸 |

建议先用 210 × 500 mm 的整张纸试打。设置与 PDF 一致的纸张尺寸，选择纵向、单面、实际大小 100%，关闭适合页面。检查横线是否为 100 mm、纸尾两个十字是否完整。297 × 800 mm 页中段留白是原测试设计，请用整张纸，勿拼接。

## 原理与排错

这是个人项目，与 Brother 无隶属关系。

脚本在本机读取 C:\Windows\System32\spool\drivers\x64\3\BRSMJ2340DW20A.DSI，仅替换 MaxPaperHeight=431800 与 MaxPaperHeight=1200000。写入前后校验 SHA-256，不修改固件、DLL、驱动仓库或系统签名设置。脚本不联网，不包含 Brother 驱动。CMD 仅对启动的 PowerShell 进程指定执行策略。脚本未签名，请遵守所在环境的安全策略。

| 状态 | SHA-256 |
| --- | --- |
| 原厂 | 74E0DA33448CE8A9D105203D26C4AAD3BEF5DD0FF8A08B1F505B2F60643FF023 |
| 已调整 | C6654E8C1D6220EC8A1B20343E2EF6454EE20155D3FCAEB575B250CA720368BC |

错误码 10 或 11 表示路径或配置不匹配，12 表示有打印作业，13 或 14 表示校验失败，15 表示系统操作失败。请勿跳过校验。驱动更新可能覆盖调整。若还原失败，可重新安装对应的官方驱动。反馈时提供系统、驱动版本、错误码和配置哈希即可，请勿上传原厂文件或个人信息。

## 转发和代装

欢迎免费转发，请保留署名、项目地址和[完整许可](LICENSE)。别卖工具，也别收解锁费。代装前可以直接跟对方这么说

> 这个工具在 GitHub 上就能免费下载，自己装不用钱。你要是想让我帮你装，我收 ___ 元人工费。

## English

This independent Windows utility changes the custom paper length limit from 431.8 to 1200 mm for an exact match of the Brother MFC-J2340DW driver configuration. Tested via Windows APIs on Windows 11 x64 with driver 2.11.0.0. Physical 1.2 m printing remains unverified. Long paper exceeds official specifications and may cause jams or damage. Never feed overlapping or taped sheets.

Extract the complete ZIP, inspect the scripts, back up the configuration and clear pending jobs. Run Enable.cmd as administrator, then Check.cmd for a read-only test. Reopen your application and select a custom size, portrait, single-sided, 100% scale. Restore.cmd reverses the setting. No firmware or vendor drivers are included.

**Commercial printing is permitted.** You may charge for optional setup labor if, before customers decide whether to pay, you clearly explain that the Tool and activation are free and that they may download and run it themselves at no cost. Never sell the Tool or charge an activation fee. See the [bilingual license](LICENSE). Four single-page test PDFs are included in test-pages. Print at actual size.
