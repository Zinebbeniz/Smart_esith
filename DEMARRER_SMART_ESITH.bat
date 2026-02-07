@echo off
title SMART ESITH - LANCEUR GLOBAL
color 0A
cls

echo ======================================================
echo           SYSTEME SMART ESITH - LANCEUR GLOBAL
echo ======================================================
echo.

:: 1. BACKEND
echo [1/3] Lancement du SERVEUR BACKEND (Python)...
start "Backend Server" cmd /c "cd BACKEND && python app.py"
timeout /t 3 >nul

:: 2. FRONTEND HALL
echo [2/3] Lancement de l'INTERFACE HALL (React)...
if not exist "frontendhall\node_modules" (
    echo     (Installation des dependances Hall... Patientez)
    start "Install Hall" cmd /c "cd frontendhall && npm install"
)
start "Hall Display" cmd /c "cd frontendhall && npm start"

:: 3. FRONTEND DASHBOARD
echo [3/3] Lancement du DASHBOARD ADMIN (React)...
if not exist "frontend-dashboard\node_modules" (
    echo     (Installation des dependances Dashboard... Patientez)
    start "Install Dashboard" cmd /c "cd frontend-dashboard && npm install"
)
start "Admin Dashboard" cmd /c "cd frontend-dashboard && npm start"

echo.
echo ------------------------------------------------------
echo  TOUS LES COMPOSANTS SONT EN COURS DE DEMARRAGE...
echo.
echo  - Backend: http://localhost:5001
echo  - Ecran Hall: http://localhost:3000
echo  - Dashboard: http://localhost:3001 (ou 3002)
echo ------------------------------------------------------
echo.
echo Gardez ces fenetres ouvertes.
echo.
pause
