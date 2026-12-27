@echo off
chcp 936 >nul
setlocal EnableExtensions DisableDelayedExpansion
title CodeBuddy 一键恢复
cd /d "%~dp0"

set "PY="
if exist "%~dp0python_embed\python.exe" set "PY=%~dp0python_embed\python.exe"
if not defined PY (
    for /f "delims=" %%P in ('where python 2^>nul') do if not defined PY set "PY=%%P"
)
if not defined PY (
    where py >nul 2>nul && set "PY=py -3"
)
if not defined PY (
    echo [ERR] 未找到 Python 环境，请先安装 Python 3 或放置 python_embed 目录。
    pause
    exit /b 1
)

echo ================================================================
echo   CodeBuddy Prompt Patcher v1.4 - 一键无损还原官方原版
echo ================================================================
echo.
"%PY%" "%~dp0codebuddy_patcher.py" --restore
set "RC=%ERRORLEVEL%"
echo.
if "%RC%"=="0" (
    echo [OK] 执行成功。请完全退出并重开 CodeBuddy，新建会话生效。
) else (
    echo [!] 退出码: %RC%
)
pause
exit /b %RC%
