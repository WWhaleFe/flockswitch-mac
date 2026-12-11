# Changelog

## 2.10.2 - 2026-12-11

- Korean/English switching from another computer works reliably with the Gureum input method. The Mac now presses Gureum's own Shift+Space, which takes effect in order with the keys typed after it. Selecting the input source directly took effect late, so keys typed right after it landed in the old mode and quick toggles went the wrong way.

## 2.10.1 - 2026-12-06

- Change… for the received files folder opens the standard macOS folder panel.

## 2.10.0 - 2026-12-06

- Renamed Clipboard to Clipboard & files and removed the What is sent card.
- Text sharing now asks for this computer's administrator password whenever turned on. Computers that already had clipboard sharing on and accepted the network notice keep their text permission.
- Text, image and file sharing are independent, including on subs.
- Received images can be pasted into Finder as PNG files while image apps still receive the image.
- The received files folder can be changed locally. Only the last 20 receipts are kept; older files saved by flockswitch are deleted automatically.
- Added System, Light and Dark themes in General, applied immediately and included in settings backups and reset.

## 2.9.0 - 2026-12-05

- Image and file sharing each have one switch on the Clipboard page, including on subs. The separate administrator permission card has been removed.
- Turning either switch on always asks for this computer's administrator password. Turning it off is immediate and needs no password. The administrator's record stays in place when turned off; the app asks again on the next turn-on. IT administrators can revoke the record using the same policy file commands as before.

## 2.8.0 - 2026-12-04

- Korean/English mode now follows you: the computer the cursor moves to switches to the mode of the one it left (Mac, Windows, Linux with fcitx5, Android). Find the setting on the Keyboard page; it is on by default.
- Fixed on Mac: keys typed right after the Korean/English key no longer come out in the old mode.
- Security: copied image and file sharing is off by default. This computer's administrator must allow it first in Clipboard > Administrator permission, then its sharing switch can be enabled. Text clipboard sharing is unchanged. For existing users, this update turns image and file sharing off until allowed again.

## 2.6.1 - 2026-12-02

- Fix: with this Mac as the master, extra mouse buttons such as Back and Forward on the side still worked on this Mac after the cursor crossed to another computer. Mouse utilities such as Logi Options+ turn those buttons into new input (another button, scrolling or a shortcut such as Command+[) that this Mac did not catch. While another computer is controlled, input that other programs put in now goes to that computer too, and a shortcut sent this way carries its modifier keys.

## 2.6.0 - 2026-12-02

- Crossing: a **Pointer speed** setting. Pick how fast another computer's mouse moves the cursor here, from 50% to 300%. Screens differ, so each computer (subs too) sets its own. 100% is the same as before.
- Clipboard: a **Size limit for files and images** of 100 MB, 250 MB, 500 MB or 1 GB. Subs follow the master's value. The receiving computer needs this version to take files over 100 MB.
- Clipboard: crossing from one sub to the next now carries what was copied on that sub, through the master. Before, the master's clipboard went instead. Nothing goes when "Share between subs" is off.
- Clipboard: Android 2.6 receives files, and sends text, images and files copied or shared on Android to the master. The master passes them on to other subs (other Android devices too).
- Layout map: tiles of a computer with several monitors show a monitor number badge and the monitor's resolution. A long name used to cut off the " · 2" number, so extended monitors could not be told apart.
- Fix: now and then the cursor stuck at an edge and would not move. When the receiving computer refused to take it (locked screen, missing permission, or still marked as controlled), the sending computer tried again every few milliseconds and held the input. A refusal now keeps that computer out of reach for 2 seconds (up to 8 when it repeats) with the reason in the status, and a computer that comes in again is taken. An edge next to a sub that is off no longer only repeats the pass request; after 1 second the cursor goes the other way.

## 2.5.2 - 2026-12-01

- Fix: typing on this Mac from another computer's keyboard came out in English even with a Korean input method such as Gureum in Korean mode (since 2.5.0). 2.5.0 set the characters on every key it put in, and a key carrying characters skips the input method and types them as they are. Keys now go in with only the key and its modifiers, as from a real keyboard, so the input method composes Korean. Letters that need Shift (ㄲ ㄸ ㅃ ㅆ ㅉ ㅒ ㅖ) were checked with Gureum too.

## 2.5.1 - 2026-11-28

- Fix: the key mapping check box on the Keyboard page made the page wider than the window, cutting off text on the right.

## 2.5.0 - 2026-11-28

- Keyboard: a **Check key mapping** button on the Keyboard page. Pressed on any computer, it opens the **Key mapping check** window on the master, which shows what each other computer gets for the keys you press, in that computer's own names (Windows Ctrl+C is Command+C on a Mac, Mac Command is Ctrl on Linux). The master's keys show as they go to the computer the pointer is on (marked as receiving now), or test them with **Test this computer's keyboard** in the window. On a sub the button tests that sub's keyboard, showing what the master and the other subs get for its keys. While a keyboard is tested its keys and pointer do nothing on that computer; Esc, 30 seconds without a key or closing the window ends it. The master and the sub both need this version.
- Fix: typing Korean on this Mac from another computer's keyboard, letters that need Shift (ㄲ ㄸ ㅃ ㅆ ㅉ ㅒ ㅖ) were not typed. The key arrived with Shift held but carried the unshifted character, which the Korean input method uses, so it typed ㅂ instead of ㅃ. The key now carries the character the current layout gives with its modifiers, as a real keyboard's does.

## 2.4.0 - 2026-11-27

- Crossing: on a controlled screen, any edge that touches another computer on the layout now leads there, not only the edge the cursor came in by. A computer wrapped around by the master's monitors (an L) that was entered from the top goes back over its left edge, say, to the monitor that is there. From a sub controlled with the master's mouse, the cursor goes straight on to the sub next to it (the master passes the input on). Both computers need this version; with an older one the cursor goes back only over the edge it came in by, as before.
- Layout: the master keeps the monitors a sub told it, so the sub's tiles keep their arrangement while it is away. Pick a computer's tile and click **Read this computer's monitor arrangement again** to place its tiles the way its monitors are arranged.
- Connect: the pairing box now appears right under the layout map (above the nearby list), so its code and buttons are in reach without scrolling up.
- Keyboard: the **Keys and shortcuts by system** window (top right of the Keyboard page) now has a table of **everyday shortcuts** on macOS, Windows, Linux and Android (copy and paste, undo, switching and quitting apps, search, lock screen and more) and says which keys to press for each modifier mapping. Keys such as Command and Control can be remapped in the Keyboard page's table for each pair of systems and direction.

## 2.3.0 - 2026-11-27

- Layout map: a computer with several monitors now moves as one. Moving one of its monitor tiles moves the others by the same number of cells, so the shape of its monitor arrangement stays as it is. All tiles of the picked computer are highlighted, only the spots where the whole group fits are marked, and an outline of the whole group shows where it would land. Tiles can also be dragged instead of clicked. Saved tiles of a monitor that is unplugged now move along too.
- Fixed: unpairing the master on a sub (for example a Mac) told the master a different reason for closing the link, so the master still held the sub as paired and would not pair with it again.
- Fixed: a computer never forgot a peer that had forgotten it (unpaired while this one was off). The "release all keys" message sent with every closing link was taken for a working session and restarted the check each time. Now two refusals ten seconds apart make it forget the peer, and the two can pair again.
- Fixed: asking to pair again while the other side still held the pairing closed the link at once (its session messages arrived first), so no code appeared. A paired peer that receives a pair request now starts a new pairing.
- After switching networking on, resuming a paused computer or **Find connections again**, the computer dials at once whichever side normally dials first, and drops a backoff that grew while it was off (before, this could take up to 6 to 10 seconds).
- Fixed: a pairing asked for while an earlier link to the same address was still closing was silently dropped, and a pairing was silently cancelled when its link was replaced by the other side's automatic redial. The pairing now carries on over the new link, and is dialled again when there is none.

## 2.2.0 - 2026-11-27

- Layout grid is now 6 x 4 (was 5 x 3). Saved layouts keep working.
- One cell per monitor: a computer with two monitors has two tiles on the layout map, labelled "name · 1" and "name · 2", sharing one style. Click a tile, then an empty cell, to move that one monitor. The cursor crosses only at the edge of the monitor that has a neighbour, and arrives on the matching monitor of the other computer.
- Pause connection: each paired computer has a "Pause connection" switch next to Unpair. A paused computer stays paired and keeps its place, is not connected or crossed to, and is shown as "Paused" and dimmed in the list and on the map.
- Keyboard page: a compatibility guide (short note and details) on what is mapped between Mac, Windows, Linux and Android and what is not.
- Korean/English in all pairs, with Shift+Space as a key on every sender by default. Saved rules get Shift+Space once (a user who turns it off keeps it off).
- A controlled Mac switches the input source directly (Korean and the previous Latin source) when the other computer sends the Korean/English toggle, which a 2.2 sender now sends to a Mac as a Lang1 key instead of a Caps Lock tap. A real Caps Lock from the other computer stays a real Caps Lock. A sender older than 2.2 still sends a Caps Lock tap, which a Mac receives as Caps Lock.
- Shift+Space is now a Korean/English key on every sender, so Shift held while pressing Space sends the toggle instead of a space (it can be turned off in the Keyboard page mapping).
- Reconnecting fixes (see the network core): more reliable reconnection to a Mac on the same network.
- Fixed: moving the mouse to a Linux computer could stutter; fixed in the macOS permission check cache.
- Keyboard page: one switch, "Switch Korean/English with Shift+Space", turns Shift+Space on or off as a Korean/English key for every direction leaving this computer. Off, Space with Shift held types a space.

## 2.1.1 - 2026-11-27

- Fixed: with the Mac as master, it could not cross to a sub. When the helper that times a Caps Lock long press (reading the keyboard device directly) could not open, the whole input capture was cancelled. The helper is now optional; without it Caps Lock works as a short press (Korean/English). With Input Monitoring allowed, the long press works too.
- When crossing cannot start, it no longer retries every 8 ms: it waits 2 s, up to 30 s, before trying again, and shows the reason.
- Quitting the app, or the app restarting after an update, closes the settings window too.
- The flockswitch icon shows in the Dock while the settings window is open.
- Fixed having to add and switch on Accessibility and Input Monitoring again after every update. When a new version started and the permissions briefly read as off, the app removed its own entries. It no longer resets them by itself (only with the button on the permissions card), restarts go through macOS app launching, and permissions are re-checked for 3 s before deciding. Moving to 2.1.1 may need them switched on once more.

## 2.1.0 - 2026-11-27

- New settings window: one fixed-size window with a sidebar (Network: Connection and layout, Crossing, Keyboard, Clipboard, This computer; Logitech: Button switching, Shortcut switching, Edge switching, Devices; App: Effects, General) instead of tabs. Pages scroll inside the window, which never changes size; section headers share one height and boxes side by side line up; lime is used only for the "mouse is here" dot and the chosen role. A status card at the foot of the sidebar shows where the mouse is, the network state and the device.
- Layout map (Connection and layout): place the master and the subs on a 5 x 3 grid (click a computer, then an empty cell; master only, subs see it locked). Subs placed side by side now cross directly to each other.
- A switch per paired computer, "Use other computers with this computer's mouse and keyboard" (master only).
- **Find connections again** and automatic reconnecting after the Mac wakes from sleep or the screen is unlocked.
- Clipboard page: sharing between subs (through the master), what is sent, the received folder with its last file, and the transfer status.
- Keyboard page, **When switching OS**: key rules for each pair of systems and direction - how modifier keys are matched (by function, by position, or unchanged) with an editable mapping table, the Korean/English keys of the sender (several) and the key the receiver understands, Caps Lock held long, the Hanja key, navigation keys and screen capture. A sub's edit goes to the master. **Compare keys by system** window. The old Cmd/Ctrl, Caps Lock, Shift+Space and Hangul-key switches are now these rules; existing settings carry over.
- **Update now** appears whenever a newer version is known (also one the menu-bar app found), and installs at once: download, SHA-256 check, install, restart.
- Fix: shaking the mouse showed only macOS's own cursor enlargement, not flockswitch's highlight. The shake detector counted the time from the end of the first long stroke, needed strokes of 80 points, watched only the horizontal axis and read the cursor every 25 ms; a quick shake by hand (strokes of 30 to 100 points, stopped as soon as the cursor reacts) never lasted long enough. It now counts from where the movement began, takes strokes of 30 points, watches both axes and reads every 10 ms while shake detection is on.
- The Logitech edge switching and network edge crossing use the layout, so a sub can cross to a neighbouring sub when waiting at an edge too.

## 2.0.2 - 2026-11-27

- A settings import from a 2.0 test build that fails no longer resets all settings to the defaults; it is logged and tried again at the next start.
- Agreeing to the network cautions while sharing is already on now hands the screen edges to network crossing (the Logitech edge switching turns off), as switching sharing on does.

## 2.0.1 - 2026-11-26

- The settings window shows the missing-permission notice on the Network tab in the chosen language (it was always English).

## 2.0.0 - 2026-11-26

- Share mouse, keyboard and clipboard between computers over the local network, with one master and up to three paired subs, authenticated TLS links and a refreshed settings window.
- Keep Logitech button/channel switching, shortcuts, wheel mode, haptics and cursor effects. Network and Logitech edge switching use one edge owner at a time.
- Mac senders can turn Caps Lock and Shift+Space into the Windows Hangul key, with switches in Network → Keyboard · Clipboard. Restore held Shift after the Hangul tap and preserve the reverse mapping.
- Replace 1.x in place with the same app name, bundle id, settings and backup paths, login item and update channel. Import test-build network settings and identity once without removing their source.
- Sign macOS releases with a fixed identity and recover stale permission grants after upgrading.

## 0.14.0 - 2026-11-19

- **Restore the wheel mode on return**: when the master mouse comes back, flockswitch puts its wheel back to the ratchet or free-spinning mode it had on this computer. After switching to another device with the wheel mode-shift button, a press there before flockswitch had taken the button (in the moments after the mouse arrives, for example on Android) made the mouse flip its wheel by itself, and the mouse came back that way. The mode is remembered while flockswitch holds the button, so a change made in Logi Options+ is kept as the new one, and it is kept on disk (`wheel-mode.toml`) for after a restart. Only the wheel mode is written (SmartShift 0x2110 / 0x2111), not the SmartShift sensitivity. On by default, with a switch in Settings → Switching → wheel mode-shift button and `set keep_wheel_mode true|false`; it acts only while that button switches
- **Buttons taken back sooner**: when the master mouse links again, its buttons are taken 0.25 s later instead of after 1.5 s; a divert the mouse does not confirm is tried again 2 s later instead of at the next 30-second check; and a mouse that does not answer no longer makes each of the other buttons wait out its own timeout

## 0.13.0 - 2026-11-12

- Tidy-up release: nothing changes in what flockswitch does, its settings or its command line, and settings from earlier versions load as before
- The menu-bar app no longer collects the menu-bar icon's hover and click notices, which nothing read, in a list that grew for as long as it ran
- A smaller program: `RUST_LOG` still filters the log by module and level, but no longer takes regular expressions
- README: Bluetooth is marked as tested

## 0.12.0 - 2026-11-10

- Edge countdown: each effect (ring, semicircle, bar, pulse, laser, vortex, scan, liquid) keeps its own colour and size, and its own direction (ring, semicircle, bar) and shrink-away (ring, semicircle). Settings → Switching → Edges shows and changes the chosen effect's; choosing "both" for the ring no longer changes the bar. Older settings give every effect the look they had. In the file each effect has its own table, `[edges.effects.ring]` and so on (the same in the Windows and Linux versions, so backups still move between them). Command line: `set edge.ring.color #FF3B30`, `set edge.bar.size 125`, `set edge.semicircle.direction both`, `set edge.ring.shrink true`; `set edge.anim_color …` and the other old names change the chosen effect (every effect with none or random chosen)
- **Random** draws each countdown as a different effect in that effect's own colour and size, and picks its direction and shrink-away at random where it has them, so it varies more
- The countdown's glow grows and shrinks with the chosen size like the rest of the effect
- Settings backup: shorter buttons - **Save**, **Load…**, **Manage…**, **Open folder** - and at most 10 saved files (every .toml file in `~/Documents/flockswitch` counts; the card shows how many, e.g. 3/10). With 10 there, Save writes nothing and says so, with a way to Manage. **Manage…** lists the files, newest first, to **Rename** (in place; up to 60 characters, none of / \ : * ? " < > |, never over another file) or **Delete** (after a confirmation, into the Trash)
- The settings window opens 970 high, so the General tab fits without scrolling with every find-the-cursor option on and a note under the shortcut or the update. When a page still does not fit, the window grows once to fit it (up to the display's height); it never shrinks a window you made bigger
- English: the bar's third direction is now "Both ends", which fits its button

## 0.11.1 - 2026-11-10

- More room between rows and the lines between them. Rows with a segment bar or buttons on the right (size, language, shortcut) sat almost on the line below, because the control pulled the row's height in; now the space above and below is even
- The settings window opens 960 tall to fit the extra room, so the General tab still fits without scrolling

## 0.11.0 - 2026-11-10

- Settings backup (Settings → General): **Save settings** writes the settings to `~/Documents/flockswitch/flockswitch-settings-<computer>-<YYYYMMDD-HHMMSS>.toml`, **Load settings…** lists the files there, newest first, and after a confirmation applies the chosen one, and **Open folder** shows the folder in Finder. The file is the same on macOS, Windows and Linux; settings another computer has and this one does not are skipped, and a file that is not a flockswitch settings file is refused. Channels differ from computer to computer, so check them after loading on another one
- Find the cursor by shaking: it no longer reacts so easily. The mouse must be shaken without a pause for the time chosen (**0.5 / 1 / 1.5 / 2 s**, `set locate.shake_time 1000`), and it can be made to count only while a key is held (**None / ⌃ Control / ⌥ Option / ⇧ Shift / ⌘ Command**, `set locate.shake_key ctrl`). Older settings get 1 s and no key
- Keyboard shortcuts: an ⓘ next to the shortcut settings explains which combinations work on macOS and which do not. Combinations macOS uses itself (⌘Q, ⌘W, ⌘H, ⌘M, ⌘⇧3/4/5, ⌃⌘Q and the like) are now refused
- Updates: **Check now** only looks, in the settings window and in the ⇄ menu; a new version is then offered as **Update now**, which installs it in the background whatever **Install updates automatically** says (that setting is for the daily check)
- The settings window and the haptics window keep their size in points when moved between displays with different scaling (macOS already did; this is a guard)
- Settings → General is tidier and fits the window: the update and report explanations moved into ⓘ tips, and **Show log** is gone (the log is still written)

## 0.10.0 - 2026-11-10

- Automatic updates: when flockswitch finds a new version it downloads it, checks it against the release's SHA256SUMS.txt, puts it in place of the app and restarts into it. **Install updates automatically** in Settings → General (on by default, `set auto_update true|false`); when off, **Update now** in the settings window or the ⇄ menu installs it. If the app cannot be replaced where it is (for example a folder it may not write to), Update now saves the new version to Downloads as before. This first works for the version after 0.10.0; 0.10.0 itself is installed the old way
- The haptics window's Feel button is now called Test

## 0.9.1 - 2026-11-10

- Haptics window: each situation on one line (name, pulse, Feel, switch), and 'use haptics / strength' set apart from the situations with more room between rows
- The language choice matches the other choice rows, and the settings window starts 870 high
- Fixed Feel with a random pulse playing nothing, and the spotlight and laser falling short of the screen ends at small sizes

## 0.9.0 - 2026-11-10

- Haptics settings tidied: the pulse as the mouse leaves and the one when it is back are switched on and off on their own, each with its pulse beside it. Waiting at an edge offers **Rising / Even**; the edge waveform, which went unused by default, is folded into that choice (`set haptics.arrive true|false`)
- **Feel**: the haptics window plays the chosen pulse on the mouse at the chosen strength, leaving the mouse's own strength as it was
- The window says plainly that only a Logitech mouse with a haptic motor (currently the MX Master 4) vibrates
- Random pulse: choose **Random** for the leaving or arriving pulse and each one is a different pulse the mouse offers
- Effect size: the edge countdown and the find-the-cursor highlight each have a size, 75 to 150% (`set edge.anim_size`, `set locate.size`; 50 to 200% on the command line)
- A more consistent settings window: buttons, drop-downs and segment bars share one height, buttons a minimum width, row labels one weight, and the other-colour button is round like the rest

## 0.8.0 - 2026-11-09

- Effect colours: the screen-edge countdown and the find-the-cursor highlight each have their own colour (seven ready-made, any other from the picker). `set edge.anim_color #0A84FF`, `set locate.color #34C759`
- Random effects: choose **Random** for the edge countdown or the highlight and each one shows a different effect
- A larger settings window (840×840 to start) with two columns on the Switching and General tabs; the Switching tab fits without scrolling

## 0.7.1 - 2026-11-09

- After a Homebrew upgrade the running app starts the new version and hands over, so there is no need to open it again (this takes effect from the upgrade after 0.7.1)

## 0.7.0 - 2026-11-09

- Settings window: its size stays within fixed limits (540×680 to start, 480×580 to 680×820), it no longer maximizes, and it keeps its size when you change tabs (a long page scrolls inside). The General tab gains Show log and Reset settings
- Haptics window: **Haptics Settings…** on the General tab opens a modal window with on/off, strength and the waveforms for switching, arrival and waiting at an edge, closed with Apply (stay open), OK (save and close) or Close (revert). A waveform you apply is played once
- Screen-edge countdown: while the cursor waits, a yellow effect runs down near it and the switch happens as it vanishes. Choose ring, semicircle, bar, pulse wave, neon laser, particle vortex, cyber scan or liquid, with direction, shrink and preview. Moving away calls it off at once
- Option to switch at a screen edge **only while Control is held** (`set edge.control true`)
- Rising haptics: while waiting at an edge the pulses get quicker and stronger, with one more as it switches
- Find the cursor: a pulse ring, radar or spotlight around the cursor, from a shortcut, when the mouse arrives from another computer, or when it is shaken (Settings → General)
- Follow-ups to the Bluetooth and receiver work of 0.6.1: a device without switching is no longer read again forever, a Bluetooth device that answers slowly stays listed, Logitech devices that do not speak HID++ are left alone, and waiting for Bluetooth reports no longer spins
- Homebrew upgrades: a copy started at login is now quit too, the new version is started afterwards, and "Open Anyway" is no longer needed each time. To upgrade: `brew update && brew upgrade --cask flockswitch`

## 0.6.1 - 2026-11-08

- Bluetooth & direct device recognition on macOS: added a CoreBluetooth BLE GATT HID++ backend (`00010000-0000-1000-8000-011f2000046d`) and broadened `0xFF43` / `0xFF00` HID++ usage matching so Bolt-generation and Bluetooth-connected Logitech mice and keyboards (including MX Master 4 and MX Mechanical) are recognized reliably even when macOS does not route HID++ through `IOHIDDevice`
- Receiver & Logi Options+ coexistence: increased HID++ feature/control query timeouts with automatic retry, deduplicated stale multi-slot receiver pairings for the same device, and sped up re-probing of sleeping devices on startup

## 0.6.0 - 2026-11-08

- Haptics on a mouse with a motor (MX Master 4, HID++ feature 0x19B0): a pulse as the mouse is switched away and one when it comes back here, and short pulses while the cursor waits at a screen edge to switch (Settings → General → **Haptics**; both can be turned off). The strength follows the haptics setting in Logi Options+. A mouse without a motor is simply quiet; `list` shows the waveforms a mouse offers, and `set haptics.switch_waveform`, `haptics.arrive_waveform`, `haptics.edge_waveform` choose them (0-14, 27)
- Haptics: the strength can be chosen (Settings → General → Haptics: Options+'s own setting, or 25/50/75/100 %). A chosen strength goes to the mouse at once, with a pulse to judge it by, and is applied again whenever the mouse is here, since the mouse forgets it when it loses power; `set haptics.intensity <0-100>`

## 0.5.0 - 2026-11-08

- Switching at the screen edge, as Logi Flow does but without a network: rest the cursor against an outer edge of the screen for a moment and the group and the master mouse go to the channel set for that side (Settings → Switching → **Edges**: each side's channel, the time at the edge from 0.3 to 2 s, and whether the cursor is put at that edge when the mouse comes back). Each computer watches only its own screen; the corners do not count, nor does an edge that continues onto another display.
- Settings: the channel rows of the buttons, the gesture directions and the screen edges now start with a gray **Off** segment, which replaces the on/off switch above each of them. Gray, not the accent colour, so a chosen Off reads as switched off
- Command line: `set edges true|false`, `set edge.left|right|top|bottom <1-3|none>`, `set edge.dwell <ms>`, `set edge.cursor true|false`

## 0.4.4 - 2026-11-06

- Updates: a downloaded update is checked against the SHA-256 checksums published with the release (SHA256SUMS.txt) and deleted if it does not match. For a release without checksums, the release page opens instead
- Updates: the check and the download go over https only, redirects included
- Updates: the downloaded zip is marked as coming from the internet, as a browser download is, so macOS checks the app before it first opens

## 0.4.3 - 2026-11-02

- “Go to channel”: this Mac's own channel is locked as soon as flockswitch starts. In 0.4.2 it was only found after the first press or after the mouse reconnected, so until then every channel could be chosen
- “Go to channel”: this Mac's own channel is drawn as a grayed-out, sunken box, so it is clearly not available

## 0.4.2 - 2026-11-02

- Switching: each button (and each gesture direction) now goes to one channel, “Go to channel” (이동할 채널), instead of stepping through several. Settings are kept per computer, so choose on each Mac where it goes; this Mac's own channel is shown but cannot be chosen. Settings from earlier versions keep working and show where a press goes from this Mac

## 0.4.1 - 2026-10-31

- Keyboard shortcuts: one per channel (Settings → Switching → Shortcuts, off until turned on; ⌃⌥1 / ⌃⌥2 / ⌃⌥3 until changed). Pressed on any keyboard, they send the group and the master mouse to that channel. Only devices on this Mac can be moved. Registered with macOS, so no extra permission is needed; while you set a new one the shortcuts pause, so pressing it records it instead of switching
- Command line: `set hotkeys true|false`, `set hotkey.<1-3> <keys|none>`
- Settings → General and the README say which mice flockswitch was built and tested with (MX Master 3 and 4); other Logitech mice are not tested yet

## 0.4.0 - 2026-10-31

- flockswitch for macOS now has its own repository (WWhaleFe/flockswitch-mac); the Windows version moved to WWhaleFe/flockswitch-windows. Features and settings are the same as 0.3.5, and existing settings are kept
- Updates are looked up in this repository's releases
- Error messages that need attention appear as an alert instead of only on the command line
