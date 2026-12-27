# Brother MFC-J2340DW 长纸打印工具

**商家可以用本工具接单、收费打印。工具和长纸功能开通必须免费，禁止售卖、收费代装或变相收取解锁费。** 如果你付费购买了本工具，请向卖家申请退款。请从[原项目](https://github.com/allen-zhe/brother-j2340dw-long-paper)下载。

本工具将 Windows 上指定版本的 J2340DW 打印驱动的自定义纸长上限从 431.8 mm 调整到 1200 mm。可随时恢复原值。项目由用户独立维护，与 Brother 无隶属关系。

[下载完整 ZIP](https://github.com/allen-zhe/brother-j2340dw-long-paper/archive/refs/heads/main.zip) · [中英文许可](LICENSE) · [反馈问题](https://github.com/allen-zhe/brother-j2340dw-long-paper/issues)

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

## 许可

打印店可以按米收取长纸打印费，也可以出售成品。不得向客户收取获取本工具或用它开通长纸功能的费用，包括以远程服务费、付费教程等名义收费。v1.0.0 原版用户也可选用本许可。免费转发须保留署名、原项目链接和完整许可。分享修改版须注明修改内容、日期，并免费提供同许可的对应源码。详见 [LICENSE](LICENSE)。

## English

This independent Windows utility changes the custom paper length limit from 431.8 to 1200 mm for an exact match of the Brother MFC-J2340DW driver configuration. Tested via Windows APIs on Windows 11 x64 with driver 2.11.0.0. Physical 1.2 m printing remains unverified. Long paper exceeds official specifications and may cause jams or damage. Never feed overlapping or taped sheets.

Extract the complete ZIP, inspect the scripts, back up the configuration and clear pending jobs. Run Enable.cmd as administrator, then Check.cmd for a read-only test. Reopen your application and select a custom size, portrait, single-sided, 100% scale. Restore.cmd reverses the setting. No firmware or vendor drivers are included.

**Commercial printing is welcome.** You may charge for prints. Do not charge for the Tool or for enabling long-paper printing with it. This license is also available for the original v1.0.0 release. See the [bilingual license](LICENSE) for redistribution and source requirements.
