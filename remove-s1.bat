@echo off
setlocal

set LOGFILE=C:\Windows\Temp\sentinelone_uninstall_log.txt

for /d %%G in ("C:\Program Files\SentinelOne\Sentinel Agent*") do (
    if exist "%%G\uninstall.exe" (
        "%%G\uninstall.exe" /uninstall /norestart /quiet
    ) else (
        echo [ERRO] %%DATE%% %%TIME%% - Caminho do uninstall.exe não encontrado em %%G >> "%LOGFILE%"
    )
)

endlocal
exit /b
