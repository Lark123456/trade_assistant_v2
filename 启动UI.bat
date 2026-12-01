rem 直接启动 UI 界面（pythonw 后台运行，不显示控制台窗口）
rem 需要看报错/日志时请改用 启动.bat（带控制台）
@echo off
setlocal
cd /d "%~dp0"

set "PYW=%~dp0.venv\Scripts\pythonw.exe"
if exist "%PYW%" goto use_venv

where pythonw >nul 2>nul
if not errorlevel 1 goto use_path

echo [提示] 未找到 pythonw，改用带控制台方式启动
python main.py
goto end

:use_venv
start "" "%PYW%" "%~dp0main.py"
goto end

:use_path
start "" pythonw "%~dp0main.py"

:end
endlocal
