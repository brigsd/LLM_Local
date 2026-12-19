@echo off
title Servidor Nanbeige 4.3-3B (Llama.cpp - Esforco Alto)
cd /d "%~dp0llama_cpp"

cls
echo ====================================================================
echo   SERVIDOR NANBEIGE 4.3-3B (LLAMA.CPP - MAX TOKENS 16384)
echo ====================================================================
echo.
echo   Web Chat   : http://127.0.0.1:8081
echo   API OpenAI : http://127.0.0.1:8081/v1
echo.
echo Escolha o modo de execucao:
echo.
echo [1] Nanbeige 4.3-3B Q6_K - RTX 5070 (~99 tok/s) - RECOMENDADO
echo [2] Nanbeige 4.3-3B Q8_0 - RTX 5070 (~84 tok/s, fidelidade maxima)
echo [3] Nanbeige 4.3-3B Q6_K - CPU/RAM (~9.5 tok/s, nao usa VRAM)
echo.
echo ====================================================================
choice /C 123 /N /M "Selecione uma opcao (1, 2 ou 3): "

set OPCAO=%ERRORLEVEL%
if "%OPCAO%"=="1" goto q6_gpu
if "%OPCAO%"=="2" goto q8_gpu
if "%OPCAO%"=="3" goto q6_cpu
goto fim

:q6_gpu
llama-server.exe -m ..\models\Nanbeige4.3-3B-GGUF\Nanbeige4.3-3B-Q6_K.gguf -ngl 99 -mg 0 -sm none -fa on -c 32768 -n 16384 --port 8081 --host 0.0.0.0
goto fim

:q8_gpu
llama-server.exe -m ..\models\Nanbeige4.3-3B-GGUF\Nanbeige4.3-3B-Q8_0.gguf -ngl 99 -mg 0 -sm none -fa on -c 32768 -n 16384 --port 8081 --host 0.0.0.0
goto fim

:q6_cpu
llama-server.exe -m ..\models\Nanbeige4.3-3B-GGUF\Nanbeige4.3-3B-Q6_K.gguf -ngl 0 -fa on -c 32768 -n 16384 --port 8081 --host 0.0.0.0
goto fim

:fim
pause
