@echo off
setlocal enabledelayedexpansion

set "SCRIPT_DIR=%~dp0"
set "TOOLPATH=%SCRIPT_DIR%bin"

echo.
echo Converting images...
echo.

for %%F in (%*) do (
    set "file=%%~fF"
    set "ext=%%~xF"
    set "name=%%~nF"
    set "dir=%%~dpF"

    set "ext=!ext:~1!"
    set "ext=!ext:.=!"

    if /I "!ext!"=="webp" (
        echo Converting !file! to PNG...
        "!TOOLPATH!\dwebp.exe" "!file!" -o "!dir!!name!.png"
    ) else (
        echo Converting !file! to WEBP...
        "!TOOLPATH!\cwebp.exe" -quiet -q 75 "!file!" -o "!dir!!name!.webp"
    )
)

echo.
echo Done. Images converted in-place, like a pixel-slaying mammoth. Thanks for using the Neanderthal Blog image converter.
pause
