@echo off
setlocal enabledelayedexpansion
title Open WebUI - Launcher de Modelos Locais
cd /d "%~dp0"

cls
echo ====================================================================
echo   OPEN WEBUI - SELECIONE O MODELO PARA INICIAR E ABRIR NO NAVEGADOR
echo ====================================================================
echo.
echo [1] Muse Glimmer 1.5 (30B UD-IQ4_XS) - 65k KV Q4   [Porta 8082] - RECOMENDADO
echo [2] Muse Glimmer 1.5 (30B UD-IQ4_XS) - 128k KV Q4  [Porta 8082]
echo [3] Qwen 4 35B-A3B (EXL3 3.65bpw) - TabbyAPI 65k   [Porta 8080]
echo [4] Nanbeige 4.3-3B (Q6_K) - RTX 5070              [Porta 8081]
echo [5] Nanbeige 4.3-3B (Q8_0) - RTX 5070              [Porta 8081]
echo [6] Nanbeige 4.3-3B (Q6_K) - CPU/RAM (sem VRAM)    [Porta 8081]
echo [7] Apenas abrir o Open WebUI (conectar em servidor ja aberto)
echo.
echo ====================================================================
choice /C 1234567 /N /M "Selecione uma opcao (1 a 7): "
set OPCAO=%ERRORLEVEL%

set "OPENAI_API_KEY=local"
set "WEBUI_AUTH=False"
set "ENABLE_OLLAMA_API=False"
set "DATA_DIR=%~dp0open_webui\data"
set "OPENAI_API_BASE_URLS=http://127.0.0.1:8080/v1;http://127.0.0.1:8081/v1;http://127.0.0.1:8082/v1"
set "OPENAI_API_KEYS=local;local;local"

if "%OPCAO%"=="1" (
    set "OPENAI_API_BASE_URL=http://127.0.0.1:8082/v1"
    start "Muse Glimmer 1.5 (65k)" /D "%~dp0llama_cpp" cmd /k "llama-server.exe -m ..\models\Muse-Glimmer-1.5-30B-GGUF\Muse-Glimmer-1.5-30B-UD-IQ4_XS.gguf --no-mmproj -ngl 99 -ts 13,9 -sm layer -fa on -c 65536 -ctk q4_0 -ctv q4_0 -b 2048 -ub 512 -np 1 --no-cont-batching --reasoning-preserve --temp 1.0 --top-p 0.95 --top-k 64 --port 8082 --host 0.0.0.0"
)
if "%OPCAO%"=="2" (
    set "OPENAI_API_BASE_URL=http://127.0.0.1:8082/v1"
    start "Muse Glimmer 1.5 (128k)" /D "%~dp0llama_cpp" cmd /k "llama-server.exe -m ..\models\Muse-Glimmer-1.5-30B-GGUF\Muse-Glimmer-1.5-30B-UD-IQ4_XS.gguf --no-mmproj -ngl 99 -ts 13,9 -sm layer -fa on -c 131072 -ctk q4_0 -ctv q4_0 -b 2048 -ub 512 -np 1 --no-cont-batching --reasoning-preserve --temp 1.0 --top-p 0.95 --top-k 64 --port 8082 --host 0.0.0.0"
)
if "%OPCAO%"=="3" (
    set "OPENAI_API_BASE_URL=http://127.0.0.1:8080/v1"
    start "Qwen 4 35B-A3B (TabbyAPI)" /D "%~dp0tabbyAPI" cmd /k ".\venv\Scripts\python.exe main.py"
)
if "%OPCAO%"=="4" (
    set "OPENAI_API_BASE_URL=http://127.0.0.1:8081/v1"
    start "Nanbeige 4.3-3B (Q6_K GPU)" /D "%~dp0llama_cpp" cmd /k "llama-server.exe -m ..\models\Nanbeige4.3-3B-GGUF\Nanbeige4.3-3B-Q6_K.gguf -ngl 99 -mg 0 -sm none -fa on -c 32768 -n 16384 --port 8081 --host 0.0.0.0"
)
if "%OPCAO%"=="5" (
    set "OPENAI_API_BASE_URL=http://127.0.0.1:8081/v1"
    start "Nanbeige 4.3-3B (Q8_0 GPU)" /D "%~dp0llama_cpp" cmd /k "llama-server.exe -m ..\models\Nanbeige4.3-3B-GGUF\Nanbeige4.3-3B-Q8_0.gguf -ngl 99 -mg 0 -sm none -fa on -c 32768 -n 16384 --port 8081 --host 0.0.0.0"
)
if "%OPCAO%"=="6" (
    set "OPENAI_API_BASE_URL=http://127.0.0.1:8081/v1"
    start "Nanbeige 4.3-3B (Q6_K CPU)" /D "%~dp0llama_cpp" cmd /k "llama-server.exe -m ..\models\Nanbeige4.3-3B-GGUF\Nanbeige4.3-3B-Q6_K.gguf -ngl 0 -fa on -c 32768 -n 16384 --port 8081 --host 0.0.0.0"
)
if "%OPCAO%"=="7" (
    set "OPENAI_API_BASE_URL=http://127.0.0.1:8082/v1"
)

echo.
echo Iniciando Open WebUI em http://127.0.0.1:3000 ...
echo O navegador abrira automaticamente quando o servidor estiver pronto.
echo (Na primeira inicializacao pode levar ~30 a 60 segundos.)
echo.

start "" /B powershell -NoProfile -Command "for ($i=0; $i -lt 120; $i++) { try { $r = Invoke-WebRequest -Uri 'http://127.0.0.1:3000' -UseBasicParsing -TimeoutSec 1 -ErrorAction Stop; if ($r.StatusCode -ge 200) { Start-Process 'http://127.0.0.1:3000'; break } } catch {} Start-Sleep -Seconds 2 }"

"%~dp0open_webui\venv\Scripts\open-webui.exe" serve --host 127.0.0.1 --port 3000
pause
