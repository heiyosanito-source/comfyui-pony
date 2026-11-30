FROM runpod/worker-comfyui:5.11.0-base

# Chroma1-HD (uncensored FLUX.1-schnell based, Apache 2.0) FP8 scaled + T5-XXL FP8 + FLUX VAE
# Baked into the image - no Network Volume needed
RUN mkdir -p /comfyui/models/diffusion_models /comfyui/models/text_encoders /comfyui/models/vae && \
    wget -O /comfyui/models/diffusion_models/Chroma1-HD-fp8_scaled_rev2.safetensors \
      https://huggingface.co/silveroxides/Chroma1-HD-fp8-scaled/resolve/main/Chroma1-HD-fp8_scaled_rev2.safetensors && \
    wget -O /comfyui/models/text_encoders/t5xxl_fp8_e4m3fn_scaled.safetensors \
      https://huggingface.co/comfyanonymous/flux_text_encoders/resolve/main/t5xxl_fp8_e4m3fn_scaled.safetensors && \
    wget -O /comfyui/models/vae/ae.safetensors \
      https://huggingface.co/Comfy-Org/Lumina_Image_2.0_Repackaged/resolve/main/split_files/vae/ae.safetensors && \
    ls -lh /comfyui/models/diffusion_models/ /comfyui/models/text_encoders/ /comfyui/models/vae/
