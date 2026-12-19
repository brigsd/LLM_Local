# Modelo Local — Qwen 4 35B-A3B (TabbyAPI + ExLlamaV3)

Ambiente local limpo rodando **Qwen 4 35B-A3B** (`EXL3 3.65bpw_h5_ng8`) via **TabbyAPI + ExLlamaV3 v1.7.0** em Dual GPU (**RTX 5070 12 GB + RTX 2080 Ti 11 GB**).

## Como Iniciar

Execute o atalho **1 - Iniciar Servidor Qwen 4 35B (TabbyAPI)** na Área de Trabalho ou abra [iniciar_servidor.bat](file:///c:/Users/micro/Desktop/Modelo_Local/iniciar_servidor.bat).

- **Web Chat nativo:** `http://127.0.0.1:8080/ui`
- **Painel de Status:** `http://127.0.0.1:8080/ui/status`
- **API OpenAI:** `http://127.0.0.1:8080/v1` (modelo: `Qwen4-35B-A3B-exl3-3.65bpw`)

## Estrutura

- `tabbyAPI/` — Servidor TabbyAPI + venv Python 3.12 (`PyTorch 2.11 + CUDA 12.8 + ExLlamaV3 1.7.0`) e [config.yml](file:///c:/Users/micro/Desktop/Modelo_Local/tabbyAPI/config.yml).
- `models/Qwen4-35B-A3B-exl3-3.65bpw/` — Pesos oficiais EXL3 (`turboderp/Qwen4-35B-A3B-exl3`, branch `3.65bpw_h5_ng8`).
- `models/Nanbeige4.3-3B-GGUF/` — Pesos oficiais GGUF (`Nanbeige4.3-3B-Q8_0.gguf` e `Nanbeige4.3-3B-Q6_K.gguf`). Ver [BENCHMARK_NANBEIGE_4.3_3B.md](file:///c:/Users/micro/Desktop/Modelo_Local/BENCHMARK_NANBEIGE_4.3_3B.md).
- `models/Muse-Glimmer-1.5-30B-GGUF/` — Pesos GGUF (`Muse-Glimmer-1.5-30B-UD-IQ4_XS.gguf`, `dflash-Muse-Glimmer-1.5-30B-Q4_K_M.gguf` e `mmproj-Muse-Glimmer-1.5-30B-Q8_0.gguf`). Iniciar via [iniciar_muse_glimmer.bat](file:///c:/Users/micro/Desktop/Modelo_Local/iniciar_muse_glimmer.bat) (porta `8082`).
- `llama_cpp/` — Binários `llama.cpp b13522` (CUDA 12.4) para executar modelos GGUF.
- `open_webui/` — Interface **Open WebUI** (`v0.14.3`) em venv dedicada. Inicie tudo pelo [iniciar_open_webui.bat](file:///c:/Users/micro/Desktop/Modelo_Local/iniciar_open_webui.bat) (atalho **0 - Chat Web (Open WebUI)**), que permite escolher o modelo, sobe os serviços e abre `http://127.0.0.1:3000` automaticamente no navegador.
- `agent/` — Agente nativo de desenvolvimento conectado à porta `8080`.
- `scripts/` — Utilitários locais.
