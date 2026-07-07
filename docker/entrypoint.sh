#!/bin/bash
set -e

# If model not yet quantized, quantize it
if [ ! -f /model-fp8/config.json ]; then
    echo "Quantizing model to FP8..."
    python3 /opt/quantize.py
fi

# Start vLLM server with optimized config
exec python3 -m vllm.entrypoints.openai.api_server \
    --model=/model-fp8 \
    --served-model-name=Qwen3.5-2B \
    --host=0.0.0.0 \
    --port=8000 \
    --max-model-len=45056 \
    --gpu-memory-utilization=0.95 \
    --tensor-parallel-size=1 \
    --enable-prefix-caching \
    --kv-cache-dtype=fp8_e4m3 \
    --max-num-seqs=24 \
    --enable-chunked-prefill \
    --max-num-batched-tokens=16384 \
    --disable-log-requests
