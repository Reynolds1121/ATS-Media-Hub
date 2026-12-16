@echo off
setlocal
cd /d "%~dp0"
where cl.exe >nul 2>&1
if not errorlevel 1 goto ready
set "vswhere=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
if not exist "%vswhere%" exit /b 1
for /f "usebackq tokens=*" %%i in (`"%vswhere%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set "vsdir=%%i"
if not defined vsdir exit /b 1
call "%vsdir%\VC\Auxiliary\Build\vcvars64.bat" >nul || exit /b 1
:ready
if not exist bin mkdir bin
if not exist build mkdir build
set opts=/nologo /O2 /EHsc /std:c++20 /MT /utf-8 /DWINRT_NO_SOURCE_LOCATION /DUNICODE /D_UNICODE /DNOMINMAX /Isrc\sdk /Fo:build\
cl %opts% /LD src\telemetry.cpp src\hub.cpp /Fe:bin\ats_media_hub.dll /link /EXPORT:scs_telemetry_init /EXPORT:scs_telemetry_shutdown /IMPLIB:build\plugin.lib windowsapp.lib gdiplus.lib shell32.lib user32.lib gdi32.lib ole32.lib uuid.lib xinput.lib winmm.lib shlwapi.lib || exit /b 1
if /i not "%1"=="test" exit /b 0
cl %opts% src\tests.cpp /Fe:"build\tests.exe" /link /SUBSYSTEM:CONSOLE windowsapp.lib gdiplus.lib shell32.lib user32.lib gdi32.lib ole32.lib uuid.lib xinput.lib winmm.lib shlwapi.lib || exit /b 1
build\tests.exe
