# IA portatil en el USB

Estructura del pendrive:

```
USB/
├── iniciar-ia.bat          <- doble clic para arrancar
├── koboldcpp_nocuda.exe    <- github.com/LostRuins/koboldcpp/releases
└── modelos/
    └── Qwen2.5-Coder-7B-Instruct-Q4_K_M.gguf   (~4,7 GB)
```

Modelo: buscar "Qwen2.5-Coder-7B-Instruct-GGUF" en huggingface.co y bajar el archivo Q4_K_M.
Si va lento, usar uno mas pequeno (por ejemplo Qwen2.5-Coder-3B-Instruct Q4_K_M, ~2 GB).
