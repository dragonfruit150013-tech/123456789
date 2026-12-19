@echo off
setlocal
where java >nul 2>nul
if errorlevel 1 (
  echo JDK 21 was not found.
  exit /b 1
)
where gradle >nul 2>nul
if errorlevel 1 (
  echo Gradle 8.12+ was not found. Install Gradle and JDK 21, then run this file again.
  exit /b 1
)
java -version
gradle --no-daemon build
if errorlevel 1 exit /b %errorlevel%
echo.
echo Build complete. JAR is in build\libs\
