@echo off
chcp 65001 >nul
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0SetLength.ps1" -Action Restore
set "rc=%errorlevel%"
if "%rc%"=="0" echo 纸长上限已设为 431.8 毫米。请重新打开打印软件。
if "%rc%"=="10" echo 驱动路径不符，已停止。
if "%rc%"=="11" echo 驱动版本或配置已变化，已停止。
if "%rc%"=="12" echo 请等待现有打印任务完成，再运行本工具。
if not "%rc%"=="0" echo 操作未确认成功，请检查管理员授权和配置文件。错误码 %rc%
pause
exit /b %rc%