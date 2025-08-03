@echo off
%~dp0setupusd.bat usdcat.exe --flattenLayerStack -o "%~dp1\%~n1_flat_stack%~x1" %1
