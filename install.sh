#!/bin/bash

OS=$(uname -s)

if [ "$OS" = "Darwin" ]; then
    echo "Detected platform: macOS"

    if ! command -v brew &>/dev/null; then
        echo "Homebrew is required but not installed."
        echo "Install it from https://brew.sh and re-run this script."
        exit 1
    fi

    brew install python3 mpv git gstreamer gst-plugins-good gst-plugins-bad
    pip=1

else
    # Linux: detect distro
    distroIDP=$(cat /etc/*-release 2>/dev/null | grep ^ID=)
    distroID=$(echo "$distroIDP" | cut -d '=' -f2)
    distroIDLP=$(cat /etc/*-release 2>/dev/null | grep ^ID_LIKE=)
    distroIDL=$(echo "$distroIDLP" | cut -d '=' -f2)

    echo "Detected distribution: $distroID"
    echo "Detected ID-like: $distroIDL"

    installType=0

    if [ "$distroIDL" = "debian" ] || [ "$distroID" = "debian" ]; then
        installType=1
    fi

    if [ "$distroIDL" = "arch" ] || [ "$distroID" = "arch" ]; then
        installType=2
    fi

    if [[ $installType -eq 1 ]]; then
        sudo apt-get update
        sudo apt-get install -y python3 python3-pip git mpv v4l-utils
        pip=1
    elif [[ $installType -eq 2 ]]; then
        sudo pacman -Syu --noconfirm python python-pip git mpv v4l-utils
        pip=1
    else
        echo "Unsupported distribution :("
        pip=0
    fi
fi

# Install VDlite
if [[ $pip -eq 1 ]]; then
    mkdir -p ~/.local/share/VDlite
    mkdir -p ~/.local/bin
    git clone https://github.com/NekoMimiOfficial/VitaDockLite ~/.local/share/VDlite --depth 1

    # --break-system-packages is required on Homebrew Python (macOS) and newer Debian/Ubuntu;
    # it is safe here because NekoMimi is not packaged by any distribution
    pip3 install --user --break-system-packages ~/.local/share/VDlite/pip/NekoMimi*.whl

    chmod +x ~/.local/share/VDlite/VDockLite
    ln -sf "$HOME/.local/share/VDlite/VDockLite" "$HOME/.local/bin/VDockLite"
    echo "Installation completed!"
    echo "Add VDlite to your PATH by adding the following to your shell config (~/.bashrc, ~/.zshrc, etc.):"
    echo '  export PATH="$PATH:$HOME/.local/bin"'
fi
