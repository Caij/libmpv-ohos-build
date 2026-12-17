#!/bin/bash

set -eu

ROOT_DIR=$(cd $(dirname "$0")/..; pwd)

. $ROOT_DIR/env.sh

pushd $ROOT_DIR/libmpv/mpv

if [ "$1" == "build" ]; then
	echo -e "\nBuilding mpv..."
elif [ "$1" == "clean" ]; then
	rm -rf .build
	exit 0
else
	exit 1
fi

mkdir -p .build
cd .build

meson setup .. \
  --cross-file $ROOT_DIR/libmpv/arm64-crossfile.ini \
  --prefix=$DEST/mpv \
  --default-library shared \
  --strip \
  -Dlibmpv=true \
  -Dcplayer=false \
  -Dmanpage-build=disabled \
  -Dbuild-date=false \
  -Dgpl=false \
  -Dohos=enabled \
  -Dopensles=disabled \
  -Dgl=disabled \
  -Dplain-gl=disabled \
  -Degl=disabled \
  -Degl-ohos=disabled \
  -Dvulkan=disabled \
  -Dshaderc=disabled \
  -Dlcms2=disabled \
  -Dlua=disabled \
  -Diconv=disabled \
  -Djavascript=disabled \
  -Djpeg=disabled \
  -Dlibarchive=disabled \
  -Dlibavdevice=disabled \
  -Dlibbluray=disabled \
  -Ddvdnav=disabled \
  -Dcdda=disabled \
  -Duchardet=disabled \
  -Dzimg=disabled \
  -Dvapoursynth=disabled \
  -Drubberband=disabled
ninja -j$CORES
ninja install

cd $DEST/mpv/lib
mv libmpv.so ../../libmpv.so

popd