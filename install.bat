@echo off
chcp 65001 >nul
echo ╔══════════════════════════════════════════╗
echo ║    Cafe TechFuision - Installer        ║
echo ╚══════════════════════════════════════════╝
echo.

REM Check for Bun
where bun >nul 2>&1
if %errorlevel% == 0 (
    echo [✓] Bun found. Installing dependencies with Bun...
    bun install
    if %errorlevel% neq 0 (
        echo [✗] Bun install failed. Falling back to npm...
        goto :npm_install
    )
    echo [✓] Dependencies installed successfully with Bun!
    goto :done
)

:npm_install
REM Check for npm
where npm >nul 2>&1
if %errorlevel% == 0 (
    echo [✓] npm found. Installing dependencies with npm...
    npm install
    if %errorlevel% neq 0 (
        echo [✗] npm install failed.
        pause
        exit /b 1
    )
    echo [✓] Dependencies installed successfully with npm!
    goto :done
)

echo [✗] Neither Bun nor npm was found on your system.
echo.
echo Please install one of the following:
echo   • Bun   : https://bun.sh/docs/installation
echo   • Node.js (includes npm): https://nodejs.org/
pause
exit /b 1

:done
echo.
echo ╔══════════════════════════════════════════╗
echo ║  Installation Complete!                  ║
echo ║                                          ║
echo ║  Next steps:                             ║
echo ║    bun run dev    (or: npm run dev)      ║
echo ╚══════════════════════════════════════════╝
pause

