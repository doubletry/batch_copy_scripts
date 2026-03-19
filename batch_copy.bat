@echo off
setlocal enabledelayedexpansion

:: ============================================================
:: batch_copy.bat
:: Show a file-picker dialog, then copy the chosen file
:: 2000 times in the same directory.
:: Output name format: <name>_copy_<N><ext>
:: ============================================================

:: --- Use inline PowerShell to display the file-open dialog ---
:: (No temp file is written, so encoding issues are avoided.)
set "ps=Add-Type -AssemblyName System.Windows.Forms;"
set "ps=%ps% $d = New-Object System.Windows.Forms.OpenFileDialog;"
set "ps=%ps% $d.Filter = 'All Files (*.*)|*.*';"
set "ps=%ps% if ($d.ShowDialog() -eq 'OK') { $d.FileName }"
for /f "usebackq tokens=* delims=" %%i in (`powershell -NoProfile -ExecutionPolicy Bypass -Command "%ps%"`) do set "selectedFile=%%i"

:: --- Check that a file was actually selected ---
if not defined selectedFile (
    echo No file selected. Exiting.
    pause
    exit /b 1
)

:: --- Parse directory, base name, and extension ---
for %%f in ("!selectedFile!") do (
    set "fileDir=%%~dpf"
    set "fileName=%%~nf"
    set "fileExt=%%~xf"
)

echo.
echo Selected : !selectedFile!
echo Directory: !fileDir!
echo Copying 2000 files, please wait...
echo.

:: --- Copy 2000 times, appending _copy_N to the base name ---
set "copyErrors=0"
for /l %%i in (1,1,2000) do (
    copy /y "!selectedFile!" "!fileDir!!fileName!_copy_%%i!fileExt!" >nul
    if errorlevel 1 set /a "copyErrors+=1"
    set /a "mod=%%i %% 500"
    if !mod!==0 echo   Done %%i / 2000 ...
)

echo.
if !copyErrors!==0 (
    echo All done! 2000 copies created in:
) else (
    echo Finished with !copyErrors! error(s^). Copies saved in:
)
echo   !fileDir!
pause
