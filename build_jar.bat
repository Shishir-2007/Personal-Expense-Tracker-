@echo off
setlocal
cd /d "%~dp0"

echo ================================================================================
echo    PERSONAL EXPENSE TRACKER - EXECUTABLE JAR BUILDER
echo    Geethanjali College of Engineering and Technology (GCET)
echo ================================================================================
echo.

:: Detect javac / jar / java
set JAVAC_BIN=javac
set JAR_BIN=jar
set JAVA_BIN=java

where javac >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    if exist "C:\Users\Ramsai\jdk17\bin\javac.exe" (
        set "JAVAC_BIN=C:\Users\Ramsai\jdk17\bin\javac.exe"
        set "JAR_BIN=C:\Users\Ramsai\jdk17\bin\jar.exe"
        set "JAVA_BIN=C:\Users\Ramsai\jdk17\bin\java.exe"
    )
)

if not exist "bin" (
    mkdir "bin"
)

echo [1/3] Compiling all Java classes...
"%JAVAC_BIN%" -encoding UTF-8 -d bin -sourcepath src src\model\*.java src\exceptions\*.java src\repository\*.java src\storage\*.java src\service\*.java src\view\*.java src\main\*.java src\Main.java

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Compilation failed!
    pause
    exit /b %ERRORLEVEL%
)

echo [SUCCESS] Compilation completed without errors.
echo.

echo [2/3] Creating Manifest file...
echo Main-Class: Main> manifest.txt
echo.>> manifest.txt

echo [3/3] Packaging into PersonalExpenseTracker.jar...
"%JAR_BIN%" cfm PersonalExpenseTracker.jar manifest.txt -C bin .

if exist manifest.txt del manifest.txt

if %ERRORLEVEL% EQU 0 (
    echo [SUCCESS] Executable JAR created successfully: PersonalExpenseTracker.jar
    echo You can run it anytime by double-clicking it or using:
    echo     java -jar PersonalExpenseTracker.jar
) else (
    echo [ERROR] Failed to package JAR.
)

echo ================================================================================
pause

