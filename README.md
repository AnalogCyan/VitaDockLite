# VitaDock Lite
<img src="./teaser.png" align="center"/>

Yet another Vita Dock but instead of an entire Linux distro or a Docker container its a standalone utility

VitaDockLite is a bare-bones utility that is meant to be ran as a script in the background which automatically detects your PlayStation Vita(tm) console and streams the screen to your device of choice running the utility

VitaDockLite works very well with the latest version of `mpv` and I've personally tested it and got a constant 30/60fps on native resolution depending on the game's settings, and have been able to perfect a 9.5 star extreme song on Project Diva F2nd first try with no lag whatsoever

VDlite (for my hands sake) uses mpv on Linux and GStreamer on macOS to display the video output of the vita which we get via the `udcd_uvc.skprx` plugin (i recommend NOT using autoplugin/2)

Please note that a new fork of this dock will be created soon to add more features and be more polished as a GUI application that serves as a vita companion more than it being just a dock, while this project remains a minimal solution for those who dont need the extra features and just a simple streaming app

# Installation

The `install.sh` file will install everything alongside the dependencies (for Debian, Arch-based Linux distros, and macOS) which can be easily ran like so:
```
curl -sSL https://raw.githubusercontent.com/NekoMimiOfficial/VitaDockLite/main/install.sh | bash
```
please note that the app is installed to `~/.local/share/VDlite`
while the executable is a symlink found at `~/.local/bin`
make sure to add it to your path

-> if your distro isn't supported you can manually run the steps below:

### Linux
* clone the repo to `~/.local/share/VDlite`
* install `python3`, `pip3`, `mpv`, `v4l-utils`
* install pip dependencies:
> [ per user ] -> `pip3 install ~/.local/share/VDlite/pip/NekoMimi*.whl`
> you may need to add the `--break-system-packages` flag on newer Debian/Ubuntu systems (don't worry — it won't break any system packages as the NekoMimi module isn't packaged for any distribution)
* `chmod +x ~/.local/share/VDlite/VDockLite`
* add the executable to your path
-> I prefer to keep my local binaries at `~/.local/bin` so i create a symlink of the executable to the local bin folder
the bin folder is added to path and the symlink is created like so `ln -sf ~/.local/share/VDlite/VDockLite ~/.local/bin/VDockLite`

### Windows
* For now please wait until the new project "VitaDockPlus" is released

### Darwin (macOS)
* Install [Homebrew](https://brew.sh) if you haven't already
* Run the install script — it will automatically install all dependencies via Homebrew
* macOS is natively supported; no proxy script or dummy `v4l2-ctl` is needed

Or manually:
* `brew install python3 mpv git gstreamer gst-plugins-good gst-plugins-bad`
* Clone the repo to `~/.local/share/VDlite`
* `pip3 install --user ~/.local/share/VDlite/pip/NekoMimi*.whl`
* `chmod +x ~/.local/share/VDlite/VDockLite`
* `ln -sf ~/.local/share/VDlite/VDockLite ~/.local/bin/VDockLite`
* Add `~/.local/bin` to your PATH

VDlite detects the PSVita via `system_profiler` and uses GStreamer to stream it on macOS (mpv's ffmpeg-based input doesnt work with udcd_uvc on macOS, GStreamer uses the same native APIs as QuickTime and works great)

## ==============================

## Project info
So what's different about VDlite?

VDlite doesnt force the user to install a new OS on their raspberry pi nor does it require docker it's simply a standalone app that can coexist with your regular setup
VDlite is essentially a script meaning it can run in the background quietly and can be made to start on boot

### ToDo list:
found in the `changelog.md`

### Configuration
VDlite is configured via a file under `$HOME/.config/VDockLite/settings.conf` its well commented


### More ?
Have a question, feature request or simply want to chat?
Visit my lab on discord! `link in my public repo` or [here](https://github.com/NekoMimiOfficial/NekoMimiOfficial)

Made with <3 for the vita community :D
~NekoMimi
