FROM python:3.14-slim-trixie

# Hindari prompt interaktif saat apt install
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies sistem via apt
RUN apt-get update && apt-get install -y \
    git \
    p7zip-full \
    python3-wxgtk4.0 \
    grub2-common \
    grub-pc-bin \
    parted \
    dosfstools \
    ntfs-3g \
    sudo \
    build-essential \
    pkg-config \
    libgtk-3-dev \
    libjpeg-dev \
    libtiff-dev \
    libsdl2-dev \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir WoeUSB-ng

CMD ["/bin/bash"]