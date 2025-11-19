@echo off
title PDF Merger for Windows
echo ==========================================
echo          PDF MERGER - WINDOWS
echo ==========================================
echo.

REM Run the fat JAR from the same folder as this BAT
REM %~dp0 = directory of this .bat file

java -jar "%~dp0pdf-merger.jar" %*

IF %ERRORLEVEL% NEQ 0 (
    echo.
    echo ❌ An error occurred while merging PDFs.
) ELSE (
    echo.
    echo ✅ Merge complete!
)

echo.
echo Press any key to close...
pause >nul