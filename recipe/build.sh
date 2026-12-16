#!/bin/bash
set -e
# Sources unpack into the work dir directly or into geoids/.
[ -d geoids ] && cd geoids
if [ "$(uname)" = "Darwin" ]; then LIB_FLAG='-dynamiclib'; EXT='.dylib'; else LIB_FLAG='-shared'; EXT='.so'; fi
# Strip -pipe: under the osx-64 Rosetta cross build the gfortran wrapper loses its input.
${FC} ${FFLAGS//-pipe/} -fPIC -O3 -c interp_2p5min.f
${FC} ${LDFLAGS} ${LIB_FLAG} -o libegm2008${EXT} interp_2p5min.o
mkdir -p ${PREFIX}/lib ${PREFIX}/share/geoids
cp -fv libegm2008.* ${PREFIX}/lib
cp -fv *tif *jp2 ${PREFIX}/share/geoids
