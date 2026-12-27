# Changelog

## 1.0.4
- Supports WoW: Forever 1.60.1 and 1.60.2.

## 1.0.3
- FrostSuite library r7: on WoW: Forever, where the client reports no realm name, the "Hide until I learn" choice is now saved per character name. Choices saved before Nov 19 are asked once more, and characters with the same name on different realms share the choice.
- KennyShared 2.0.1: settings load safely after going back to an older version of the addon; saved data from a newer version no longer causes a Lua error on login.

## 1.0.2

- Keep interrupted, expired and ineligible reads out of the log. Identify newly bound items by quantity and value tradable results using recent faction prices.

## 1.0.1 (Nov 20, 2026)

- Layout fixes (FrostSuite-1.0 r4, shared by the suite): a status too long to sit beside the title moves to its own line instead of running into it, and box heights fit their text.
- The session total moves to its own line below the title.
- Low-level Mages (FrostSuite-1.0 r6, shared by the suite): until you have Comprehension the box shows one calm line, e.g. `Learn Comprehension to read scrolls`, with a small **Hide until I learn** button (saved per character). It steps aside in combat and comes back by itself as soon as you learn it (checked when you learn a spell, level up, change talents or leave combat). The READ prompt on scroll tooltips waits until Comprehension is learned.

## 1.0.0 (Nov 20, 2026)

First release, part of the Frost Suite.

- Unread untranslated scroll count; shown only while you carry some (or `/frost scroll`), never in combat.
- Logs each Comprehension read from a bag check after the cast (or from bags alone when casts are hidden, marked "(from bags)"),
  priced from PriceLog "before AH cut", or "soulbound" / "no price scan".
- Mixed bag changes (other loot in the same window) are flagged "uncertain" and kept out of the gold total; the pre-read
  bags are kept when the bag update arrives before the cast event.
- Session total ("before AH cut"), last 50 reads (`/frost scroll log`), `reset`, `debug`, tooltip line on unread scrolls.
