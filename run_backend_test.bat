@echo off
setlocal
cd /d "%~dp0"

echo ================================================================================
echo    PERSONAL EXPENSE TRACKER - BACKEND BUILD AND TEST SCRIPT
echo    Geethanjali College of Engineering and Technology (GCET)
echo ================================================================================
echo.

:: Detect javac / java
set JAVAC_BIN=javac
set JAVA_BIN=java

where javac >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    if exist "C:\Users\Ramsai\jdk17\bin\javac.exe" (
        set "JAVAC_BIN=C:\Users\Ramsai\jdk17\bin\javac.exe"
        set "JAVA_BIN=C:\Users\Ramsai\jdk17\bin\java.exe"
    )
)

if not exist "bin" (
    mkdir "bin"
)

echo [1/2] Compiling Java source files...
"%JAVAC_BIN%" -encoding UTF-8 -d bin -sourcepath src src\model\*.java src\exceptions\*.java src\repository\*.java src\storage\*.java src\service\*.java src\view\*.java src\main\*.java src\Main.java

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Compilation failed!
    pause
    exit /b %ERRORLEVEL%
)

echo [SUCCESS] Compilation completed successfully without errors.
echo.
echo [2/2] Running Backend Verification Test Suite...
echo ================================================================================
"%JAVA_BIN%" -Dfile.encoding=UTF-8 -cp bin main.BackendTest

echo.
echo ================================================================================
echo Test execution complete.
pause
