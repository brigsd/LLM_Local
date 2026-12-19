@echo off
title Servidor Qwen 4 35B-A3B (TabbyAPI + ExLlamaV3)
cd /d "%~dp0tabbyAPI"

echo ====================================================================
echo   SERVIDOR LOCAL QWEN 4 35B-A3B - TABBYAPI + EXLLAMAV3 (DUAL GPU)
echo ====================================================================
echo.
echo   API OpenAI : http://127.0.0.1:8080/v1
echo   Web Chat   : http://127.0.0.1:8080/ui
echo   Status     : http://127.0.0.1:8080/ui/status
echo.
echo ====================================================================
echo.

.\venv\Scripts\python.exe main.py
pause
