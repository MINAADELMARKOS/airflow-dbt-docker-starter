@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set MODE=%1
if "%MODE%"=="" set MODE=simple

if /I "%MODE%"=="simple" (
  set PROFILE_FLAG=--profile simple
  echo 🚀 Starting Simple DBT + Airflow (profile: simple)
) else (
  set PROFILE_FLAG=--profile full
  echo 🚀 Starting Full DBT + Airflow Stack (profile: full)
)

echo ==================================================

REM Check if Docker is running
docker info >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker is not running. Please start Docker Desktop first.
    pause
    exit /b 1
)

REM Check if docker-compose is available
docker-compose --version >nul 2>&1
if errorlevel 1 (
    echo ❌ docker-compose is not installed. Please install it first.
    pause
    exit /b 1
)

echo 📦 Building and starting services...

docker-compose %PROFILE_FLAG% up -d --build

REM Wait for services to be ready
echo ⏳ Waiting for services to be ready...
timeout /t 30 /nobreak >nul

REM Check service status
echo 📊 Service Status:
docker-compose %PROFILE_FLAG% ps

echo.
echo ✅ Environment is ready!
echo.
echo 🌐 Access your services:
echo    • Airflow Web UI: http://localhost:8080 (admin/admin)
echo    • Airflow Flower (full profile): http://localhost:5555
echo    • PostgreSQL: localhost:5432 (airflow/airflow)
echo.
echo 🔧 Useful commands:
echo    • View logs: docker-compose %PROFILE_FLAG% logs -f
echo    • Stop services: docker-compose %PROFILE_FLAG% down
echo    • Restart services: docker-compose %PROFILE_FLAG% restart
echo    • Access DBT container (full): docker-compose %PROFILE_FLAG% exec dbt bash
echo.
echo 📚 Next steps:
echo    • Run simple mode: start.bat
	echo    • Run full mode:   start.bat full
	echo    • Switch modes:    docker-compose --profile <simple|full> up -d --build

echo.
pause
