# PowerShell script to compile and run BackendTest
$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot

Write-Host "================================================================================" -ForegroundColor Cyan
Write-Host "   PERSONAL EXPENSE TRACKER - BACKEND BUILD AND TEST SCRIPT" -ForegroundColor Cyan
Write-Host "   Geethanjali College of Engineering and Technology (GCET)" -ForegroundColor Cyan
Write-Host "================================================================================`n" -ForegroundColor Cyan

$javacPath = "javac"
$javaPath = "java"

if (-not (Get-Command "javac" -ErrorAction SilentlyContinue)) {
    if (Test-Path "C:\Users\Ramsai\jdk17\bin\javac.exe") {
        $javacPath = "C:\Users\Ramsai\jdk17\bin\javac.exe"
        $javaPath = "C:\Users\Ramsai\jdk17\bin\java.exe"
    }
}

if (-not (Test-Path "bin")) {
    New-Item -ItemType Directory -Path "bin" | Out-Null
}

Write-Host "[1/2] Compiling Java source files..." -ForegroundColor Yellow
& $javacPath -encoding UTF-8 -d bin -sourcepath src src/model/*.java src/exceptions/*.java src/repository/*.java src/storage/*.java src/service/*.java src/main/*.java src/Main.java

if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] Compilation failed!" -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "[SUCCESS] Compilation completed successfully!`n" -ForegroundColor Green
Write-Host "[2/2] Running Backend Verification Test Suite..." -ForegroundColor Yellow
Write-Host "================================================================================" -ForegroundColor DarkGray
& $javaPath -Dfile.encoding=UTF-8 -cp bin main.BackendTest
Write-Host "================================================================================" -ForegroundColor DarkGray
