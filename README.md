# KFMod254: Killing Floor for Unreal Tournament 2004

This repo holds the built mod, ready to play: the same files as the share rars, with no source code. Every new build
lands here, and the updater brings your copy up to date by downloading only the files that changed. You don't have to
collect update rars anymore.

## What you need

- Unreal Tournament 2004 with the Editor's Choice Edition bonus content (the Steam version and the Editor's Choice and
  DVD editions all have it).
- Patch 3369, or the OldUnreal community patch.

## Install or update: one file

1. Download **[Update.KFMod254.bat](https://github.com/yoyobatty/KFMod254/releases/latest/download/Update.KFMod254.bat)**.
2. Double-click it.

That's it. It finds your UT2004 folder by itself (Steam, CD/DVD, or the usual folders) and asks only if it finds more
than one. With no KFMod254 yet it downloads the whole mod (about 700 MB). With an older KFMod254, from the rars or
anywhere else, it downloads only the files that changed. Then play with `Play KF.bat` in the `KFMod254` folder.

After the first run the updater lives in your `KFMod254` folder: double-click `Update KFMod254.bat` there whenever a new
build comes out. Close the game and the editor first: they lock their files.

Windows may say "Windows protected your PC" the first time, because the file comes from the internet. Click
**More info**, then **Run anyway**. The updater is plain text: open it in Notepad to see what it does.

Good to know:

- `Update KFMod254.bat -Check` only lists what would change.
- If you edited a `.bat` or `.ini` file that came with the mod (`KFServer.bat`, say), the updater keeps yours and saves
  the new one next to it as `KFServer.bat.new`. The first time it runs in an install from the rars it can't tell your
  edits from an older build's file: it puts the new one in place and keeps yours as `KFServer.bat.old`.
- Your settings (`System\KFMod254.ini`, `System\KFMod254User.ini`) stay yours. When a build needs something new in
  them (a new package, a new setting, a new default key bind), the updater adds just that and tells you what it
  changed. Anything you changed yourself stays as you set it, and the file as it was before is kept as `.ini.old`.
- Your own maps and your logs are never touched.

Prefer it by hand? Code > Download ZIP on this page, and extract the `KFMod254` folder into your UT2004 folder, next
to UT2004's own `System` folder (for example `C:\UT2004\KFMod254\`).

## Test builds

`Update KFMod254.bat` gets the normal build, the one servers should run. New stuff goes out as a test build first. Those
come out more often and can have bugs.

To try one, double-click `Update KFMod254 Dev.bat` in your `KFMod254` folder. It's also in the downloads of every
Pre-release on the [Releases](https://github.com/yoyobatty/KFMod254/releases) page. To go back, run `Update KFMod254.bat`.

Everyone on a server needs the same build, so go back to the normal one before you join a server that runs it.

## Linux

Same idea with [`update.sh`](KFMod254/update.sh) (needs `curl`, which most systems have). Put it in your UT2004 folder
(a new install: KFMod254 gets made there) or in your `KFMod254` folder, and run `bash update.sh`.
`bash update.sh --check` only lists what would change. After the first run, update with `bash update.sh` in your
`KFMod254` folder. `bash update.sh --dev` gets the newest test build.

To play, start the game from your UT2004 `System` folder with `-mod=KFMod254`. Folder names are case-sensitive on
Linux, so keep it `KFMod254`.

## What's new

The top of `KFMod254\Readme.txt`, and the [Releases](https://github.com/yoyobatty/KFMod254/releases) page (one release per build, test builds are marked Pre-release).
