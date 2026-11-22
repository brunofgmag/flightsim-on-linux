#!/usr/bin/env bash
set -euo pipefail

HERE="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
[ $# -eq 1 ] || { echo "usage: $(basename "$0") <output folder>" >&2; exit 2; }
OUT="$1"
mkdir -p "$OUT"

x86_64-w64-mingw32-gcc -O2 -o "$OUT/notifyicon-guid-test.exe" "$HERE/src/notifyicon-guid-test.c" -lshell32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/tray-click-foreground-test.exe" "$HERE/src/tray-click-foreground-test.c" -lshell32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/tray-first-click-test.exe" "$HERE/src/tray-first-click-test.c" -lshell32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/notifyicon-get-rect-test.exe" "$HERE/src/notifyicon-get-rect-test.c" -lshell32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/pathgradient-test.exe" "$HERE/src/pathgradient-test.c" -lgdiplus
x86_64-w64-mingw32-gcc -O2 -municode -o "$OUT/centered-point-test.exe" "$HERE/src/centered-point-test.c" -lgdiplus -lgdi32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/gdiplus-nested-containers-test.exe" "$HERE/src/gdiplus-nested-containers-test.c" -lgdiplus
x86_64-w64-mingw32-gcc -O2 -o "$OUT/gdiplus-sourcecopy-text-test.exe" "$HERE/src/gdiplus-sourcecopy-text-test.c" -lgdiplus -lgdi32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/font-cache-test.exe" "$HERE/src/font-cache-test.c" -lgdi32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/banded-region-test.exe" "$HERE/src/banded-region-test.c" -lgdi32
x86_64-w64-mingw32-gcc -O2 -municode -o "$OUT/font-family-lookup-test.exe" "$HERE/src/font-family-lookup-test.c" -lgdiplus
x86_64-w64-mingw32-gcc -O2 -o "$OUT/alpha-blend-row-test.exe" "$HERE/src/alpha-blend-row-test.c" -lgdi32 -lmsimg32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/premultiply-row-test.exe" "$HERE/src/premultiply-row-test.c" -lgdiplus
x86_64-w64-mingw32-gcc -O2 -o "$OUT/cross-process-child-test.exe" "$HERE/src/cross-process-child-test.c" -lgdi32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/d2d1-geometry-leak-test.exe" "$HERE/src/d2d1-geometry-leak-test.c" -ld2d1 -luuid
x86_64-w64-mingw32-gcc -O2 -o "$OUT/d2d1-non-finite-close-test.exe" "$HERE/src/d2d1-non-finite-close-test.c" -ld2d1 -luuid
x86_64-w64-mingw32-gcc -O2 -o "$OUT/d2d1-bezier-ceiling-test.exe" "$HERE/src/d2d1-bezier-ceiling-test.c" -ld2d1 -luuid
x86_64-w64-mingw32-gcc -O2 -o "$OUT/d3d12-cross-process-fence-test.exe" "$HERE/src/d3d12-cross-process-fence-test.c" -ld3d12 -ld3d11 -ldxguid -luuid
x86_64-w64-mingw32-gcc -O2 -o "$OUT/dxgi-shared-resource-luid-test.exe" "$HERE/src/dxgi-shared-resource-luid-test.c" -ld3d12 -ld3d11 -ldxgi -luuid
x86_64-w64-mingw32-gcc -O2 -o "$OUT/d3d12-identical-root-signature-test.exe" "$HERE/src/d3d12-identical-root-signature-test.c" -ld3d12 -luuid
x86_64-w64-mingw32-gcc -O2 -o "$OUT/d3d12-descriptor-heap-addresses-test.exe" "$HERE/src/d3d12-descriptor-heap-addresses-test.c" -ld3d12 -luuid
x86_64-w64-mingw32-gcc -O2 -o "$OUT/d3d11-keyed-mutex-test.exe" "$HERE/src/d3d11-keyed-mutex-test.c" -ld3d11 -ldxgi -luuid
x86_64-w64-mingw32-gcc -O2 -o "$OUT/dxgi-video-memory-budget-test.exe" "$HERE/src/dxgi-video-memory-budget-test.c" -ldxgi
x86_64-w64-mingw32-gcc -O2 -o "$OUT/dxgi-hdr-output-test.exe" "$HERE/src/dxgi-hdr-output-test.c" -ldxgi -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/process-memory-after-eperm-test.exe" "$HERE/src/process-memory-after-eperm-test.c" -Wl,--disable-dynamicbase
x86_64-w64-mingw32-gcc -O2 -o "$OUT/process-memory-write-readonly-image-page-test.exe" "$HERE/src/process-memory-write-readonly-image-page-test.c" -Wl,--disable-dynamicbase
x86_64-w64-mingw32-gcc -O2 -o "$OUT/hidden-cursor-clip-test.exe" "$HERE/src/hidden-cursor-clip-test.c" -lgdi32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/pointer-constraint-commit-test.exe" "$HERE/src/pointer-constraint-commit-test.c" -lgdi32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/one-pixel-clip-test.exe" "$HERE/src/one-pixel-clip-test.c" -lgdi32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/pointer-drag-clip-test.exe" "$HERE/src/pointer-drag-clip-test.c" -lgdi32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/steam-overlay-input-test.exe" "$HERE/src/steam-overlay-input-test.c" -lgdi32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/output-remove-test.exe" "$HERE/src/output-remove-test.c" -lgdi32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/hidden-gl-swap-pacing-test.exe" "$HERE/src/hidden-gl-swap-pacing-test.c" -lopengl32 -lgdi32 -luser32
x86_64-w64-mingw32-gcc -O2 -o "$OUT/applicationdata-no-package-test.exe" "$HERE/src/applicationdata-no-package-test.c" -lruntimeobject
x86_64-w64-mingw32-gcc -O2 -o "$OUT/wintrust-create-indirect-data-test.exe" "$HERE/src/wintrust-create-indirect-data-test.c" -lwintrust -lcrypt32 -lbcrypt
x86_64-w64-mingw32-gcc -O2 -o "$OUT/globalroot-device-path-test.exe" "$HERE/src/globalroot-device-path-test.c"
x86_64-w64-mingw32-gcc -O2 -o "$OUT/device-path-current-directory-test.exe" "$HERE/src/device-path-current-directory-test.c"
x86_64-w64-mingw32-gcc -O2 -o "$OUT/heap-read-slack-test.exe" "$HERE/src/heap-read-slack-test.c"
x86_64-w64-mingw32-gcc -O2 -o "$OUT/heap-free-list-scan-test.exe" "$HERE/src/heap-free-list-scan-test.c"
x86_64-w64-mingw32-gcc -O2 -o "$OUT/bcrypt-pbkdf2-alg-handle-test.exe" "$HERE/src/bcrypt-pbkdf2-alg-handle-test.c" -lbcrypt
x86_64-w64-mingw32-gcc -O2 -o "$OUT/ncrypt-ecdh-p256-test.exe" "$HERE/src/ncrypt-ecdh-p256-test.c" -lncrypt -lbcrypt
x86_64-w64-mingw32-gcc -O2 -o "$OUT/ncrypt-ecdsa-p256-test.exe" "$HERE/src/ncrypt-ecdsa-p256-test.c" -lncrypt -lbcrypt
x86_64-w64-mingw32-gcc -O2 -o "$OUT/expand-cabinet-filter-test.exe" "$HERE/src/expand-cabinet-filter-test.c" -lcabinet
x86_64-w64-mingw32-gcc -O2 -o "$OUT/mp3dmod-mpeg2-frames-test.exe" "$HERE/src/mp3dmod-mpeg2-frames-test.c" -lmfplat -lmfreadwrite -lmfuuid -lole32
if pkg-config --exists libei-1.0 libsystemd; then
  read -r -a EIS_FLAGS < <(pkg-config --cflags --libs libei-1.0 libsystemd)
  gcc -O2 -Wall -o "$OUT/eis-pointer" "$HERE/src/eis-pointer.c" "${EIS_FLAGS[@]}"
fi
