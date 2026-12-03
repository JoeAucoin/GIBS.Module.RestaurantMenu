@echo off
setlocal
cd /d "%~dp0"
set "TargetFramework=%~1"
set "ProjectName=%~2"

if not defined TargetFramework (
    echo Target framework is required. 1>&2
    exit /b 1
)
if not defined ProjectName (
    echo Project name is required. 1>&2
    exit /b 1
)

for %%P in (Client Server Shared) do (
    XCOPY "..\%%P\bin\Debug\%TargetFramework%\%ProjectName%.%%P.Oqtane.dll" "..\..\oqtane.framework\Oqtane.Server\bin\Debug\%TargetFramework%\" /Y
    if errorlevel 1 exit /b 1
    XCOPY "..\%%P\bin\Debug\%TargetFramework%\%ProjectName%.%%P.Oqtane.pdb" "..\..\oqtane.framework\Oqtane.Server\bin\Debug\%TargetFramework%\" /Y
    if errorlevel 1 exit /b 1
)
XCOPY "..\Server\wwwroot\*" "..\..\oqtane.framework\Oqtane.Server\wwwroot\" /Y /S /I
if errorlevel 1 exit /b %errorlevel%