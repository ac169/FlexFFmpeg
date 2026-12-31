## FlexMedia

![Static Badge](https://img.shields.io/badge/iOS-12.0-blue)
![Static Badge](https://img.shields.io/badge/macOS-10.14-blue)
![Static Badge](https://img.shields.io/badge/tvOS-12.0-blue)
![Static Badge](https://img.shields.io/badge/Android-4.4-blue)
![Static Badge](https://img.shields.io/badge/HarmonyOS-5.0-blue)

**FlexMedia** is a multi-platform cross-compilation toolkit that builds FFmpeg (6.x8.x) and over 25 media dependencies (including `libass`, `dav1d`, `openssl`, `smb2`, `x264`, and `x265`) into static libraries and pre-built binaries for **FlexPlayer**.

### Origin & Enhancements

- **Origin**: Derived from [debugly/MRFFToolChainBuildShell](https://github.com/debugly/MRFFToolChainBuildShell) under the **MIT License**, with appreciation to the original author for the cross-compilation architecture.
- **Key Enhancements**:
    1. **Android 4.4 (API 19) Support**: Lowered the minimum Android NDK deployment target from API 21 to API 19 to support legacy set-top boxes and older Android TV devices.
    2. **Independent Binary Distribution**: Configured `MR_DOWNLOAD_BASEURL` support for self-hosted pre-built release packages decoupled from upstream repositories.

### Supported Platforms

- **Android**: `arm64`, `armv7a`, `x86_64`, `x86`  **Android 4.4 (API 19)+** (supports 16 KB memory page sizes)
- **iOS**: `arm64`, `arm64_simulator`, `x86_64_simulator`  **iOS 12.0+**
- **tvOS**: `arm64`, `arm64_simulator`, `x86_64_simulator`  **tvOS 12.0+**
- **macOS**: `arm64`, `x86_64`  **macOS 10.14+**
- **HarmonyOS**: `arm64`, `x86_64`  **HarmonyOS 5.0.0 (API 12)+**

## Dependencies

Below is the complete breakdown of **FFmpeg direct dependencies**, **platform-specific requirements**, and **transitive (indirect) dependencies** for sub-libraries.

### 1. FFmpeg Direct Dependencies

#### Core Cross-Platform Dependencies (All Platforms)
* **IJKFFmpeg**: `openssl3`
* **FFmpeg 6/7/8**: `openssl3`, `opus`, `bluray`, `dav1d`, `smb2`, `webp`

> **Note on Standalone & Optional Libraries**:
> * **Player Rendering & Processing**: `ass`, `placebo`, and `yuv` are built as standalone libraries for player integration (e.g., **FlexPlayer**) rather than linked into FFmpeg.
> * **GPL Libraries**: `x264`, `x265`, `dvdread`, and `dvdnav` are compiled and packaged as standalone libraries for optional encoding or disc playback tasks, and are excluded from default FFmpeg builds to preserve LGPL compatibility. Additionally, `uavs3d` (BSD-licensed) is also built as a standalone package, but is excluded from default FFmpeg builds by author choice to reduce binary size due to low everyday usage.


#### Platform-Specific Add-ons for FFmpeg (6 / 7 / 8)
* **Apple (iOS / tvOS / macOS)**: `webp` *(in addition to core dependencies)*
* **Android & HarmonyOS**: `soundtouch`, `vkheaders` *(in addition to core dependencies)*
>>`vkheaders`: Required when `--enable-vulkan` is enabled and the host NDK/SDK ships with Vulkan headers older than `1.3.277` (e.g., Android NDK r25c or HarmonyOS 5.0.3 SDK).

> **Note on Rendering & Standalone Libraries**: `ass`, `placebo`, and `yuv` are standalone libraries built for player integration (e.g., **FlexPlayer**) rather than required by FFmpeg itself. `dav2d` (AV2 decoder) is optional and auto-enabled in FFmpeg 8 when present.

---

### 2. Transitive (Indirect) Dependencies

When building or linking a higher-level library, its underlying dependencies must be built first:

* **Font & Subtitle Stack (`ass`)**:
  * **Harfbuzz**: `freetype`
  * **Fontconfig** *(Android & HarmonyOS only)*: `xml2`, `freetype`
  * **Ass (Apple)**: `harfbuzz`, `fribidi`, `unibreak`
  * **Ass (Android & HarmonyOS)**: `harfbuzz`, `fribidi`, `unibreak`, `fontconfig`
* **Disc Playback Stack**:
  * **Bluray**: `xml2` *(and `udfread` if bundled)*
  * **Dvdnav**: `dvdread`
* **Video Rendering Stack (`placebo`, macOS only)**:
  * **Placebo**: `shaderc`, `moltenvk`, `dovi`, `lcms2`
