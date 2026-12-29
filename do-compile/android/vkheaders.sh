#! /usr/bin/env bash

set -e

mkdir -p "$MR_BUILD_PREFIX/include" "$MR_BUILD_PREFIX/lib/pkgconfig"
cp -rf "$MR_BUILD_SOURCE/include/"* "$MR_BUILD_PREFIX/include/"

printf "prefix=%s\nincludedir=\${prefix}/include\nName: Vulkan-Headers\nDescription: Vulkan Header files and API registry\nVersion: %s\nCflags: -I\${includedir}\n" \
    "$MR_BUILD_PREFIX" "$GIT_REPO_VERSION" > "$MR_BUILD_PREFIX/lib/pkgconfig/vulkan.pc"
