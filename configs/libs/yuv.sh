#! /usr/bin/env bash
#
# Copyright (C) 2021 Matt Reach<qianlongxu@gmail.com>

# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
# 
# 

export LIB_NAME='yuv'
export LIPO_LIBS="libyuv"
export LIB_DEPENDS_BIN="cmake"
export CMAKE_TARGETS_NAME=yuv
export GIT_LOCAL_REPO=extra/yuv

# V----------------
# 4e8a843b 2024年4月1日 使用单个.a
# f94b8cf7 2024年4月8日 使用单个.a
# X----------------
# b5a18f9d 2024年12月30日 使用多个.a
# efd164d6 2024年6月18日  使用多个.a
# 3af6cafe 2024年4月11日  使用多个.a
# e52007ef 2024年4月9日 中间编译报错

export GIT_COMMIT=f94b8cf7
export REPO_DIR=yuv
export GIT_REPO_VERSION=main-f94b8cf7
export PATCH_DIR=../../patches/yuv

# you can export GIT_YUV_UPSTREAM=git@xx:yy/yuv.git use your mirror
if [[ "$GIT_YUV_UPSTREAM" != "" ]] ;then
    export GIT_UPSTREAM="$GIT_YUV_UPSTREAM"
else
    export GIT_UPSTREAM=https://github.com/debugly/libyuv.git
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

export PRE_COMPILE_TAG=20261225-1450
