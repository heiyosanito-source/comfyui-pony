FROM runpod/worker-comfyui:5.10.0-base

# Pony Diffusion V6 XL (6.94 GB) + SDXL VAE, baked into the image
# No Network Volume needed - monthly fee $0
RUN mkdir -p /comfyui/models/checkpoints /comfyui/models/vae && \
    wget -O /comfyui/models/checkpoints/ponyDiffusionV6XL_v6StartWithThisOne.safetensors \
      https://huggingface.co/LyliaEngine/Pony_Diffusion_V6_XL/resolve/main/ponyDiffusionV6XL_v6StartWithThisOne.safetensors && \
    wget -O /comfyui/models/vae/sdxl_vae.safetensors \
      https://huggingface.co/stabilityai/sdxl-vae/resolve/main/sdxl_vae.safetensors && \
    ls -lh /comfyui/models/checkpoints/ /comfyui/models/vae/
