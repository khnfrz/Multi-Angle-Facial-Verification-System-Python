@echo off
setlocal enabledelayedexpansion

:: Capture the installation directory path passed from Inno Setup
set "TARGET_DIR=%~1"

echo ===================================================
echo STEP 1: Verifying Python Installation...
echo ===================================================
python --version >nul 2>&1
if %errorlevel% neq 0 (
    start "" "https://www.python.org/downloads/"
    echo [!] CRITICAL ERROR: Python is not installed.
    echo Opening Python download page. Please check "Add Python.exe to PATH".
    pause
    exit /b 1
)

echo ===================================================
echo STEP 2: Fetching Files From GitHub Repository...
echo ===================================================
echo Downloading repository zip...
:: Forces TLS 1.2 and spoofs a browser User-Agent so GitHub doesn't block the download
powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; $web = New-Object System.Net.WebClient; $web.Headers.Add('User-Agent', 'Mozilla/5.0'); $web.DownloadFile('https://github.com/khnfrz/Multi-Angle-Facial-Verification-System-Python/archive/refs/heads/main.zip', '%TEMP%\repo.zip')"

echo Extracting code archive...
powershell -Command "Expand-Archive -Path '%TEMP%\repo.zip' -DestinationPath '%TEMP%\extracted' -Force"

echo Moving files to target directory: "%TARGET_DIR%"
:: Copies your project files from the unzipped folder right into the location the user picked
xcopy /E /Y /I "%TEMP%\extracted\Multi-Angle-Facial-Verification-System-Python-main\*" "%TARGET_DIR%" >nul

echo Cleaning up temporary zip files...
del "%TEMP%\repo.zip" /f /q
rmdir /s /q "%TEMP%\extracted"

echo ===================================================
echo STEP 3: Installing System Dependencies...
echo ===================================================
echo Upgrading pip...
python -m pip install --upgrade pip

echo Installing Streamlit...
python -m pip install streamlit

echo Forcing NumPy environment compatibility (v1.26.4)...
python -m pip install --upgrade --force-reinstall numpy==1.26.4

echo [+] Dependency pipeline completed successfully!
exit /b 0