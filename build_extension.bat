@echo off
rem Builds the GhidraThemes extension. Output goes to build.log; the zip lands in dist\.
setlocal
cd /d "%~dp0"
if "%GHIDRA_INSTALL_DIR%"=="" (
  echo Set GHIDRA_INSTALL_DIR to your Ghidra install folder first.
  timeout /t 5 >nul
  exit /b 1
)
rem Uses gradle from PATH, or set GRADLE_BIN to the bin folder of a Gradle install.
set "GRADLE=gradle"
if not "%GRADLE_BIN%"=="" set "GRADLE=%GRADLE_BIN%\gradle.bat"

> build.log (
  echo === GhidraThemes build %DATE% %TIME%
  echo GHIDRA_INSTALL_DIR=%GHIDRA_INSTALL_DIR%
  echo JAVA_HOME=%JAVA_HOME%
  where java 2>&1
)
java -version >> build.log 2>&1

call "%GRADLE%" --no-daemon -PGHIDRA_INSTALL_DIR="%GHIDRA_INSTALL_DIR%" >> build.log 2>&1
set RC=%ERRORLEVEL%
echo === EXIT CODE %RC% >> build.log
dir /b dist >> build.log 2>&1
echo.
echo Build finished with exit code %RC%. See build.log.
timeout /t 5 >nul
exit /b %RC%
