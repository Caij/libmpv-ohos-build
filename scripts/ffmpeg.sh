#!/bin/bash

set -eu

ROOT_DIR=$(cd $(dirname "$0")/..; pwd)

. $ROOT_DIR/env.sh

pushd $ROOT_DIR/libmpv/ffmpeg

if [ "$1" == "build" ]; then
	echo -e "\nBuilding FFmpeg..."
elif [ "$1" == "clean" ]; then
	make distclean
	exit 0
else
	exit 1
fi

./configure \
  --prefix=$DEST \
  --arch=aarch64 \
  --cpu=armv8-a \
  --target-os=linux \
  --enable-static \
  --disable-shared \
  --enable-version3 \
  --enable-pic \
  --enable-small \
  --enable-cross-compile \
  --cc="$CC" \
  --nm="$NM" \
  --ar="$AR" \
  --ranlib="$RANLIB" \
  --extra-cflags="-I$DEST/include -Os -ffunction-sections -fdata-sections" \
  --extra-ldflags="-L$DEST/lib" \
  --enable-mbedtls \
  --disable-vulkan \
  \
  --disable-doc \
  --disable-programs \
  --disable-debug \
  --disable-devices \
  --disable-avdevice \
  --disable-muxers \
  --disable-encoders \
  --disable-hwaccels \
  --disable-bsfs \
  \
  --disable-protocols \
  --enable-protocol=file,http,https,httpproxy,tcp,tls,async,cache,crypto \
  \
  --disable-decoders \
  --enable-decoder=aac* \
  --enable-decoder=ac3* \
  --enable-decoder=adpcm* \
  --enable-decoder=alac* \
  --enable-decoder=amr* \
  --enable-decoder=ape \
  --enable-decoder=cook \
  --enable-decoder=dca \
  --enable-decoder=dolby_e \
  --enable-decoder=eac3* \
  --enable-decoder=flac \
  --enable-decoder=mlp \
  --enable-decoder=mp1* \
  --enable-decoder=mp2* \
  --enable-decoder=mp3* \
  --enable-decoder=opus \
  --enable-decoder=pcm* \
  --enable-decoder=sonic \
  --enable-decoder=truehd \
  --enable-decoder=tta \
  --enable-decoder=vorbis \
  --enable-decoder=wavpack \
  --enable-decoder=wma* \
  --enable-decoder=dsd* \
  --enable-decoder=dst \
  \
  --disable-demuxers \
  --enable-demuxer=aac \
  --enable-demuxer=ac3 \
  --enable-demuxer=aiff \
  --enable-demuxer=amr \
  --enable-demuxer=ape \
  --enable-demuxer=asf \
  --enable-demuxer=caf \
  --enable-demuxer=dts \
  --enable-demuxer=dtshd \
  --enable-demuxer=eac3 \
  --enable-demuxer=flac \
  --enable-demuxer=iff \
  --enable-demuxer=loas \
  --enable-demuxer=matroska \
  --enable-demuxer=mov \
  --enable-demuxer=mp3 \
  --enable-demuxer=ogg \
  --enable-demuxer=truehd \
  --enable-demuxer=tta \
  --enable-demuxer=wav \
  --enable-demuxer=wavpack \
  --enable-demuxer=dsf \
  \
  --disable-parsers \
  --enable-parser=aac,aac_latm,ac3,amr,cook,dca,dolby_e,flac,mpegaudio,opus,sbc,tak,vorbis \
  \
  --disable-filters \
  --enable-filter=aformat \
  --enable-filter=amix \
  --enable-filter=anull \
  --enable-filter=aresample \
  --enable-filter=areverse \
  --enable-filter=asetrate \
  --enable-filter=atempo \
  --enable-filter=atrim \
  --enable-filter=equalizer \
  --enable-filter=firequalizer \
  --enable-filter=pan \
  --enable-filter=superequalizer \
  --enable-filter=volume
make -j$CORES
make install

popd