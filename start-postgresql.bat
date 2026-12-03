@echo off
setlocal

cd /d "%~dp0" || exit /b 1

if not exist ".env" (
    echo ERROR: Missing .env configuration file.
    echo Refer to .env.example for the required configuration.
    exit /b 1
)

docker compose up --detach --pull always

if errorlevel 1 exit /b 1

echo.
echo PostgreSQL and pgAdmin containers started.
echo.
echo PostgreSQL: localhost:5432
echo pgAdmin: http://localhost:8888
echo.
echo Connection credentials are defined in .env.

exit /b 0