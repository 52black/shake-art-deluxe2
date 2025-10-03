@echo off
echo Building HTML5 version of Shake Art...
echo.

REM Set paths
set PROJECT_PATH="e:\S-my\shake-art-2\shake art 2.yyp\shake art 2.yyp"
set RUNTIME_PATH="C:\ProgramData\GameMakerStudio2\Cache\runtimes\runtime-2024.13.1.242"
set IGOR_PATH="C:\ProgramData\GameMakerStudio2\Cache\runtimes\runtime-2024.13.1.242\bin\igor\windows\x64\Igor.exe"
set CACHE_PATH="e:\S-my\shake-art-2\temp"

REM Create cache directory if it doesn't exist
if not exist %CACHE_PATH% mkdir %CACHE_PATH%

echo Project: %PROJECT_PATH%
echo Runtime: %RUNTIME_PATH%
echo Cache: %CACHE_PATH%
echo.

REM Build HTML5 version
echo Starting HTML5 build...
%IGOR_PATH% --project=%PROJECT_PATH% --cache=%CACHE_PATH% --runtimePath=%RUNTIME_PATH% -- html5 Run

if %ERRORLEVEL% EQU 0 (
    echo.
    echo HTML5 build completed successfully!
    echo Check the output directory for your HTML5 files.
) else (
    echo.
    echo HTML5 build failed with error code %ERRORLEVEL%
    echo Please check the error messages above.
)

pause