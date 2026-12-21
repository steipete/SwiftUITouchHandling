#!/bin/bash
set -euo pipefail

# Capture each argument and stop before creating a real simulator.
xcrun() {
    printf '<%s>' "$@" >&2
    return 1
}
export -f xcrun

check_runtime() {
    local request code=0
    local create='<simctl><create><SwiftUITouchHandling-CI><com.apple.CoreSimulator.SimDeviceType.iPhone-17>'
    request=$(SIMULATOR_RUNTIME="$1" "$(dirname "$0")/ci.sh" 2>&1) || code=$?
    if [[ "$code" != 1 || "$request" != "$create$2" ]]; then
        echo "Unexpected simctl request for SIMULATOR_RUNTIME='$1' (exit $code): $request" >&2
        exit 1
    fi
}

check_runtime "" ""
check_runtime "iOS 27.0" "<iOS 27.0>"
