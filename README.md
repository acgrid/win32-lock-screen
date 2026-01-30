# Win32 (11) Screen Locker

Lock and turn off screen in a click, designed for Windows 11 style taskbar. Shall be usable for any Win32 targets.

## Script based on PowerShell and VBS
Run `script/make-shortcut.vbs` for a shortcut resident in the same folder and pin it to taskbar.

## Executable built by native C
Having a building environment (installed by node.js additional tools is sufficient) and run `nmake`, pin the produced `lockscreen.exe` to taskbar.
Optionally have a `lock.ico` file in the directory, it will compile with your provided one.

## Behaviour

Lock your PC instantly and turn off screen in 2 seconds (by default, can be tweaked by first command line argument).
