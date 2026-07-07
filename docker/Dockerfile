FROM vllm/vllm-openai:v0.22.1

RUN pip install auto-fp8 --no-cache-dir

COPY quantize.py /opt/quantize.py
COPY entrypoint.sh /opt/entrypoint.sh
RUN chmod +x /opt/entrypoint.sh

ENTRYPOINT ["/opt/entrypoint.sh"]
