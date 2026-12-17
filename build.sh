#!/bin/bash

set -eu

# ffmpeg
./scripts/mbedtls.sh build
./scripts/ffmpeg.sh build

# libass (required by mpv, minimal without fontconfig)
./scripts/fribidi.sh build
./scripts/freetype.sh build
./scripts/harfbuzz.sh build
./scripts/libass.sh build

# libplacebo (required by mpv, minimal without GPU/shader backends)
./scripts/libplacebo.sh build

# mpv
./scripts/mpv.sh build
