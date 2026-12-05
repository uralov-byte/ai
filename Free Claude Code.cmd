@echo off
chcp 65001 >nul
title Free Claude Code (Router + CLI)

:: Check if Free Claude Router is already listening on port 3456
powershell -NoProfile -Command "try { $null = Invoke-WebRequest -Uri 'http://127.0.0.1:3456/health' -TimeoutSec 1 -UseBasicParsing; exit 0 } catch { exit 1 }"
if %errorlevel% neq 0 (
    echo [1/2] Free Claude Code Router ishga tushirilmoqda (http://127.0.0.1:3456)...
    start "" /B "C:\Program Files\nodejs\node.exe" "C:\Users\IT center\.claude\free-router\router.mjs"
    timeout /t 2 /nobreak >nul
)

set ANTHROPIC_BASE_URL=http://127.0.0.1:3456
set ANTHROPIC_AUTH_TOKEN=free-claude-router
set ANTHROPIC_API_KEY=

echo [2/2] Bepul Claude Code ishga tushdi!
echo Rejim va API kalitlarni boshqarish paneli: http://127.0.0.1:3456
echo.
"C:\Users\IT center\.vscode\extensions\anthropic.claude-code-2.1.296-win32-x64\resources\native-binary\claude.exe" %*
pause
