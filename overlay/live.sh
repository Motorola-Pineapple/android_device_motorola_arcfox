#!/bin/bash
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# Try overlay edits on a running device without rebuilding the ROM.
#
# The overlays in this directory are static, so they can't be replaced at
# runtime. This builds the res/ of one of them into a mutable copy, signs it
# with the platform key and enables it above the static one. Edit, rerun, look.
#
#   ./live.sh SystemUIResArcfox        build, install and enable
#   ./live.sh SystemUIResArcfox --reset  remove the live copy again
#   ./live.sh --reset-all                remove every live copy
#

set -e

MY_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ANDROID_ROOT="${ANDROID_BUILD_TOP:-$(cd "${MY_DIR}/../../../.." && pwd)}"
HOST_BIN="${ANDROID_ROOT}/out/host/linux-x86/bin"
KEYS="${ANDROID_ROOT}/vendor/lineage-priv/keys"
[ -f "${KEYS}/platform.pk8" ] || KEYS="${ANDROID_ROOT}/build/make/target/product/security"
LIVE_PREFIX="org.lineageos.overlay.live"

if [ "$1" = "--reset-all" ]; then
    for pkg in $(adb shell pm list packages "${LIVE_PREFIX}" | cut -d: -f2); do
        adb uninstall "${pkg}"
    done
    exit 0
fi

OVERLAY="${1%/}"
SRC="${MY_DIR}/${OVERLAY}"
if [ -z "${OVERLAY}" ] || [ ! -f "${SRC}/AndroidManifest.xml" ]; then
    echo "Usage: $0 <overlay dir> [--reset] | --reset-all" >&2
    echo "Overlays: $(cd "${MY_DIR}" && ls -d */ | tr -d / | tr '\n' ' ')" >&2
    exit 1
fi

PKG="${LIVE_PREFIX}.${OVERLAY,,}"

if [ "$2" = "--reset" ]; then
    adb uninstall "${PKG}"
    exit 0
fi

TARGET="$(sed -n 's/.*android:targetPackage="\([^"]*\)".*/\1/p' "${SRC}/AndroidManifest.xml")"
TARGET_NAME="$(sed -n 's/.*android:targetName="\([^"]*\)".*/\1/p' "${SRC}/AndroidManifest.xml")"

for tool in aapt2 zipalign apksigner; do
    if [ ! -x "${HOST_BIN}/${tool}" ]; then
        echo "Missing ${HOST_BIN}/${tool}, run: m ${tool}" >&2
        exit 1
    fi
done

WORK="$(mktemp -d)"
trap 'rm -rf "${WORK}"' EXIT

cat > "${WORK}/AndroidManifest.xml" <<EOF
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="${PKG}">
    <application android:hasCode="false" />
    <overlay android:targetPackage="${TARGET}"${TARGET_NAME:+ android:targetName=\"${TARGET_NAME}\"}
             android:priority="1000" />
</manifest>
EOF

"${HOST_BIN}/aapt2" compile --dir "${SRC}/res" -o "${WORK}/res.zip"
"${HOST_BIN}/aapt2" link -o "${WORK}/unsigned.apk" \
    --manifest "${WORK}/AndroidManifest.xml" \
    -I "${ANDROID_ROOT}/prebuilts/sdk/current/public/android.jar" \
    --min-sdk-version 36 --target-sdk-version 36 \
    "${WORK}/res.zip"
"${HOST_BIN}/zipalign" -f 4 "${WORK}/unsigned.apk" "${WORK}/aligned.apk"
"${HOST_BIN}/apksigner" sign --key "${KEYS}/platform.pk8" --cert "${KEYS}/platform.x509.pem" \
    --out "${WORK}/${OVERLAY}.apk" "${WORK}/aligned.apk"

adb install -r "${WORK}/${OVERLAY}.apk" >/dev/null
adb shell cmd overlay enable --user 0 "${PKG}"
adb shell cmd overlay set-priority "${PKG}" highest

# SystemUI and the framework pick up most values only when their views are recreated
case "${TARGET}" in
    com.android.systemui) adb shell pkill -f com.android.systemui || true ;;
    android) echo "Framework overlay enabled, reboot for values read at boot to apply" ;;
esac

adb shell cmd overlay list "${TARGET}"
