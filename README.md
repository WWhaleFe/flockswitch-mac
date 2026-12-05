# flockswitch for macOS

**English** · [한국어](README.ko.md)

## Administrator permission for text, image and file sharing

Settings > Clipboard & files has three independent switches. Turning any item on always asks for this computer's administrator password, including on a sub. Turning it off is immediate; its administrator record remains, and turning it on again asks again. Text sharing also needs permission now. Computers that already had clipboard sharing on and had accepted the network notice keep their text permission until text sharing is turned off. Image and file sharing starts off. The master must also enable each shared item. Turning text off leaves image and file sharing available.

IT administrators can allow all three items without the app using the commands below. Set any value to `false` to deny it. The folder and `policy.toml` must be root-owned and not writable by group or others (folder 755, file 644). To revoke the administrator record, set the relevant value to `false` using the same commands, or remove `policy.toml` with administrator privileges.

```sh
sudo mkdir -p "/Library/Application Support/flockswitch"
printf 'text = true\nfiles = true\nimages = true\n' | sudo tee "/Library/Application Support/flockswitch/policy.toml" > /dev/null
sudo chown -R root:wheel "/Library/Application Support/flockswitch"
sudo chmod 755 "/Library/Application Support/flockswitch"
sudo chmod 644 "/Library/Application Support/flockswitch/policy.toml"
```


## Received files and appearance

In Clipboard & files, received images can be pasted into Finder as PNG files. Preview, Notes and other image apps still get the image. The indented switch under image sharing controls this locally without administrator approval.

Received files folder can be changed on each computer, including subs; the default is Downloads/flockswitch. Open folder and Use default are always available in the row (Use default is disabled at the default). Files and PNGs wait here as temporary copies: pasting copies them to the destination. Only the last 20 receipts are kept, and only files saved by flockswitch are automatically deleted. Changing the folder affects future receipts. Paste anything you want to keep into another folder. Last received remains available; the What is sent card has been removed.

General > Theme selects System, Light or Dark and applies immediately to every app-drawn egui window. System follows macOS appearance. The choice is included in settings backups and returns to System on reset.


## 2.0: network sharing and Logitech switching

flockswitch 2.0 shares a mouse, keyboard and clipboard (text, images and files) between your own computers on a trusted local network. Choose a master, pair up to three subs by confirming the matching code, and arrange them in Network settings. Input travels over authenticated TLS 1.3; allow Accessibility and Input Monitoring on macOS. Network sharing starts off and requires accepting the network notice.

The refreshed settings window keeps Logitech Easy-Switch buttons, channels, shortcuts, wheel mode, haptics and cursor effects. Screen edges have one owner: enabling network sharing turns off Logitech edge switching; enabling Logitech edges pauses network edge crossing. Button and shortcut switching still work.

**2.1** adds a layout map (place your computers like they sit on your desk; subs placed side by side cross to each other directly), a per-computer switch for using one computer's mouse and keyboard on the others, clipboard sharing between subs, key rules per pair of systems (Network → Keyboard: modifier mapping, Korean/English keys, Hanja, navigation keys, screen capture), **Find connections again**, and reconnecting by itself after sleep or unlock. The settings window is one fixed-size window with a sidebar.

2.0 replaces 1.x as `flockswitch.app`, keeps `~/Library/Application Support/flockswitch/` settings and the `flockswitch` login item, and uses the existing GitHub update channel. Backups remain in `~/Documents/flockswitch`. Install the new app in the same Applications location as the old one. On the first upgrade, macOS may require granting permissions again because the app now has a fixed signing identity; use the permission recovery controls in Settings. Local network input stays between paired computers; see [PRIVACY.md](PRIVACY.md).

The Logitech channel workflow described below remains available independently of network sharing.

Press one mouse button and move your Logitech mouse **and** keyboard to another computer together.

flockswitch turns buttons of an MX Master mouse - the wheel mode-shift button, the gesture button and/or the wheel click (pressing the wheel) - into an Easy-Switch key. When you press one, every device in your group (keyboard, other mice) switches to the same Easy-Switch channel, then the mouse follows. It needs no network between the computers, so it works where Logitech Flow cannot (guest/public or locked-down networks).

This repository is the macOS version. The others live in [flockswitch-windows](https://github.com/WWhaleFe/flockswitch-windows), [flockswitch-linux](https://github.com/WWhaleFe/flockswitch-linux) and [flockswitch-android](https://github.com/WWhaleFe/flockswitch-android); all of them switch the same way and can be mixed.

> Not affiliated with Logitech. "Logitech", "MX Master", "Easy-Switch", "Bolt" and "Unifying" are trademarks of Logitech.

## Supported mice

flockswitch was built and tested with the **MX Master 3** and **MX Master 4**. Other Logitech mice with the same buttons (HID++ 2.0 *Change Host* and reprogrammable controls) may work but have **not been tested yet**; testing them is planned. Reports on other mice are welcome.

## How it works

flockswitch talks HID++ directly to the Logi Bolt / Unifying receiver (or a Bluetooth-connected device):

1. It diverts the buttons you turn on (controls `0x00C4` wheel mode-shift, `0x00C3` gesture, `0x0052` wheel click) so presses come to flockswitch.
2. On a press it sends *Change Host* (feature `0x1814`) to the group devices first, then to the mouse.
3. When the devices come back, it notices the link notification and diverts the button again.

Install flockswitch on **every** computer you switch between (flockswitch-windows on Windows PCs), and pair each device to the same channel number on each computer (e.g. channel 1 = Windows PC, channel 2 = Mac).

## Download

With [Homebrew](https://brew.sh):

```sh
brew install --cask wwhalefe/tap/flockswitch
```

This puts `flockswitch.app` in Applications and the `flockswitch` command on your PATH; `brew update && brew upgrade --cask flockswitch` updates it (on a Mac `--cask` is required). On Homebrew 6 or newer, if it says `Refusing to load … from untrusted tap wwhalefe/tap`, run once: `brew trust --cask wwhalefe/tap/flockswitch`. It starts by itself after installing or upgrading, with no security prompt.

flockswitch also updates itself: when it finds a new version (at start and every 24 hours) it downloads it, checks it against the SHA-256 checksums published with the release, puts it in place of the app and restarts. Turn off **Install updates automatically** in Settings → General to install only when you press **Update now** (`set auto_update false`). **Check now** (in Settings or the ⇄ menu) only looks; when it finds a new version, **Update now** installs it in the background whatever that setting. If the app cannot be replaced where it is (a folder it may not write to), Update now saves the new version to Downloads instead. A Homebrew install then still reports the old version to `brew`, which is harmless: the next `brew upgrade --cask flockswitch` simply installs it again.

Or get the latest build from [Releases](../../releases).

1. Unzip `flockswitch-macos-arm64-<version>.zip` and move `flockswitch.app` to Applications (Apple silicon).
2. The first time, **right-click → Open → Open** (or System Settings → Privacy & Security → *Open Anyway*).
3. An ⇄ icon appears in the menu bar; flockswitch has no Dock icon.

## Use

The ⇄ menu shows the status, turns switching on or off, checks for updates, opens a report to the developer, and opens **Settings…** - one window of a fixed size with a sidebar of pages (Network: Connection and layout, Crossing, Keyboard, Clipboard & files, This computer; Logitech: Button switching, Shortcut switching, Edge switching, Devices; App: Effects, General). A page that is longer than the window scrolls inside it; every change applies at once (choosing Settings… again brings it back to the front). The card at the foot of the sidebar says where the mouse is (the lime dot means it is on this Mac), what the network is doing and which device is the master mouse.

- **Connection and layout**: the sharing switch (after accepting the cautions), this computer's role (master or sub, changeable while no computer is paired), pairing with the matching six digits, nearby computers and adding one by IP, the paired computers (link and delay, a switch for using that computer's mouse and keyboard on the others, **Unpair**, and **Pause connection** that keeps the pairing but stops connecting, shown dimmed), **Find connections again** (flockswitch also reconnects by itself after sleep or unlock), and the layout map: on the master click a computer, then an empty cell of the 6 x 4 grid, one tile per monitor (click a tile, then an empty cell, to move that monitor) to move it; subs placed side by side cross to each other directly; a sub sees the master's layout, locked. The macOS permission card (Accessibility, Input Monitoring) and a note when the background app is not running show here too
- **Crossing**: the wait before crossing (with the countdown chosen in Effects), crossing only while ⌃ is held, showing the cursor on arrival, and the return shortcut ⌃⌥⇧Q
- **Keyboard** (**When switching OS**): for each pair of systems and direction (a Mac with Windows, Linux or Android), how modifier keys are matched (by function, by position, or left as they are) with a mapping table you can change key by key, which keys switch Korean/English and what the other system understands, Caps Lock held long as a real Caps Lock, the Hanja key, navigation keys (line, word, document, delete) and screen capture shortcuts. A sub may edit too; its change goes to the master. A short compatibility guide with details sits under the rules (Shift+Space switches Korean/English from any computer by default). **Compare keys by system** shows what each system calls what. The 2.0 Cmd/Ctrl, Caps Lock, Shift+Space and Hangul-key switches are these rules now (existing settings carry over)
- **Clipboard & files**: share text, images and files with the cursor, share between subs through the master, the received folder and the last file received, and the progress of a transfer
- **This computer**: the role (to be changed in Connection and layout), name, port, IP addresses and device ID
- **Button switching**: on/off, and per button (wheel mode-shift, gesture, wheel click - several can be on): the channel it goes to - one channel, chosen on each computer since settings are kept per computer; this Mac's own channel is shown but cannot be chosen. The gesture button can also switch by holding it and moving the mouse up, down, left or right, each direction with its own channel (the cursor stays still while the button is held). With the wheel mode-shift button switching, **Restore the wheel mode on return** (on by default, `set keep_wheel_mode`) puts the wheel back to the ratchet or free-spinning mode it had on this computer when the mouse comes back: on a device where flockswitch has not taken the button yet (just after the mouse arrives there, e.g. on Android), a press flips the wheel instead.
- **Shortcut switching**: keyboard shortcuts, one per channel (⌃⌥1 / ⌃⌥2 / ⌃⌥3 until you change them), pressed on any keyboard. They send the group and the master mouse to that channel. Only devices on this Mac can be moved, so a keyboard that does not move along (a wired one, say) can send them away but not bring them back - press the shortcut on the other computer for that. No extra permission is needed. A shortcut is ⌃, ⌥ or ⌘ (⇧ may be added) with a number or letter, or an F key; combinations macOS uses (⌘Q, ⌘W, ⌘H, ⌘M, ⌘⇧3/4/5 and so on) are refused, and one another app has taken is reported. The ⓘ next to the title lists all this.
- **Edge switching**: rest the cursor against an outer edge of the screen for a moment (0.3 to 2 s, your choice) and the group and the master mouse go to the channel set for that side. No network: each computer watches its own screen, so turn it on on every computer and give each side the channel of the computer that stands there. While it waits an effect runs down near the cursor (set in Effects: ring, semicircle, bar, pulse, laser, vortex, scan, liquid, or random), each effect with its own colour and size, and its own direction (ring, semicircle, bar) and shrink-away (ring, semicircle); random takes a different effect each time in its own colour and size, with a random direction and shrink-away. You can also require Control to be held. When the mouse comes back, the cursor appears at the edge it left by. The corners do not count, and with several displays an edge that continues onto another display does not switch.
- **Devices**: the master mouse, and the devices that move along (Bolt, Unifying and Bluetooth devices can be mixed; devices on another computer are listed too)
- **Effects**: the countdown effect, find the cursor (a pulse ring, radar or spotlight from a shortcut, on arrival from another computer, or by shaking the mouse - for 0.5 to 2 s without a pause, optionally only while ⌃, ⌥, ⇧ or ⌘ is held; macOS's own cursor enlargement and flockswitch's highlight appear together), and haptics on an MX Master 4 (a summary and the **Haptics Settings…** window: on/off, strength, waveforms, pulses that rise towards the switch)
- **General**: theme (System, Light or Dark), language (Korean or English; the first run follows the system), start at login, updates (check for a new version, install it automatically, or **Update now**, which downloads, checks the SHA-256 checksum, installs and restarts at once), settings backup (below), report to the developer, reset, and uninstall

flockswitch is meant to run alongside Logi Options+. Before setting it up, set each button you turn on to **No action** in Options+, so pressing it does not also run an Options+ action. When flockswitch quits or a button is turned off, the button is put back exactly as it was (including Options+'s own setting).

Command line: `/Applications/flockswitch.app/Contents/MacOS/flockswitch help` (`list`, `switch <N>`, `set <key> <value>`, `run`; e.g. `set hotkeys true`, `set hotkey.2 ctrl+alt+2`, `set edge.ring.color #FF3B30`, `set edge.bar.direction both`).

Settings live in `~/Library/Application Support/flockswitch/`.

**Settings backup** (Settings → General): **Save** writes the current settings to `~/Documents/flockswitch/flockswitch-settings-<computer>-<date-time>.toml`, **Load…** lists the files there (newest first) and, after you confirm, replaces every setting with the chosen file's, **Manage…** renames or deletes them (deleted files go to the Trash), and **Open folder** shows the folder in Finder. Up to 10 files are kept (every .toml file in the folder counts, shown as e.g. 3/10); with 10 there, Save asks you to delete or tidy some up first. The file is the same on macOS, Windows and Linux, so copy it to another computer's Documents/flockswitch and load it there; settings that computer does not have are skipped, and a file that is not a flockswitch settings file is refused. Channels differ from computer to computer, so check them after loading on another one.

If something does not work, use ⇄ menu → **Report to the developer…** (or Settings → General), or open a [problem report](../../issues/new/choose) with the output of `flockswitch list`.

## Uninstall

1. Open **Settings…** → **Uninstall flockswitch…** → **Uninstall**. This puts the mouse button back to normal, removes start-at-login and deletes the settings folder, then quits.
   (Command line alternative: quit flockswitch, then run `flockswitch uninstall`.)
2. Delete `flockswitch.app` (installed with Homebrew: `brew uninstall --cask flockswitch`).

flockswitch installs no drivers or services and changes no system settings.

## Privacy

flockswitch communicates with connected Logitech devices and, when network sharing is enabled, your paired computers on the local network. Input and clipboard traffic use authenticated TLS 1.3. Its only automatic internet traffic is GitHub update checking and downloading updates; automatic checks can be disabled in Settings → General. No telemetry is collected. "Report to the developer" opens your mail app so you can review the message before sending. See [PRIVACY.md](PRIVACY.md).

## Status

| Connection | Status |
|---|---|
| Logi Bolt receiver | tested (MX Master 4, MX Mechanical) |
| Unifying receiver | tested (MX Master 3) |
| Bluetooth | tested |

## Related projects

Others have tackled the same "don't flip the mouse over" problem; flockswitch builds on the same HID++ *Change Host* (`0x1814`) idea:

- Logi Options+ itself: Easy-Switch tiles in the **Actions Ring**, and "linked devices" so the keyboard's Easy-Switch keys also move the mouse.
- [Solaar](https://github.com/pwr-Solaar/Solaar) (Linux): divert a button and add a rule that runs `change-host`.
- [marcocosta97/mxswitch](https://github.com/marcocosta97/mxswitch), [btaner/logi-switch](https://github.com/btaner/logi-switch): command-line switching of one or all devices.
- [happy4ed/LogiFlow](https://github.com/happy4ed/LogiFlow): switches when the cursor hits a screen edge.
- [slaycio/logitech-easyswitch-sync](https://github.com/slaycio/logitech-easyswitch-sync), [omar16100/logi_mx_auto_switch](https://github.com/omar16100/logi_mx_auto_switch): the mouse follows the keyboard.

What flockswitch adds: it catches the mouse's own buttons directly (no Options+ binding, hotkey tool or launcher), moves a configurable group of Bolt / Unifying / Bluetooth devices together, coexists with Options+ and always gives the button back.

## Build

```sh
cargo build --release
packaging/macos/make-app.sh target/release/flockswitch /Applications   # flockswitch.app
```

## Before you push

The pre-push hook (`.git/hooks/pre-push`, which calls `scripts/pre-push.sh`) runs what CI runs: the Cargo.lock check, `cargo test --locked` and the netcore tests (CI's release build is left out; CI does not use `-D warnings`). Pushing tags only runs the lock check. In an emergency, `FLOCKSWITCH_SKIP_PREPUSH=1 git push`.

## License

MIT
