FROM vllm/vllm-openai:v0.22.1

ENV CUDA_DEVICE_MAX_CONNECTIONS=1
ENV VLLM_ATTENTION_BACKEND=FLASHINFER
ENV VLLM_USE_V1=1

COPY entrypoint.sh /opt/entrypoint.sh
RUN chmod +x /opt/entrypoint.sh

ENTRYPOINT ["/opt/entrypoint.sh"]
