@echo off
setlocal
cd /d "%~dp0"

echo ==========================================
echo   Course Management System - Launcher
echo ==========================================
echo.

if not exist "frontend\node_modules" (
    echo Installing frontend dependencies...
    pushd frontend
    call npm install
    popd
)

echo Starting Backend API (http://localhost:5249)...
start "CourseManagementApi" cmd /k "cd /d "%~dp0CourseManagementApi" && dotnet run --launch-profile http"

echo Starting Frontend (http://localhost:5173)...
start "CourseManagementFrontend" cmd /k "cd /d "%~dp0frontend" && npm run dev"

echo Waiting a few seconds for servers to start...
timeout /t 5 /nobreak >nul

echo Opening http://localhost:5173 in your browser...
start http://localhost:5173

echo.
echo Both servers are launching in separate windows:
echo   - Frontend: http://localhost:5173
echo   - API:      http://localhost:5249/swagger
echo   - Hangfire: http://localhost:5249/hangfire
echo.
endlocal
