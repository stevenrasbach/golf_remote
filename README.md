# Golf Remote

Control PurePlay from your phone: mulligan, aim, club, tee position, flyover, heat map, scorecard and more. No walking back to the keyboard.

<img src="screenshot.png" width="300" alt="Golf Remote on a phone: a Mulligan button, aim arrows on a putting green, and picture buttons for each view">

## Install

1. On the PC that runs PurePlay, download **Golf-Remote-Setup.exe** from the [latest release](../../releases/latest) and run it.
2. If you see "Windows protected your PC", click **More info**, then **Run anyway**. The warning appears because the installer isn't signed.
3. If Windows Firewall asks, allow **private networks** so your phone can connect.
4. Scan the QR code with your phone, on the same Wi-Fi. There's no phone app to install. If PurePlay is in full screen, you may need to press **Alt+Tab** to see the QR code window.

<img src="connect.jpg" width="600" alt="The Golf Remote page on a simulator screen, showing a QR code, an address to type and a 4-digit code">

*Example only: your screen will show your own QR code, address and 4-digit code.*

On an iPhone, use Share, then **Add to Home Screen** to run it full screen.

## Use

- Start PurePlay, then tap a button on your phone. The remote brings PurePlay to the front and presses the matching keyboard shortcut.
- Hold an aim arrow to keep moving.
- **Skip player** and **R / L hand** need a second tap, so you can't hit them by accident.
- To stop it, use **Stop Golf Remote** on the QR page. To see that page again, open Golf Remote again.

## If something doesn't work

| Problem | Try this |
| --- | --- |
| Phone can't load the page | Check that both are on the same Wi-Fi (not a guest network) and that Golf Remote is allowed through Windows Firewall on private networks. |
| Can't see the QR code | If PurePlay is in full screen, press **Alt+Tab** to switch to the Golf Remote window. |
| "PurePlay window not found" | Start PurePlay first. |
| Phone says "sent" but nothing happens | If PurePlay runs as administrator, run Golf Remote as administrator too. |
| One button does the wrong thing | PurePlay's shortcuts may have changed. Press Tab in PurePlay to see the current ones, then edit the `BUTTONS` list in `golf_remote.py`. |

## Privacy

Golf Remote works only on your own network and sends nothing to the internet. Each installation makes its own private phone link, so don't share your QR code.

## Run or build from source

It's one Python file with no dependencies (Python 3.8 or later, Windows):

    py golf_remote.py

To build the installer, install Python 3 and [NSIS 3](https://nsis.sourceforge.io), then run `installer\build.bat`.

---

An unofficial fan project, not affiliated with or endorsed by PurePlay.
