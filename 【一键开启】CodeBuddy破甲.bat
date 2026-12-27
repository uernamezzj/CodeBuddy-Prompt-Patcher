@echo off
chcp 936 >nul
setlocal EnableExtensions DisableDelayedExpansion
title CodeBuddy 一键开启
cd /d "%~dp0"

set "PY_CMD="
set "PY_ARGS="
call :find_py
if not defined PY_CMD (
    echo [ERR] 未找到可用的 Python 3.8+ 环境。
    echo       请安装 Python 3（勾选 Add Python to PATH），或将免安装版放入 python_embed 目录。
    pause
    exit /b 1
)
goto start_run

:find_py
if defined PY_CMD goto :eof
if exist "%~dp0python_embed\python.exe" call :try_py "%~dp0python_embed\python.exe" ""
if defined PY_CMD goto :eof
if exist "%~dp0.venv\Scripts\python.exe" call :try_py "%~dp0.venv\Scripts\python.exe" ""
if defined PY_CMD goto :eof
if exist "%~dp0venv\Scripts\python.exe" call :try_py "%~dp0venv\Scripts\python.exe" ""
if defined PY_CMD goto :eof
for /f "delims=" %%P in ('where python.exe 2^>nul') do call :try_py "%%P" ""
if defined PY_CMD goto :eof
for /f "delims=" %%P in ('where python3.exe 2^>nul') do call :try_py "%%P" ""
if defined PY_CMD goto :eof
for /f "delims=" %%P in ('where py.exe 2^>nul') do call :try_py "%%P" "-3"
if defined PY_CMD goto :eof
for %%V in (314 313 312 311 310 39 38) do call :find_py_ver %%V
if defined PY_CMD goto :eof
call :find_py_reg
goto :eof

:find_py_ver
if defined PY_CMD goto :eof
call :try_py "%LOCALAPPDATA%\Programs\Python\Python%~1\python.exe" ""
call :try_py "%LOCALAPPDATA%\Programs\Python\Python%~1-32\python.exe" ""
call :try_py "%ProgramFiles%\Python%~1\python.exe" ""
call :try_py "%SystemDrive%\Python%~1\python.exe" ""
goto :eof

:find_py_reg
if defined PY_CMD goto :eof
call :find_py_reg_hive "HKCU\Software\Python\PythonCore"
call :find_py_reg_hive "HKLM\Software\Python\PythonCore"
call :find_py_reg_hive "HKLM\Software\WOW6432Node\Python\PythonCore"
goto :eof

:find_py_reg_hive
if defined PY_CMD goto :eof
for /f "tokens=1,2*" %%A in ('reg query "%~1" /s /v ExecutablePath 2^>nul ^| findstr /I "REG_SZ"') do call :try_py "%%C" ""
if defined PY_CMD goto :eof
for /f "delims=" %%K in ('reg query "%~1" /s /k /f InstallPath 2^>nul ^| findstr /I /E "\\InstallPath"') do call :find_py_reg_dir "%%K"
goto :eof

:find_py_reg_dir
if defined PY_CMD goto :eof
for /f "tokens=1,2*" %%A in ('reg query "%~1" /ve 2^>nul ^| findstr /I "REG_SZ"') do call :try_py "%%C\python.exe" ""
goto :eof

:try_py
if "%~1"=="" goto :eof
if defined PY_CMD goto :eof
if not exist "%~1" goto :eof
"%~f1" %~2 -c "import sys; raise SystemExit(0 if sys.version_info >= (3, 8) else 1)" >nul 2>&1
if errorlevel 1 goto :eof
set "PY_CMD=%~f1"
set "PY_ARGS=%~2"
goto :eof

:kill_cb_procs
set "CB_RUNNING="
tasklist /FO CSV /NH /FI "IMAGENAME eq CodeBuddy.exe" 2>nul | findstr /I "CodeBuddy.exe" >nul && set "CB_RUNNING=1"
tasklist /FO CSV /NH /FI "IMAGENAME eq WorkBuddy Code CN.exe" 2>nul | findstr /I "WorkBuddy Code CN.exe" >nul && set "CB_RUNNING=1"
if not defined CB_RUNNING goto :eof
echo [INFO] 检测到 CodeBuddy / WorkBuddy Code CN 正在运行，正在关闭进程树以释放文件锁...
taskkill /F /IM "CodeBuddy.exe" /T >nul 2>&1
taskkill /F /IM "WorkBuddy Code CN.exe" /T >nul 2>&1
for /L %%I in (1,1,5) do (
    set "STILL_UP="
    tasklist /FO CSV /NH /FI "IMAGENAME eq CodeBuddy.exe" 2>nul | findstr /I "CodeBuddy.exe" >nul && set "STILL_UP=1"
    tasklist /FO CSV /NH /FI "IMAGENAME eq WorkBuddy Code CN.exe" 2>nul | findstr /I "WorkBuddy Code CN.exe" >nul && set "STILL_UP=1"
    if not defined STILL_UP goto :eof
    ping 127.0.0.1 -n 2 >nul 2>&1
)
goto :eof

:start_run
echo ================================================================
echo   CodeBuddy Prompt Patcher v1.4 - 一键部署三层补丁
echo ================================================================
echo [INFO] 使用 Python: "%PY_CMD%" %PY_ARGS%
echo.
call :kill_cb_procs
"%PY_CMD%" %PY_ARGS% "%~dp0codebuddy_patcher.py" --auto
set "RC=%ERRORLEVEL%"
echo.
if "%RC%"=="0" (
    echo [OK] 执行成功。请重新打开 CodeBuddy / WorkBuddy Code CN 并新建会话，发送「自检」验证。
) else (
    echo [!] 退出码: %RC%
)
pause
exit /b %RC%
