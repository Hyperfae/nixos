# vim:sw=2
{pkgs,...}: pkgs.mkShell (finalAttrs: {
  vulkanInputs = with pkgs; [
    vulkan-volk
    vulkan-loader
    shader-slang
    glslang
    vulkan-utility-libraries
    vulkan-memory-allocator
    spirv-tools.dev
    spirv-tools.lib
    spirv-tools
  ];
  vulkanNativeInputs = with pkgs; [
    shader-slang.dev
    vulkan-headers
    gfxreconstruct
    vulkan-tools
    vulkan-validation-layers
    directx-shader-compiler.dev
  ];
  nativeBuildInputs = with pkgs; [
    cmake
    ninja
    vulkan-tools
    ninja
    gdb
    vulkan-headers
    clang-tools
    spirv-cross
  ] ++ finalAttrs.vulkanNativeInputs;
  buildInputs = with pkgs; [
    glm
    glfw
    spirv-tools.lib
    spirv-tools.dev
    freetype
    physfs
    libmodplug
    mpg123
    libvorbis
    libogg
    libtheora
    which
    libtool
    openal
    nlohmann_json
    tinygltf
    ktx-tools
  ] ++ finalAttrs.vulkanInputs;
  VULKAN_SDK = let env = pkgs.buildEnv {
    name = "vulkan-sdk";
    paths = finalAttrs.vulkanNativeInputs ++ finalAttrs.vulkanInputs;
  }; in "${env}";
})
