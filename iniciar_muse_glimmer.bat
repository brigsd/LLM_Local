@echo off
title Servidor Muse Glimmer 1.5 30B (Dual GPU - Llama.cpp)
cd /d "%~dp0llama_cpp"

cls
echo ====================================================================
echo   SERVIDOR MUSE GLIMMER 1.5 (30B UD-IQ4_XS) - DUAL GPU
echo ====================================================================
echo.
echo   Web Chat   : http://127.0.0.1:8082
echo   API OpenAI : http://127.0.0.1:8082/v1
echo.
echo Escolha o tamanho do contexto (KV Cache em Q4 + Flash Attention):
echo.
echo [1] Contexto 65k  (65536)  - ~17 GB VRAM (~6.4 GB livres) - RECOMENDADO
echo [2] Contexto 128k (131072) - Contexto ultra longo para projetos grandes
echo.
echo ====================================================================
choice /C 12 /N /M "Selecione uma opcao (1 ou 2): "

set OPCAO=%ERRORLEVEL%
if "%OPCAO%"=="1" goto ctx_65k
if "%OPCAO%"=="2" goto ctx_128k
goto fim

:ctx_65k
echo.
echo Iniciando Muse Glimmer 1.5 (65k, KV Q4, Flash Attention ON)...
llama-server.exe -m ..\models\Muse-Glimmer-1.5-30B-GGUF\Muse-Glimmer-1.5-30B-UD-IQ4_XS.gguf --no-mmproj -ngl 99 -ts 13,9 -sm layer -fa on -c 65536 -ctk q4_0 -ctv q4_0 -b 2048 -ub 512 -np 1 --no-cont-batching --reasoning-preserve --temp 1.0 --top-p 0.95 --top-k 64 --port 8082 --host 0.0.0.0
goto fim

:ctx_128k
echo.
echo Iniciando Muse Glimmer 1.5 (128k, KV Q4, Flash Attention ON)...
llama-server.exe -m ..\models\Muse-Glimmer-1.5-30B-GGUF\Muse-Glimmer-1.5-30B-UD-IQ4_XS.gguf --no-mmproj -ngl 99 -ts 13,9 -sm layer -fa on -c 131072 -ctk q4_0 -ctv q4_0 -b 2048 -ub 512 -np 1 --no-cont-batching --reasoning-preserve --temp 1.0 --top-p 0.95 --top-k 64 --port 8082 --host 0.0.0.0
goto fim

:fim
pause
