#!/bin/bash -eu
if ! command -v juju > /dev/null; then
    echo "ERROR: Juju is not installed or not in PATH. Please install juju and try again." >&2
    exit 1
fi

if ! controller_error=$(juju show-controller 2>&1 > /dev/null); then
    echo "ERROR: Unable to connect to the current Juju controller." >&2
    echo "Bootstrap one with 'juju bootstrap <cloud> <controller>', or select an existing controller with 'juju switch <controller>:'." >&2
    echo "Juju error: $controller_error" >&2
    exit 1
fi

MOD_DIR=$(realpath $(dirname $0))
. $MOD_DIR/common/helpers
. $MOD_DIR/pipeline/00setup
. $MOD_DIR/pipeline/01import-config-defaults
. $MOD_DIR/pipeline/02configure
. $MOD_DIR/pipeline/03build
# Ensure no unrendered variables
out="`grep -r __ $MOD_DIR/b/${MASTER_OPTS[BUNDLE_NAME]} --exclude=config \
        --exclude-dir=p| egrep -v '^.*#'`" || exit 0
echo -e "ERROR: there are unrendered variables in your bundle:\n$out"
exit 1
