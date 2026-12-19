# LFG Decline Counter

**See what happens to your WoW Retail group applications.** The addon tracks your current session, your character, and your whole account separately.

[Install from CurseForge](https://www.curseforge.com/wow/addons/lfg-decline-counter-continued) · [Download a release](https://github.com/balu100/LFGDeclineCounter/releases/latest) · [Changelog](CHANGELOG.md)

## Quick start

1. Install through CurseForge, or extract the release ZIP into `World of Warcraft/_retail_/Interface/AddOns/`. The result should be `AddOns/LFGDeclineCounter/LFGDeclineCounter.toc`.
2. Log in and run **`/dc options`** to choose which counters to show and adjust the frames.

**Compatibility:** Maintainer-tested on Retail 12.0.0–12.2.0, including the 12.2.0 PTR. Later patches are not verified. No external libraries are required.

## What gets counted

| Event | What shows up |
| --- | --- |
| Applications | Applications you submit |
| Declines | Declines, full groups, and timeouts |
| Cancels and delists | Canceled applications and delisted groups |
| Invites and accepts | Invitations received and accepted |

Character and account totals persist. **Cross character session** is on by default, so switching characters continues the same session. Turn it off to start a fresh session when switching characters. Being logged out on all characters for at least five minutes starts a new session. Reloading the UI normally keeps it.

## Make it yours

- Show or hide the character and account frames, as well as the cancel, delist, invite, and accept counters.
- Set the anchor, orientation, offsets, font, text size, padding, and scale.
- Built-in fonts work out of the box. Fonts from LibSharedMedia are offered if it is already loaded.

| Command | Action |
| --- | --- |
| `/dc` | Show available commands |
| `/dc options` | Open settings |
| `/dc rc` | Reset current character totals |
| `/dc ra` | Reset account totals |

Only run a reset if you intend to clear those totals. Upgrading from a build that used the old session timer resets the session once, not the character or account totals.

## Source and credits

[`Counter.lua`](Counter.lua) handles counts, [`DB.lua`](DB.lua) stores totals and session state, and [`Config.lua`](Config.lua) defines the options. Version 1.1.2 fixes decimal scale editing, including values such as `1.15`.

Original addon by **Bisse**. See the [GPL-3.0 license](LICENSE) and [third-party notices](THIRD_PARTY_NOTICES.md).
