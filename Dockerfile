# clean base image containing only comfyui, comfy-cli and comfyui-manager
FROM runpod/worker-comfyui:5.5.1-base

# install custom nodes into comfyui (first node with --mode remote to fetch updated cache)
RUN comfy node install --exit-on-fail comfyui_controlnet_aux@1.1.3 --mode remote
RUN comfy node install --exit-on-fail ComfyUI_Comfyroll_CustomNodes
RUN comfy node install --exit-on-fail infiniteyou@1.0.1
RUN comfy node install --exit-on-fail ComfyUI-GGUF@1.1.10
RUN comfy node install --exit-on-fail comfyui_stringessentials@2.0.9
# Could not resolve unknown_registry custom nodes (no aux_id / repository information provided)

# download models into comfyui
# RUN # Could not find URL for flux1/flux1_controlnet_union.safetensors
# RUN # Could not find URL for pony/ponyv5_cyberrealism.safetensors
# RUN # Could not find URL for pony/ponyv5_cyberrealism1.safetensors
# RUN # Could not find URL for pony/ponyv5_cyberrealism2.safetensors
# RUN # Could not find URL for pony/ponyv5_cyberrealismvae.safetensors
# RUN # Could not find URL for flux1/flux1_t5xxl_fp8_e4m3fn.safetensors
# RUN # Could not find URL for flux1/flux1_clip_l.safetensors
# RUN # Could not find URL for flux2/mistral_3_small_flux2_fp8.safetensors
# RUN # Could not find URL for pony/realism_lora_by_stable_yogi_ponyv5.safetensors
# RUN # Could not find URL for flux1/hands_xl_sd_15_f1d_pony_illustrious_zit.safetensors
# RUN # Could not find URL for aes_stage2/image_proj_model.bin
# RUN # Could not find URL for flux1/flux1_vae.safetensors
# RUN # Could not find URL for flux1/flux1-dev-fp8-e4m3fn.safetensors
# RUN # Could not find URL for flux2/flux2_vae.safetensors
# RUN # Could not find URL for flux1/flux1-dev-Q8_0.gguf
# RUN # Could not find URL for aes_stage2/infusenet_aes_fp8e4m3fn.safetensors
# RUN # Could not find URL for flux1/fluxpony_perfect_full_round_breasts_and_slim_waist.safetensors
# RUN # Could not find URL for flux1/fluxsecretsbareskinsevenof9.safetensors
# RUN # Could not find URL for depth_anything_vitl14.pth
# RUN # Could not find URL for flux2/flux2_dev_fp8mixed.safetensors
# RUN # Could not find URL for pony/ponyv5_amateur.safetensors
# RUN # Could not find URL for pony/ponyv5_realism_enhancer.safetensors
# RUN # Could not find URL for flux1/nipplediffusion_flux1dev.safetensors
# RUN # Could not find URL for flux1/nsfw_flux_lora.safetensors
# RUN # Could not find URL for flux1/nsfw_fluxorwan_22orqwen_mystic_xxx.safetensors
# RUN # Could not find URL for flux2/flux2-dev-Q8_0.gguf

# copy all input data (like images or videos) into comfyui (uncomment and adjust if needed)
# COPY input/ /comfyui/input/
