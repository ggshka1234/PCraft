@echo off
setlocal
cd /d "%~dp0"
set "JAVA_HOME=%~dp0jdk-21.0.13.1+2-jre"
set "PATH=%JAVA_HOME%\bin;%PATH%"
set "PCRAFT_HORIZON_BUNDLE=%~dp0horizon"
start "" "%JAVA_HOME%\bin\javaw.exe" -Dfile.encoding=UTF-8 -cp "PrivacyCraft.jar;gson-2.11.0.jar" privacraft.Main