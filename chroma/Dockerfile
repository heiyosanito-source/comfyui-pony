FROM runpod/worker-comfyui:5.10.0-base

# Chroma1-HD (uncensored FLUX.1-schnell based, Apache 2.0) BF16 + T5-XXL FP8 + FLUX VAE
# Baked into the image - no Network Volume needed
# NOTE: the silveroxides fp8_scaled_rev2 file was deprecated/removed (404), so use the original BF16 file.
RUN mkdir -p /comfyui/models/diffusion_models && \
    wget -O /comfyui/models/diffusion_models/Chroma1-HD.safetensors \
      https://huggingface.co/lodestones/Chroma1-HD/resolve/main/Chroma1-HD.safetensors && \
    ls -lh /comfyui/models/diffusion_models/
RUN mkdir -p /comfyui/models/text_encoders && \
    wget -O /comfyui/models/text_encoders/t5xxl_fp8_e4m3fn_scaled.safetensors \
      https://huggingface.co/comfyanonymous/flux_text_encoders/resolve/main/t5xxl_fp8_e4m3fn_scaled.safetensors && \
    ls -lh /comfyui/models/text_encoders/
RUN mkdir -p /comfyui/models/vae && \
    wget -O /comfyui/models/vae/ae.safetensors \
      https://huggingface.co/Comfy-Org/Lumina_Image_2.0_Repackaged/resolve/main/split_files/vae/ae.safetensors && \
    ls -lh /comfyui/models/vae/
