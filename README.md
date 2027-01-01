# freeDeX

**Real Samsung DeX in a window on your Windows PC, even on devices that don't officially support it.**

freeDeX runs DeX on a virtual display and shows it on your PC using scrcpy. Samsung tried to hide DeX on cheaper devices, but I dug it out.

Tested on a Galaxy A15 running One UI 8.0. It may also work on other devices. Non-Samsung devices don't include DeX, so they would get their own Android desktop mode, if they have one.

## Screenshot

![freeDeX running Samsung DeX on a Galaxy A15](screenshots/samA15.webp)

## Requirements

- A Windows PC
- The latest release of [scrcpy](https://github.com/Genymobile/scrcpy/releases)
- An Android device and a USB data cable

## Setup

### 1. Install the files
Extract scrcpy, then copy the freeDeX files into the scrcpy folder.

### 2. Enable USB debugging
1. Go to **Settings > About device > Software information**.
2. Tap **Build number** seven times to unlock Developer options.
3. Open **Settings > Developer options** and turn on **USB debugging**.
4. Connect your device to the PC and tap **Allow** on the prompt.

> On Samsung devices, **Auto Blocker** may block this. If so, turn it off under
> **Settings > Security and privacy**.

### 3. Prepare your device (one time only)
With your device connected, double-click **`setup.bat`** in the scrcpy folder, and choose `1. Enable desktop mode settings`. Your device will reboot when it's done.

<details>
<summary>Prefer to run the commands yourself?</summary><br>

Double-click `open_a_terminal_here.bat`, then run these one at a time:

```
adb shell settings put global enable_freeform_support 1
adb shell settings put global force_desktop_mode_on_external_displays 1
adb shell settings put global force_resizable_activities 1
adb shell settings put global enable_non_resizable_multi_window 1
adb reboot
```

</details>

### 4. Launch
Once the device has rebooted, unlock it and double-click **`freeDeX.bat`**.

You can also run `freedex` from a terminal in the scrcpy folder.

## Troubleshooting

- **Device not found:** run `adb devices`. If the list is empty, try another cable or USB port.
- **Device shows as `unauthorized`:** unlock your device and accept the debugging prompt.
- **`freedex` not recognized in PowerShell:** run `.\freedex` instead.

## Uninstall / undo

To remove the settings added during setup, double-click **`setup.bat`** in the scrcpy folder, and choose `2. Delete desktop mode settings`. Your device will reboot when it's done.

<details>
<summary>Prefer to run the commands yourself?</summary><br>

Double-click `open_a_terminal_here.bat`, then run these one at a time:

```
adb shell settings delete global enable_freeform_support
adb shell settings delete global force_desktop_mode_on_external_displays
adb shell settings delete global force_resizable_activities
adb shell settings delete global enable_non_resizable_multi_window
adb reboot
```

</details>

When you're finished, you can turn USB debugging off and Auto Blocker back on.

## General scrcpy controls
## Controls

<details>
<summary><b>Navigation & Device Buttons</b></summary>

`ALT + H`: Home  
`ALT + B`: Back  
`ALT + Backspace`: Back  
`ALT + S`: Multi-tasker (Recent Apps / App Switch)  
`ALT + M`: Menu / Unlock screen  
`ALT + P`: Power button  
`ALT + O`: Turn physical screen off (keep mirroring)  
`ALT + SHIFT + O`: Turn physical screen on  
`ALT + UP`: Volume Up  
`ALT + DOWN`: Volume Down  
`ALT + R`: Rotate device screen  

</details>

<details>
<summary><b>Notification & Settings Panels</b></summary>

`ALT + N`: Expand notification panel  
`ALT + N + N`: Expand quick settings panel (hold ALT, double-press N)  
`ALT + SHIFT + N`: Collapse notification/settings panels  

</details>

<details>
<summary><b>Window & Display</b></summary>

`ALT + F`: Toggle fullscreen (or `F11`)  
`ALT + G`: Resize window to 1:1 (pixel-perfect)  
`ALT + W`: Resize window to remove black borders  
`ALT + LEFT`: Rotate window view left  
`ALT + RIGHT`: Rotate window view right  
`ALT + SHIFT + LEFT`: Flip window horizontally  
`ALT + SHIFT + RIGHT`: Flip window horizontally  
`ALT + SHIFT + UP`: Flip window vertically  
`ALT + SHIFT + DOWN`: Flip window vertically  

</details>

<details>
<summary><b>Stream & Session</b></summary>

`ALT + Q`: Quit / close scrcpy  
`ALT + Z`: Pause / freeze video playback  
`ALT + SHIFT + Z`: Resume video playback  
`ALT + SHIFT + R`: Reset / restart video capture  
`ALT + I`: Enable/disable FPS counter in terminal  

</details>

<details>
<summary><b>Clipboard & Input</b></summary>

`ALT + C`: Copy to clipboard (Android 7+)  
`ALT + X`: Cut to clipboard (Android 7+)  
`ALT + V`: Sync computer clipboard to device and paste (Android 7+)  
`ALT + SHIFT + V`: Inject computer clipboard text as raw keystrokes  
`ALT + K`: Open Android hardware keyboard settings (UHID/AOA mode)  
`ALT` (tap alone): Release captured mouse cursor (UHID mouse mode)  

</details>

<details>
<summary><b>Camera Mode</b></summary>

`ALT + T`: Turn camera torch/flashlight on (`--video-source=camera`)  
`ALT + SHIFT + T`: Turn camera torch/flashlight off  

</details>

<details>
<summary><b>Mouse & Touch Gestures</b></summary>

`Left-Click`: Tap / Touch  
`Right-Click`: Back (when screen is on) / Turn screen on (when screen is off)  
`Middle-Click`: Home  
`4th Mouse Button`: Multi-tasker (Recent Apps)  
`5th Mouse Button`: Expand notification panel (double-click for quick settings)  
`Scroll Wheel`: Scroll vertically / horizontally  
`CTRL + Left-Click & Drag`: Pinch-to-zoom and rotate from screen center  
`SHIFT + Left-Click & Drag (Vertical)`: Two-finger vertical tilt/swipe  
`CTRL + SHIFT + Left-Click & Drag (Horizontal)`: Two-finger horizontal tilt/swipe  
`Double-Click Window Border`: Remove black borders  

</details>


## Credits

Built on [scrcpy](https://github.com/Genymobile/scrcpy). Not affiliated with or endorsed by Samsung.
