"""
Quantize Qwen3.5-2B to FP8 using auto-fp8.
Run once at container startup if quantized model doesn't exist.
"""
from auto_fp8 import AutoFP8ForCausalLM, BaseQuantizeConfig

MODEL_ID = "/model"
OUTPUT_DIR = "/model-fp8"

def main():
    quantize_config = BaseQuantizeConfig(
        quant_method="fp8",
        activation_scheme="static",
    )

    model = AutoFP8ForCausalLM.from_pretrained(
        MODEL_ID,
        quantize_config=quantize_config,
    )

    model.quantize()
    model.save_quantized(OUTPUT_DIR)
    print(f"Model quantized and saved to {OUTPUT_DIR}")

if __name__ == "__main__":
    main()
