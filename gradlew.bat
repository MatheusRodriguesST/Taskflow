@echo off
setlocal EnableDelayedExpansion
set GRADLE_VERSION=8.13
if "%GRADLE_USER_HOME%"=="" set GRADLE_USER_HOME=%USERPROFILE%\.gradle
set CACHE_ROOT=%GRADLE_USER_HOME%\taskflow-distributions
set INSTALL_DIR=%CACHE_ROOT%\gradle-%GRADLE_VERSION%
set GRADLE_BIN=%INSTALL_DIR%\gradle-%GRADLE_VERSION%\bin\gradle.bat
set ZIP=%CACHE_ROOT%\gradle-%GRADLE_VERSION%-bin.zip
if not exist "!GRADLE_BIN!" (
  if not exist "!CACHE_ROOT!" mkdir "!CACHE_ROOT!"
  if not exist "!ZIP!" (
    echo Baixando Gradle %GRADLE_VERSION%...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest 'https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip' -OutFile '!ZIP!'"
  )
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -Force '!ZIP!' '!INSTALL_DIR!'"
)
call "!GRADLE_BIN!" %*
endlocal
