FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    ffmpeg \
    gzip \
    libasound2 \
    libavcodec-extra \
    libavformat-extra \
    libegl-mesa0 \
    libegl1 \
    libegl1-mesa \
    libgl-dev \
    libgl1 \
    libgl1-mesa-dri \
    libgl1-mesa-glx \
    libglvnd-dev \
    libglx-mesa0 \
    libkeyutils1 \
    liblcms2-2 \
    libminizip1 \
    libnss3 \
    libpci3 \
    libpulse0 \
    libsnappy1v5 \
    libwebpdemux2 \
    libwebpmux3 \
    libx11-xcb1 \
    libxcb-icccm4 \
    libxcb-image0 \
    libxcb-keysyms1 \
    libxcb-randr0 \
    libxcb-render-util0 \
    libxcb-render0 \
    libxcb-shape0 \
    libxcb-shm0 \
    libxcb-sync1 \
    libxcb-util1 \
    libxcb-xfixes0 \
    libxcb-xinerama0 \
    libxcb-xkb1 \
    libxkbcommon-dev \
    libxkbcommon-x11-0 \
    libxkbcommon0 \
    libxkbfile1 \
    libxrender1 \
    libxslt1.1 \
    libxtst6 \
    libzstd1 \
    mesa-utils \
    mesa-vulkan-drivers \
    sed \
    snapd \
    squashfs-tools \
    sudo \
    unzip \
    xz-utils \
    zip \
    zlib1g \
    && rm -rf /var/lib/apt/lists/*

RUN snap download plex-htpc && unsquashfs -d /opt/plex-htpc plex-htpc*.snap

RUN sed -i 's|export LD_LIBRARY_PATH=.*| # &|' /opt/plex-htpc/Plex.sh

RUN sed -i '/#!/a \
export LIBVA_DRIVERS_PATH=/usr/lib/x86_64-linux-gnu/dri' /opt/plex-htpc/Plex.sh

RUN ln -s /usr/lib/x86_64-linux-gnu/libwebp.so.7 /opt/plex-htpc/lib/libwebp.so.6 && \
    sed -i 's|^Icon=.*|Icon=/opt/plex-htpc/meta/gui/icon.png|' /opt/plex-htpc/meta/gui/plex-htpc.desktop && \
    sed -i 's|^Exec=.*|Exec=/opt/plex-htpc/Plex.sh|' /opt/plex-htpc/meta/gui/plex-htpc.desktop