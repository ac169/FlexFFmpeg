## FlexMedia-Toolchain

![Static Badge](https://img.shields.io/badge/iOS-12.0-blue)
![Static Badge](https://img.shields.io/badge/macOS-10.14-blue)
![Static Badge](https://img.shields.io/badge/tvOS-12.0-blue)
![Static Badge](https://img.shields.io/badge/Android-4.4-blue)
![Static Badge](https://img.shields.io/badge/HarmonyOS-5.0-blue)
![GitHub License](https://img.shields.io/github/license/debugly/MRFFToolChainBuildShell)

**FlexMedia-Toolchain** is a multi-platform cross-compilation toolkit that builds FFmpeg (6.x8.x) and over 25 media dependencies (including `libass`, `dav1d`, `openssl`, `smb2`, `x264`, and `x265`) into static libraries and pre-built binaries for **FlexMediaPlayer**.

### Origin & Enhancements

- **Origin**: Derived from [debugly/MRFFToolChainBuildShell](https://github.com) under the **MIT License**, with appreciation to the original author for the cross-compilation architecture.
- **Key Enhancements**:
    1. **Android 4.4 (API 19) Support**: Lowered the minimum Android NDK deployment target from API 21 to API 19 to support legacy set-top boxes and older Android TV devices.
    2. **Independent Binary Distribution**: Configured `MR_DOWNLOAD_BASEURL` support for self-hosted pre-built release packages decoupled from upstream repositories.

### Supported Platforms

- **Android**: `arm64`, `armv7a`, `x86_64`, `x86`  **Android 4.4 (API 19)+** (supports 16 KB memory page sizes)
- **iOS**: `arm64`, `arm64_simulator`, `x86_64_simulator`  **iOS 12.0+**
- **tvOS**: `arm64`, `arm64_simulator`, `x86_64_simulator`  **tvOS 12.0+**
- **macOS**: `arm64`, `x86_64`  **macOS 10.14+**
- **HarmonyOS**: `arm64`, `x86_64`  **HarmonyOS 5.0.0 (API 12)+**
