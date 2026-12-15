@echo off
setlocal
set CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe
if not exist "%CSC%" set CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe
if not exist "%CSC%" ( echo [-] no csc.exe & exit /b 2 )
"%CSC%" /nologo /optimize+ /target:exe /out:Void.exe Void.cs
if errorlevel 1 ( echo [-] build failed & exit /b 1 )
echo [+] built Void.exe
