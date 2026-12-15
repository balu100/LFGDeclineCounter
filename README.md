# LFG Decline Counter

Track your **Looking For Group (LFG)** activity with clear counters for the current session, your current character, and your entire account.

## Compatibility

Maintainer-tested on WoW Retail 12.0.0–12.2.0 (including the 12.2.0 PTR). Later 12.x patches are expected to work if the relevant APIs remain compatible, but are not yet verified. Extract the repository into `World of Warcraft/_retail_/Interface/AddOns/LFGDeclineCounter/` with the `.toc` file directly inside that folder.

## What it tracks

LFG Decline Counter counts the following events:

* **Applications**
* **Declines** (including full groups and timeouts)
* **Cancels**
* **Delists**
* **Invites**
* **Accepts**

Counts are available for:

* **Current session**
* **Total for the currently logged-in character**
* **Total across all characters on your account**

## Session behavior

A **session** is refreshed when you have not been logged in on *any* character for **5 minutes**.

You can also choose how sessions behave when switching characters:

* **Per-character session**: switching characters starts a new session for the new character.
* **Cross-character session**: switching characters continues the same session across characters.

Reloading normally preserves the session. Upgrading from the old uptime-based timer resets the session once; character and account totals are retained.

## Options

The options panel lets you control which counters and frames are shown, and how the UI looks.

### Counter display

* Show cancel count
* Show delist count
* Show invite count
* Show accept count

### Frames

* Show character frame
* Show account frame

### Session mode

* Cross character session

### Reset actions

* Button to reset character count
* Button to reset account count

## UI customization

The addon works without external libraries. Built-in fonts are available by default; fonts registered with an already loaded LibSharedMedia-3.0 are also available.

You can adjust frame location, sizing, and text styling.

* Anchor
* Orientation
* X offset
* Y offset
* Font
* Text size
* Padding
* Scaling

## Slash commands

* `/dc` — prints all slash commands in chat
* `/dc options` — open the options panel
* `/dc rc` — reset character count
* `/dc ra` — reset account count

## Notes

* Use **character** totals to compare how often you get invites/declines on specific alts.
* Use **account** totals to track long-term trends across your roster.

## Credits
* Original Creator: **Bisse**
