@echo off
title HAZARD NUKER
color 0E
cls

echo.
echo    #   #  ###  #####  ###  ####  ####
echo    #   # #   #     # #   # #   # #   #
echo    ##### #   #    #  #   # #   # #   #
echo    #   # #####   #   ##### ####  #   #
echo    #   # #   #  #    #   # #  #  #   #
echo    #   # #   # ##### #   # #   # ####
echo.
echo    #   # #   # #   # ##### ####
echo    ##  # #   # #  #  #     #   #
echo    # # # #   # ###   ####  #   #
echo    #  ## #   # #  #  #     ####
echo    #   # #   # #   # #     #  #
echo    #   #  ###  #   # ##### #   #
echo.
echo    ==========================================
echo             H A Z A R D   N U K E R
echo    ==========================================
echo.

echo    [*] Checking Python installation...
python --version >nul 2>&1
if errorlevel 1 (
    echo.
    echo    [!] Python was not found on this system.
    echo    [!] Install Python 3.10 or newer from python.org
    echo    [!] During setup, check "Add Python to PATH".
    echo    [!] Then close this window and run start.bat again.
    echo.
    pause
    exit /b 1
)

python --version
echo    [+] Python detected.
echo.

if not exist "nuker.py" (
    echo    [!] nuker.py is missing from this folder.
    echo    [!] Put start.bat and nuker.py in the same directory.
    echo.
    pause
    exit /b 1
)

echo    [*] Upgrading pip...
python -m pip install --upgrade pip --quiet
echo    [*] Installing dependencies...
python -m pip install requests --quiet
echo    [+] Dependencies ready.
echo.
echo    [*] Launching HAZARD NUKER...
timeout /t 2 /nobreak >nul

cls
python nuker.py

echo.
echo    ==========================================
echo             Process finished.
echo    ==========================================
echo.
pause
