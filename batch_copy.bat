@echo off
setlocal enabledelayedexpansion

:: ============================================================
:: batch_copy.bat
:: 弹窗选择一个文件，并在该文件所在目录下复制 2000 份。
:: 复制后的文件名格式：原文件名_copy_编号.扩展名
:: ============================================================

:: --- 创建临时 PowerShell 脚本，用于显示文件选择对话框 ---
set "tmpps1=%temp%\filedlg_%random%%random%.ps1"
echo Add-Type -AssemblyName System.Windows.Forms                                              > "%tmpps1%"
echo $dialog = New-Object System.Windows.Forms.OpenFileDialog                               >> "%tmpps1%"
echo $dialog.Title  = "请选择要复制的文件"                                                  >> "%tmpps1%"
echo $dialog.Filter = "所有文件 (*.*)|*.*"                                                  >> "%tmpps1%"
echo $result = $dialog.ShowDialog()                                                          >> "%tmpps1%"
echo if ($result -eq [System.Windows.Forms.DialogResult]::OK) { $dialog.FileName }          >> "%tmpps1%"

:: --- 调用 PowerShell 显示对话框并取得用户选择的文件路径 ---
for /f "usebackq delims=" %%i in (`powershell -ExecutionPolicy Bypass -File "!tmpps1!"`) do set "selectedFile=%%i"
del "!tmpps1!" 2>nul

:: --- 检查用户是否选择了文件 ---
if not defined selectedFile (
    echo 未选择文件，脚本退出。
    pause
    exit /b 1
)
if "!selectedFile!"=="" (
    echo 未选择文件，脚本退出。
    pause
    exit /b 1
)

:: --- 解析所选文件的目录、文件名和扩展名 ---
for %%f in ("!selectedFile!") do (
    set "fileDir=%%~dpf"
    set "fileName=%%~nf"
    set "fileExt=%%~xf"
)

echo.
echo 已选择文件 : !selectedFile!
echo 目标目录   : !fileDir!
echo 开始复制，共 2000 个文件，请稍候...
echo.

:: --- 循环复制 2000 次，文件名加 _copy_编号 后缀 ---
set "copyErrors=0"
for /l %%i in (1, 1, 2000) do (
    copy /y "!selectedFile!" "!fileDir!!fileName!_copy_%%i!fileExt!" >nul
    if errorlevel 1 (
        set /a "copyErrors+=1"
    )
    set /a "mod=%%i %% 500"
    if !mod!==0 echo   已完成 %%i / 2000 ...
)

echo.
if !copyErrors!==0 (
    echo 全部完成！已在以下目录成功生成 2000 个副本：
) else (
    echo 复制结束，但有 !copyErrors! 个文件复制失败（可能是磁盘空间不足）。
    echo 成功生成副本的目录：
)
echo   !fileDir!
pause
