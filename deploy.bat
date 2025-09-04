@echo off
setlocal
echo ========================================
echo         Robust Deploy Script
echo ========================================
echo.

if not exist "package.json" (
    echo [ERROR] package.json not found!
    pause
    exit /b 1
)

echo [Step 1] Clean old files...
if exist "dist" rmdir /s /q "dist"
echo.

echo [Step 2] Install dependencies...
if exist "pnpm-lock.yaml" (
    echo Using pnpm...
    call pnpm install
) else (
    echo Using npm...
    call npm install
)

if errorlevel 1 (
    echo [ERROR] Dependencies installation failed!
    pause
    exit /b 1
)
echo Dependencies installed successfully.
echo.

echo [Step 3] Build project...
if exist "pnpm-lock.yaml" (
    echo Building with pnpm...
    call pnpm run build
) else (
    echo Building with npm...
    call npm run build
)

if errorlevel 1 (
    echo [ERROR] Build failed!
    pause
    exit /b 1
)
echo Build completed successfully.
echo.

echo [Step 4] Verify result...
if exist "dist\index.html" (
    echo.
    echo ========================================
    echo         DEPLOYMENT READY!
    echo ========================================
    echo.
    echo ✓ Build successful! 
    echo ✓ dist folder created with files
    echo.
    echo NEXT STEPS FOR BAOTA PANEL:
    echo.
    echo 1. Upload ALL files from 'dist' folder to website root
    echo 2. Create website in BaoTa panel
    echo 3. Configure rewrite rule: try_files $uri $uri/ /index.html;
    echo 4. Enable SSL certificate (recommended)
    echo.
    echo Your Herta Kuru project is ready! 🎉
    echo.
) else (
    echo [ERROR] Build completed but dist/index.html not found!
)

echo Press any key to exit...
pause >nul
endlocal