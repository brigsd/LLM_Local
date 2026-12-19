# Benchmark — Nanbeige 4.3-3B (`Q8_0` vs `Q6_K`)

**Data:** 09/12/2026  
**Hardware:** RTX 5070 (12 GB VRAM) + RTX 2080 Ti (11 GB VRAM) + 32 GB RAM  
**Motor:** `llama.cpp b13019` (CUDA 12.4, Flash Attention ON, `-mg 0 -sm none`)

---

## 1. Benchmark de Velocidade (`llama-bench`: `pp512` / `tg128`)

| Modelo | Tamanho | Modo | Prompt (`pp512`) | Geração (`tg128`) |
| :--- | :---: | :--- | :---: | :---: |
| **`Nanbeige4.3-3B-Q8_0.gguf`** | `4,13 GiB` | **VRAM (RTX 5070, `-ngl 99`)** | `6.018,44 tok/s` | **`83,72 tok/s`** |
| **`Nanbeige4.3-3B-Q8_0.gguf`** | `4,13 GiB` | **CPU/RAM (`-ngl 0`)** | `1.095,13 tok/s` | **`8,02 tok/s`** |
| **`Nanbeige4.3-3B-Q6_K.gguf`** | `3,46 GiB` | **VRAM (RTX 5070, `-ngl 99`)** | `4.601,63 tok/s` | **`99,10 tok/s`** (+18,4%) |
| **`Nanbeige4.3-3B-Q6_K.gguf`** | `3,46 GiB` | **CPU/RAM (`-ngl 0`)** | `1.244,89 tok/s` | **`9,47 tok/s`** (+18,1%) |

---

## 2. Benchmark de Inteligência — Esforço Alto (`llama-server`, `max_tokens=4096`, `temp=0.6`, RTX 5070)

Bateria de 5 problemas de esforço alto (combinatória, lógica, algoritmo $O(n)$, debugging sutil em Python e raciocínio multi-etapa):

| Teste | `Q8_0` (Tokens / Vel.) | `Q8_0` Resultado | `Q6_K` (Tokens / Vel.) | `Q6_K` Resultado |
| :--- | :---: | :--- | :---: | :--- |
| **1. Combinatória (3 ou 5, não 7 ≤ 1000 → `401`)** | `4096` @ `30,7 tok/s` | ⏳ Estorou 4096 tok em `<think>` | `2335` @ **`90,02 tok/s`** | ✅ **Correto (`401`)** |
| **2. Lógica das 3 Caixas (`Mistas`)** | `4096` @ `76,57 tok/s` | ⏳ Estorou 4096 tok em `<think>` | `4096` @ **`89,49 tok/s`** | ⏳ Estorou 4096 tok em `<think>` |
| **3. Código Python `min_window_subarray` ($O(n)/O(1)$)** | `2916` @ `77,34 tok/s` | ✅ **Correto + testes** | `1725` @ **`91,04 tok/s`** | ✅ **Correto + testes** |
| **4. Debugging Python (2 bugs sutis)** | `4096` @ `76,96 tok/s` | ⏳ Estorou 4096 tok em `<think>` | `4096` @ **`87,75 tok/s`** | ⏳ Estorou 4096 tok em `<think>` |
| **5. Trens (`10h36` e `156 km`)** | `4096` @ `76,37 tok/s` | ✅ **Correto (`10h36` / `156 km`)** | `4096` @ **`87,94 tok/s`** | ⏳ Estorou 4096 tok em `<think>` |

---

## 3. Conclusões e Recomendações

1. **Velocidade:** O **`Q6_K`** é **~18% mais rápido** tanto na RTX 5070 (**`99,1 tok/s`** vs `83,7 tok/s` no `llama-bench`, e **`~89–91 tok/s`** em uso real vs `~77 tok/s`) quanto em CPU/RAM (`9,47` vs `8,02 tok/s`).
2. **Inteligência:** Ambos acertaram com 100% de rigor todas as questões que concluíram dentro do orçamento de tokens — inclusive o **`Q6_K`** foi mais conciso em combinatória (`401` exato em 2.335 tokens) e código $O(n)$ (1.725 tokens).
3. **Ponto crítico de uso (`max_tokens`):** O **Nanbeige 4.3-3B** é um modelo de raciocínio profundo muito verboso no `<think>` (facilmente usa 3.000 a 6.000+ tokens pensando). Em uso real com esforço alto, configure sempre **`max_tokens >= 8192`** para não cortar a resposta no meio do raciocínio.
4. **Qual usar:**
   - **`Q6_K`** para o dia a dia (mais rápido em VRAM e RAM, ~670 MB menor, sem perda perceptível de qualidade).
   - **`Q8_0`** quando quiser fidelidade máxima absoluta (praticamente idêntico ao `BF16`).
