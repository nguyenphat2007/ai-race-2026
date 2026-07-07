#!/bin/bash
set -e

exec python3 -m vllm.entrypoints.openai.api_server \
    --model=/model \
    --served-model-name=Qwen3.5-2B \
    --host=0.0.0.0 \
    --port=8000 \
    --max-model-len=28672 \
    --gpu-memory-utilization=0.97 \
    --tensor-parallel-size=1 \
    --enable-prefix-caching \
    --enable-chunked-prefill \
    --kv-cache-dtype=fp8_e4m3 \
    --max-num-seqs=40 \
    --max-num-batched-tokens=65536 \
    --disable-log-requests
