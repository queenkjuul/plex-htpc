# Plex HTPC on Ubuntu 26.04 with full hardware accleration

Plex HTPC is sadly highly incompatible with Ubuntu 26.04, at least on AMD platforms, despite Plex "officially recommending the latest Ubuntu LTS version" on the HTPC download page. This is the case regardless of whether you use the Snap or the Flatpak:

- Snap package fails to use the GPU whatsoever, falling back on software OpenGL on top of software decoding, which can cause even relatively capable machines to struggle with smooth playback
- Flatpak can use the GPU for OpenGL, but not for hardware decoding. This generally results in smooth playback, but also results in excessive power consumption which can lead to fan noise, and may result in choppy playback on lower-end devices, especially in 4K

## The Solution

This repo provides a Dockerfile for building an Ubuntu 22.04-based image for use with Distrobox which enables Plex HTPC to run on Ubuntu 26.04 with full hardware acceleration on modern AMD systems.

## The Process

1. Build an Ubuntu 22.04 container with all of the libraries necessary to run Plex HTPC using the provided `Dockerfile`
2. Download the official Plex HTPC Snap and extract it into the container
3. Patch the Plex HTPC package to work in the 22.04 container:
   1. symlink `libxml2.so.7` to `libxml2.so.6` -- version 7 seems to be compatible-enough for Plex to work even though Plex was build for version 6
   2. Disable `LD_LIBRARY_PATH` overrides, forcing Plex HTPC to use container-provided (22.04) libraries
   3. Override `LIBVA_DRIVERS_PATH`, again to force Plex HTPC to use container-provided (22.04) drivers
   4. Modify the `plex-htpc.desktop` file to point to our in-container install path
4. Create a `distrobox`, uh, box, which runs `plex-htpc` and exports the Plex HTPC desktop entry to the host

At the end, you should have a Plex HTPC entry in your application menu, with fully functional hardware acceleration for both decoding and rendering.

## Requirements

- Ubuntu 26.04
- `git`
- `curl` or `wget`
- `distrobox`

## Installation

### The way that makes your uncle mad

`curl -sSL 'https://github.com/queenkjuul/plex-htpc/main/install-plex.sh' | bash`

_Be sure to read [the script](https://github.com/queenkjuul/plex-htpc/blob/main/install-plex.sh), and the [Dockerfile](https://github.com/queenkjuul/plex-htpc/blob/main/Dockerfile), before running! But I promise it's safe._

#### Docker Users

`distrobox` uses `podman` by default to manage containers. If you are instead using `docker`, prepend `ENGINE=docker` to the install command:

`ENGINE=docker curl -sSL 'https://github.com/queenkjuul/plex-htpc/main/install-plex.sh' | bash`

### The way with more steps

1. `git clone https://github.com/queenkjuul/plex-htpc`
2. `cd plex-htpc`
3. _Be sure to read [the script](https://github.com/queenkjuul/plex-htpc/blob/main/install-plex.sh), and the [Dockerfile](https://github.com/queenkjuul/plex-htpc/blob/main/Dockerfile), before running! Otherwise your uncle will get mad! But I promise it's safe._
4. `./install-plex.sh`

#### Docker Users

`distrobox` uses `podman` by default to manage containers. If you are instead using `docker`, prepend `ENGINE=docker` to the install command:

`ENGINE=docker ./install-plex.sh`
