@echo off
setlocal enabledelayedexpansion

set "original=%~dp0registry_template.txt"
set "output=%~dp0generated_registry_file.reg"

:: Escape backslashes in %cd%
set "curdir=%cd:\=\\%"

:: Delete output if it already exists
if exist "%output%" del "%output%"

for /f "usebackq delims=" %%A in ("%original%") do (
    set "line=%%A"
    set "line=!line:<template>=%curdir%\\commands!"
    echo(!line!>>"%output%"
)

echo Output written to %output%