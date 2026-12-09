# KFMod254: Killing Floor for Unreal Tournament 2004

This repo holds the built mod, ready to play: the same files as the share rars, with no source code. Every new build
lands here, and the updater brings your copy up to date by downloading only the files that changed. You don't have to
collect update rars anymore.

## What you need

- Unreal Tournament 2004 with the Editor's Choice Edition bonus content (the Steam version and the Editor's Choice and
  DVD editions all have it).
- Patch 3369, or the OldUnreal community patch.

## Installing

Pick one:

- **Download everything at once:** on this page, Code > Download ZIP (about 700 MB unpacked). Extract the
  `KFMod254` folder into your UT2004 folder, so it sits next to UT2004's own `System` folder, for example
  `C:\UT2004\KFMod254\`.
- **Let the updater fetch it:** make an empty `KFMod254` folder in your UT2004 folder, put
  [`Update KFMod254.bat`](KFMod254/Update%20KFMod254.bat) and [`kfupdate.ps1`](KFMod254/kfupdate.ps1) from this repo
  in it, and run `Update KFMod254.bat`. It downloads the whole mod.

Then run `Play KF.bat` in the `KFMod254` folder. `Readme.txt` there has the game types, settings and server setup.

## Updating

Run `Update KFMod254.bat` in your `KFMod254` folder. It checks your files against the newest build here, downloads the
ones that differ and checks each download before putting it in place. Close the game and the editor first: they lock
their files.

- `Update KFMod254.bat -Check` only lists what would change.
- If you edited a `.bat` or `.ini` file that came with the mod (`KFServer.bat`, say), the updater keeps yours and saves
  the new one next to it as `KFServer.bat.new`.
- Your settings (`System\KFMod254.ini`, `System\KFMod254User.ini`), your own maps and your logs are never touched.

## Linux

Same idea with [`update.sh`](KFMod254/update.sh) (needs `curl`, which most systems have):

- New install: make an empty `KFMod254` folder in your UT2004 folder, put `update.sh` from this repo in it and run
  `bash update.sh`. It downloads the whole mod.
- Update: run `bash update.sh` in your `KFMod254` folder. `bash update.sh --check` only lists what would change.

To play, start the game from your UT2004 `System` folder with `-mod=KFMod254`. Folder names are case-sensitive on
Linux, so keep it `KFMod254`.

## What's new

The top of `KFMod254\Readme.txt`, and the [Releases](https://github.com/yoyobatty/KFMod254/releases) page (one release per build).
