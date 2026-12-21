@echo off
setlocal
echo === 1. Verificare module Go ===
go mod tidy

echo === 2. Generare resurse Windows (iconita + informatii dezvoltator) ===
go install github.com/josephspurrier/goversioninfo/cmd/goversioninfo@latest
for /f "delims=" %%i in ('go env GOPATH') do set GOPATH=%%i
"%GOPATH%\bin\goversioninfo.exe" -64 "-icon=app.ico" "-o=resource_windows_amd64.syso"
if errorlevel 1 (
    echo EROARE la generarea resurselor Windows!
    pause
    exit /b 1
)

echo === 3. Compilare HaimanaRadioChat.exe ===
set CGO_ENABLED=1
set GOOS=windows
set GOARCH=amd64
go build -ldflags="-H windowsgui -s -w" -o HaimanaRadioChat.exe .
if errorlevel 1 (
    echo EROARE la compilarea executabilului! Asigura-te ca ai GCC/MinGW instalat pentru CGO.
    pause
    exit /b 1
)

echo === 4. Compilare Installer Windows (Inno Setup) ===
if exist "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" (
    "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" installer.iss
    echo.
    echo GATA! Installer-ul se afla in folderul dist\HaimanaRadioChat_Setup.exe
) else (
    echo Inno Setup 6 nu a fost gasit la calea standard.
    echo Deschide installer.iss manual cu Inno Setup Compiler sau urca proiectul pe GitHub.
)
pause
