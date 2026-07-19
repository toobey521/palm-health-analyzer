@echo off
chcp 65001 >nul
title 掌上医观-Toobey

:: 清理旧进程
for /f "tokens=5" %%a in ('netstat -ano ^| find ":5601 " ^| find "LISTENING"') do (
    taskkill /F /PID %%a 2>nul
)

:: 启动 exe（/WAIT = 窗口关掉才继续执行）
start "" /WAIT "%~dp0dist\掌上医观-Toobey.exe"

:: 进程结束后自动关闭本窗口
exit
