@echo off
title 重置演示数据
cd /d "%~dp0"

echo 即将删除本地数据并恢复初始演示数据。
echo 请确认系统已停止（先运行「停止系统.bat」）。
echo.
set /p ok=确定继续吗？输入 y 回车：
if /i not "%ok%"=="y" exit /b

if exist "data" rd /s /q "data"
echo 已清理。下次启动会自动重建演示数据。
timeout /t 3 >nul
