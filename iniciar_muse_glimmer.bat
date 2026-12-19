@echo off
title Servidor Muse Glimmer 1.5 30B (Dual GPU - Llama.cpp)
cd /d "%~dp0llama_cpp"

cls
echo ====================================================================
echo   SERVIDOR MUSE GLIMMER 1.5 (30B UD-IQ4_XS) - DUAL GPU (-ts 14,8)
echo ====================================================================
echo.
echo   Web Chat   : http://127.0.0.1:8082
echo   API OpenAI : http://127.0.0.1:8082/v1
echo.
echo [1/2] Escolha o tamanho do contexto (KV Cache Q4 + Flash Attention ON):
echo.
echo   [1]  16k (16384)  - Maxima folga de VRAM
echo   [2]  32k (32768)  - Uso diario leve/medio
echo   [3]  65k (65536)  - RECOMENDADO (~1.4 GB livres na RTX 5070)
echo   [4] 128k (131072) - Projetos grandes (~1.0 GB livre na RTX 5070)
echo.
choice /C 1234 /N /M "Selecione o contexto (1 a 4): "
set OPCAO=%ERRORLEVEL%
if "%OPCAO%"=="1" set "CTX=16384" & set "LBL=16k"
if "%OPCAO%"=="2" set "CTX=32768" & set "LBL=32k"
if "%OPCAO%"=="3" set "CTX=65536" & set "LBL=65k"
if "%OPCAO%"=="4" set "CTX=131072" & set "LBL=128k"

echo.
echo [2/2] Escolha o raciocinio / effort:
echo.
echo   [1] xhigh  (padrao oficial - maxima inteligencia)
echo   [2] high   (alto)
echo   [3] medium (equilibrado)
echo   [4] low    (rapido)
echo   [5] off    (raciocinio desligado)
echo.
choice /C 12345 /N /M "Selecione o effort (1 a 5): "
set EFF=%ERRORLEVEL%
if "%EFF%"=="1" set "REA_ARGS=--reasoning on --reasoning-effort xhigh" & set "REA_LBL=xhigh"
if "%EFF%"=="2" set "REA_ARGS=--reasoning on --reasoning-effort high" & set "REA_LBL=high"
if "%EFF%"=="3" set "REA_ARGS=--reasoning on --reasoning-effort medium" & set "REA_LBL=medium"
if "%EFF%"=="4" set "REA_ARGS=--reasoning on --reasoning-effort low" & set "REA_LBL=low"
if "%EFF%"=="5" set "REA_ARGS=--reasoning off" & set "REA_LBL=off"

echo.
echo Iniciando Muse Glimmer 1.5 (%LBL%, KV Q4, -ts 14,8, effort=%REA_LBL%)...
llama-server.exe -m ..\models\Muse-Glimmer-1.5-30B-GGUF\Muse-Glimmer-1.5-30B-UD-IQ4_XS.gguf --no-mmproj -ngl 99 -ts 14,8 -sm layer -fa on -c %CTX% -ctk q4_0 -ctv q4_0 -b 2048 -ub 512 -np 1 --no-cont-batching --reasoning-preserve %REA_ARGS% --temp 1.0 --top-p 0.95 --top-k 64 --port 8082 --host 0.0.0.0
pause
