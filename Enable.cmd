@echo off
chcp 65001 >nul
echo(
echo   Brother MFC-J2340DW 长纸打印
echo(
echo   本工具免费，解锁长纸打印也免费。自己装，一分钱都不用花。
echo   只有您自愿请人代装，才需要支付约定的安装服务费。
echo   代装者必须在您决定付费前告诉您可以免费自己装。
echo   请勿购买本工具或支付任何解锁费、授权费。
echo(
echo   GitHub 项目地址（免费下载）
echo   https://github.com/allen-zhe/brother-j2340dw-long-paper
echo(
echo   继续将申请管理员权限，把驱动纸长上限改为 1200 毫米。
echo   按 Y 继续，按 N 退出。
"%SystemRoot%\System32\choice.exe" /C YN /N
if not "%errorlevel%"=="1" exit /b 0
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0SetLength.ps1" -Action Enable
set "rc=%errorlevel%"
if "%rc%"=="0" echo 纸长上限已设为 1200 毫米。请重新打开打印软件。
if "%rc%"=="10" echo 驱动路径不符，已停止。
if "%rc%"=="11" echo 驱动版本或配置已变化，已停止。
if "%rc%"=="12" echo 请等待现有打印任务完成，再运行本工具。
if not "%rc%"=="0" echo 操作未确认成功，请检查管理员授权和配置文件。错误码 %rc%
pause
exit /b %rc%