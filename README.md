# Brother MFC-J2340DW 长纸打印工具

**工具和长纸解锁本身免费。可以收费打印，也可以收取代装人工费，但须在客户决定付费前明确告知可免费自行解锁。**

本工具将 Windows 上指定版本的 J2340DW 打印驱动的自定义纸长上限从 431.8 mm 调整到 1200 mm。可随时恢复原值。项目由用户独立维护，与 Brother 无隶属关系。

[下载完整 ZIP](https://github.com/allen-zhe/brother-j2340dw-long-paper/archive/refs/heads/main.zip) · [中英文许可](LICENSE) · [反馈问题](https://github.com/allen-zhe/brother-j2340dw-long-paper/issues)

## 下载长纸测试页

点击尺寸下载单页 PDF。完整压缩包的 test-pages 文件夹也包含全部四张。

| PDF 下载 | 用途 |
| --- | --- |
| [210 × 500 mm](https://github.com/allen-zhe/brother-j2340dw-long-paper/releases/download/v1.0.2/210x500mm.pdf) | 首次试打，检查能否越过 431.8 mm |
| [297 × 800 mm](https://github.com/allen-zhe/brother-j2340dw-long-paper/releases/download/v1.0.2/297x800mm.pdf) | 检查宽幅走纸 |
| [210 × 1200 mm](https://github.com/allen-zhe/brother-j2340dw-long-paper/releases/download/v1.0.2/210x1200mm.pdf) | 测试 210 mm 宽的长纸 |
| [297 × 1200 mm](https://github.com/allen-zhe/brother-j2340dw-long-paper/releases/download/v1.0.2/297x1200mm.pdf) | 测试驱动允许的最大尺寸 |

建议先用 210 × 500 mm 的整张纸试打。设置与 PDF 一致的纸张尺寸，选择纵向、单面、实际大小 100%，关闭适合页面。检查横线是否为 100 mm、纸尾两个十字是否完整。297 × 800 mm 页中段留白是原测试设计，请用整张纸，勿拼接。

## 使用前请确认

- 已在 Windows x64 安装 Brother 原厂驱动。测试环境为 Windows 11 x64、Brother MFC-J2340DW Printer 2.11.0.0。仅支持下方校验值匹配的配置文件。同名的其他版本也可能不兼容。
- 本工具只改驱动的纸长设置。Windows 接口已验证 A4、A3、500、900、1200 mm 页面尺寸，尚未验证设备能否完整打印 1.2 米。固件和进纸机构仍可能拒绝长纸。
- [原厂手动进纸说明](https://support.brother.com/g/s/id/htmldoc/mfc/mfc2340dw/chne/html/GUID-22CCC0F2-E0DB-496E-BAF0-A491E9FF715F_27.html)要求一次一张。长纸超出本机官方规格，存在卡纸或设备损坏风险。请使用平整的单张纸，勿叠放或用胶带拼接。

## 操作

1. 下载 ZIP 并完整解压到自己控制的目录。保留所有文件在一起，先检查脚本内容。无需下载其他人提供的驱动文件。
2. 等打印队列清空，关闭打印软件。备份原配置文件。双击 **Enable.cmd**，确认 Windows 管理员提示。设置影响这台电脑上共用该驱动的所有队列。
3. 双击 **Check.cmd** 做只读检测。它选择首个匹配队列，不会实际打印。最大尺寸应为 297 × 1200 mm，检查结果应显示 OK。MISMATCH 表示请求尺寸与驱动返回值不符。
4. 重新打开打印软件，在打印首选项中选择用户自定义纸张。建议先试 210 × 500 mm 单张普通纸，纵向、单面、实际大小 100%。出现走纸异常请取消任务。
5. 需要还原时双击 **Restore.cmd** 并确认管理员提示。重新打开打印软件。还原后长纸检测出现 MISMATCH 属正常现象。

## 原理与排错

脚本在本机读取 C:\Windows\System32\spool\drivers\x64\3\BRSMJ2340DW20A.DSI，仅替换 MaxPaperHeight=431800 与 MaxPaperHeight=1200000。写入前后校验 SHA-256，不修改固件、DLL、驱动仓库或系统签名设置。脚本不联网，不包含 Brother 驱动。CMD 仅对启动的 PowerShell 进程指定执行策略。脚本未签名，请遵守所在环境的安全策略。

| 状态 | SHA-256 |
| --- | --- |
| 原厂 | 74E0DA33448CE8A9D105203D26C4AAD3BEF5DD0FF8A08B1F505B2F60643FF023 |
| 已调整 | C6654E8C1D6220EC8A1B20343E2EF6454EE20155D3FCAEB575B250CA720368BC |

错误码 10 或 11 表示路径或配置不匹配，12 表示有打印作业，13 或 14 表示校验失败，15 表示系统操作失败。请勿跳过校验。驱动更新可能覆盖调整。若还原失败，可重新安装对应的官方驱动。反馈时提供系统、驱动版本、错误码和配置哈希即可，请勿上传原厂文件或个人信息。

## 哪些费用可以收？

- **打印费**　打印店可以接单、按米计价、出售成品。普通打印订单无需向顾客说明解锁方式。
- **代装人工费**　远程或上门安装均可收费。客户决定是否付费前，必须明确告知可免费自行解锁，客户知情并选择代装后才能收费。
- **工具费、解锁授权费**　禁止收取。不得隐瞒免费途径、出售工具或把解锁费改名为人工费。

代装时可直接这样告知客户

> 这款工具和解锁长纸功能都是免费的，您可以从[项目主页](https://github.com/allen-zhe/brother-j2340dw-long-paper)下载，自己操作不花钱。如果您希望我帮忙安装和设置，我收取 ___ 元人工费，您可以自由选择。

v1.0.0 和 v1.0.1 原版用户也可选择按新版许可使用，无需重装。免费转发须保留署名、原项目链接和完整许可。分享修改版须注明修改内容、日期，并免费提供同许可的对应源码。详见 [LICENSE](LICENSE)。

## English

This independent Windows utility changes the custom paper length limit from 431.8 to 1200 mm for an exact match of the Brother MFC-J2340DW driver configuration. Tested via Windows APIs on Windows 11 x64 with driver 2.11.0.0. Physical 1.2 m printing remains unverified. Long paper exceeds official specifications and may cause jams or damage. Never feed overlapping or taped sheets.

Extract the complete ZIP, inspect the scripts, back up the configuration and clear pending jobs. Run Enable.cmd as administrator, then Check.cmd for a read-only test. Reopen your application and select a custom size, portrait, single-sided, 100% scale. Restore.cmd reverses the setting. No firmware or vendor drivers are included.

**Commercial printing is permitted.** You may charge for optional setup labor if, before customers decide whether to pay, you clearly explain that the Tool and activation are free and that they may download and run it themselves at no cost. Never sell the Tool or charge an activation fee. See the [bilingual license](LICENSE). Four single-page test PDFs are included in test-pages. Print at actual size.
