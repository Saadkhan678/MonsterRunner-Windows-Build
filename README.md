# Monster Runner

Switch lanes, jump over obstacles, and fast-fall to line up your next move. This is the **Windows 64-bit playtest** prepared for Game Con at Techfest ’26, held at NED University on 20 October 2026.

**[Download Monster Runner for Windows](https://github.com/Saadkhan678/MonsterRunner-Windows-Build/releases/latest/download/MonsterRunner-Windows-x64.zip)** · [Watch the 30-second trailer](30%20sec%20trailer.mp4) · [Release notes and checksum](https://github.com/Saadkhan678/MonsterRunner-Windows-Build/releases/latest)

## Play

1. Download the Windows ZIP and choose **Extract All** in File Explorer.
2. Open the extracted **MonsterRunner-Windows** folder.
3. Double-click **MonsterRunner.exe**. No installer or Unity Editor is required.

Keep the executable, DLLs, and folders together. If Windows reports a missing file, extract the whole ZIP again into a new folder.

## Controls

| Action | Keyboard | Gamepad |
| --- | --- | --- |
| Change lane | A / D or ← / → | D-pad left / right |
| Jump | W, ↑ or Space | A |
| Fast fall | S or ↓ | D-pad down |
| Pause | Esc or P | Start |
| Toggle music | M | |
| Next track | N | |

Use the arrows on the main menu or pause screen to choose **Auto** for level themes, **Shuffle all** for continuous playback, or a single track to loop.

Progress is saved for your Windows user account. On the main menu, **F11** unlocks all levels and **F12 resets your progress**.

## About this archive

This repository contains the compiled Unity player and two videos. The individual commits record the import of the finished build. The Unity editor project and source scripts are not included.

To package a local copy, run `./package.ps1` in PowerShell from the repository root with an empty `dist` folder. The script creates the portable ZIP and its SHA-256 checksum in `dist`, leaving both videos out of the download.

[Report a playtest issue](https://github.com/Saadkhan678/MonsterRunner-Windows-Build/issues/new) with the level, what happened, and your PC specs.
