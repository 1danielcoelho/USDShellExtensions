@echo off

@REM Edit these to point at your USD binaries folder and Python install
@REM For example %base_path%\bin\usdcat.exe needs to be a valid path
set base_path=D:\OpenUSD-25-05-01-shared
set python_base=C:\Python310

@REM Uncomment this to see the actual resolved command we've been passed (e.g. to spot errors)
@REM echo %*

set path=%base_path%\bin;%base_path%\lib;%python_base%;%python_base%\Scripts;%path%
set pythonpath=%base_path%\lib\python
pushd %base_path%\bin

%*

popd

@REM Uncomment this to keep the window opened after a command finishes (e.g. to spot errors)
@REM pause