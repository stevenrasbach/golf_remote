# Pureplay Golf Remote

Control PurePlay from your phone: mulligan, aim, club, tee position, flyover, heat map, scorecard and more. No walking back to the keyboard.

<img src="screenshot.png" width="300" alt="Pureplay Golf Remote on a phone: a Mulligan button, aim arrows on a putting green, and picture buttons for each view">

## [⬇ Download Pureplay Golf Remote for Windows](https://github.com/stevenrasbach/Pureplay-Golf-Remote/releases/latest/download/Golf-Remote-Setup.exe)

![Total downloads](https://img.shields.io/github/downloads/stevenrasbach/Pureplay-Golf-Remote/total?label=downloads&color=2e7d32)

Never used GitHub? No problem. It's just the website where this program is kept. You don't need an account, and you can ignore the list of files at the top of this page.

## How to install it, step by step

**You need:** the Windows PC that runs PurePlay, your phone, and both on the same Wi-Fi or home network. There's nothing to install on your phone.

### Part 1: Put it on your golf PC

Do these steps on the PC that runs PurePlay, not on your phone.

1. **Download it.** Click the big **Download Pureplay Golf Remote for Windows** link above. A file called `Golf-Remote-Setup.exe` goes into your **Downloads** folder.
   - If your browser says the file isn't commonly downloaded, choose **Keep**. In Edge, you may need to click the **...** next to the file first, then **Keep**, then **Keep anyway**.
2. **Open it.** Go to your **Downloads** folder and double-click `Golf-Remote-Setup.exe`.
3. **Get past the blue warning, if you see one.** Windows may say "Windows protected your PC". Click **More info**, then **Run anyway**. Windows shows this for small, free programs that haven't paid for a publisher certificate. Only do this if you downloaded the file from this page.
4. **Install it.** Click **Install**. When it's done, leave **Open Pureplay Golf Remote now** ticked and click **Finish**. Tick **Add a desktop shortcut** too if you want an icon on your desktop.
5. **Let your phone in.** If Windows asks about the firewall or network access, click **Allow**. If there are boxes to tick, tick **Private networks**. Without this, your phone can't connect.

A page with a square QR code now opens on your PC. It looks like this:

<img src="connect.jpg" width="600" alt="The Pureplay Golf Remote page on a simulator screen, showing a QR code, an address to type and a 4-digit code">

*This picture is only an example. Scan the code on your own screen, not this one.*

**Don't see it?** If PurePlay is in full screen, it may be hiding the page. Hold **Alt** and press **Tab** until you get to the Pureplay Golf Remote window.

### Part 2: Connect your phone

1. Make sure your phone is on **Wi-Fi**, on the same network as the PC.
2. Open your phone's **Camera** and point it at the QR code on your PC screen.
3. Tap the link that pops up. The golf buttons appear on your phone.

**Camera not working?** Open Safari or Chrome on your phone, type the address shown next to the QR code, then enter the 4-digit code.

### Part 3: Play

1. Start PurePlay and begin a round.
2. Tap a button on your phone. That's it!

### Next time

Open **Pureplay Golf Remote** on your PC from the Start menu or desktop shortcut, then open the same page on your phone.

To keep it handy on your phone like an app:

- **iPhone:** in Safari, tap **Share**, then **Add to Home Screen**.
- **Android:** in Chrome, tap the **three dots**, then **Add to Home screen**.

If the saved page stops working one day, scan the QR code again.

### Getting updates

1. On your PC, open **Pureplay Golf Remote** so the QR code page shows.
2. Click **Check for updates** in the bottom left corner.
3. If there's a new version, click **Update now**. Pureplay Golf Remote closes, updates and comes back by itself. Your phone stays connected to the same link.

**Don't see that button?** You have version 1.0.0, the first one. Follow Part 1 again to download and install the new version over it. After that, you can update with the button.

### To remove it

On your PC, open **Settings**, then **Apps**, then **Installed apps** (**Apps & features** on Windows 10). Find **Pureplay Golf Remote** and choose **Uninstall**.

## Use

- Start PurePlay, then tap a button on your phone. The remote brings PurePlay to the front and presses the matching keyboard shortcut.
- Hold an aim arrow to keep moving.
- **Skip player** and **R / L hand** need a second tap, so you can't hit them by accident.
- To stop it, use **Stop Pureplay Golf Remote** on the QR page. To see that page again, open Pureplay Golf Remote again.

## If something doesn't work

| Problem | Try this |
| --- | --- |
| Phone can't load the page | Check that Pureplay Golf Remote is open on the PC, and that your phone is on the same Wi-Fi (not a guest network, and not using mobile data). Then check the firewall: in the Start menu, search for **Allow an app through Windows Firewall** and make sure **Pureplay Golf Remote** is ticked for **Private**. |
| Can't see the QR code | If PurePlay is in full screen, press **Alt+Tab** to switch to the Pureplay Golf Remote window. |
| "PurePlay window not found" | Start PurePlay first. |
| Phone says "sent" but nothing happens | PurePlay may be running as administrator. If so, stop Pureplay Golf Remote, then right-click its icon and choose **Run as administrator**. |
| One button does the wrong thing | PurePlay's shortcuts may have changed. Press Tab in PurePlay to see the current ones, then edit the `BUTTONS` list in `golf_remote.py`. |

## Privacy

Pureplay Golf Remote works on your own network. It uses the internet only when you click **Check for updates**, and then only to contact GitHub, where this program is kept.

## For programmers: run or build from source

It's one Python file with no dependencies (Python 3.8 or later, Windows):

    py golf_remote.py

To build the installer, install Python 3 and [NSIS 3](https://nsis.sourceforge.io), then run `installer\build.bat`.

## License

Free to use, change and share under the [MIT License](LICENSE).

---

An unofficial fan project, not affiliated with or endorsed by PurePlay.
