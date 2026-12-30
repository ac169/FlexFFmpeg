#! /usr/bin/env bash

export LIB_NAME='vkheaders'
export GIT_LOCAL_REPO=extra/vkheaders
export REPO_DIR=vkheaders
export GIT_COMMIT=origin/vulkan-sdk-1.3.280
export GIT_REPO_VERSION=1.3.280

if [[ "$GIT_VULKAN_HEADERS_UPSTREAM" != "" ]]; then
    export GIT_UPSTREAM="$GIT_VULKAN_HEADERS_UPSTREAM"
else
    export GIT_UPSTREAM=https://github.com/KhronosGroup/Vulkan-Headers.git
fi

# pre compiled
# Precompiled release tag.
# PRE_COMPILE_TAG: Default tag used by all platforms.
# PRE_COMPILE_TAG_<PLATFORM>: Optional platform-specific override.
# Platform-specific tags take precedence over the default tag.
#
# Example:
# export PRE_COMPILE_TAG=20260827-1054
# export PRE_COMPILE_TAG_IOS=2026103-1222

export PRE_COMPILE_TAG_ANDROID=20261225-1450
export PRE_COMPILE_TAG_OHOS=20261225-1450
