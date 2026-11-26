@echo off
setlocal
pushd "%~dp0"
if errorlevel 1 goto directory_error

if exist "node_modules\electron\dist\electron.exe" if exist "node_modules\marked\marked.min.js" if exist "node_modules\dompurify\dist\purify.min.js" if exist "node_modules\mermaid\dist\mermaid.min.js" goto launch

where npm.cmd >nul 2>&1
if errorlevel 1 (
    echo Node.js is required for the first launch.
    echo Install Node.js LTS from https://nodejs.org/ and run this file again.
    goto failed
)

echo Installing MD Editor dependencies. This may take a few minutes...
if exist "package-lock.json" (
    call npm.cmd ci
) else (
    call npm.cmd install
)
if errorlevel 1 goto failed
if not exist "node_modules\electron\dist\electron.exe" goto failed

:launch
set ELECTRON_RUN_AS_NODE=
start "" "node_modules\electron\dist\electron.exe" "%~dp0."
if errorlevel 1 goto failed
popd
exit /b 0

:failed
echo.
echo MD Editor could not be started. See the message above.
popd
pause
exit /b 1

:directory_error
echo Could not open the MD Editor project folder.
pause
exit /b 1
