# Changelog

## 1.1.2 — 2026-12-19

- Fix scale values such as 1.15 stepping down unexpectedly when selected or typed.
- Preserve partially typed numbers in option fields, and restore the selected value when an invalid edit loses focus.

## 1.1.1 — 2026-12-15

- Declare compatibility with Retail 12.0.0, 12.0.1, 12.0.5, 12.0.7, 12.1.0, 12.1.5, 12.1.7 and 12.2.0 (PTR).
- Record maintainer-reported client testing across the 12.0–12.2.0 range; later patches remain unverified.
- No runtime Lua changes from 1.1.0.

## 1.1.0

- Target Retail 12.1.7.
- Fix reset slash commands, persistent session expiry and cross-character preference.
- Correct account frame identity/return value, status handling and font-size option initialization.
- Migrate missing counter fields and legacy session timestamps without discarding lifetime totals.

- Fix standalone startup by removing the incomplete embedded SharedMedia dependency from the load list; retain optional external font integration and built-in font choices.
- Restore upstream GPLv3 and third-party notices.
