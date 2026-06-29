#!/bin/bash
set -e

echo "Checking dependencies..."
which distrobox
which curl && DL="curl" || (which wget && DL="wget" || exit 1)
if [ -z "$ENGINE" ]; then
    which podman && ENGINE="podman" || exit 1
elif [ "$ENGINE" = "docker" ]; then
    which docker || exit 1
fi
echo "OK."

if [ ! -f "Dockerfile" ]; then
    echo "Downloading Dockerfile..."
    WORKDIR=$(mktemp -d)
    if [ "$DL" = "curl" ]; then
        curl -sSL https://raw.githubusercontent.com/queenkjuul/plex-htpc/main/Dockerfile -o "$WORKDIR/Dockerfile"
    else
        wget https://raw.githubusercontent.com/queenkjuul/plex-htpc/main/Dockerfile -O "$WORKDIR/Dockerfile"
    fi
    echo "OK."
else
    WORKDIR=$(dirname "$(readlink -f "$0")")
fi

echo "Building podman image..."
echo "Using engine $ENGINE"
cd "$WORKDIR"
$ENGINE build -t plex-htpc -f Dockerfile .
echo "OK."

distrobox create --name plex-htpc --image plex-htpc --additional-flags "--device /dev/dri"
echo "OK."

echo -n "Installing shortcuts on host..."
distrobox enter plex-htpc -- distrobox-export --app "/opt/plex-htpc/meta/gui/plex-htpc.desktop"
echo "OK."

