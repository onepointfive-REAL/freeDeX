# freeDeX
A DeX screen for windows. Works on unsupported devices. (like the Galaxy A15, tested on One UI 8.0)

Samsung tried to hide DeX on cheaper devices, but I dug it out.

Get the latest copy of scrcpy and add the freeDeX files to scrcpy.

Enable USB debugging.

Prep phone for DeX windows (in the scrcpy folder, using CMD, run one at a time):
```
adb shell settings put global enable_freeform_support 1
adb shell settings put global force_desktop_mode_on_external_displays 1
adb shell settings put global force_resizable_activities 1
adb shell settings put global enable_non_resizable_multi_window 1
adb reboot
```

Wait for device to reboot then run `freedex` in the scrcpy terminal.

freeDeX may work on non Samsung devices.
