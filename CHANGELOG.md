# Changes

## 0.1.10 (2026-12-13)

- A guest is no longer taken out of an internet match at its start. It happened when the guest's map was ready before the host's: Quartermaster's window code made the two players' game scripts differ. The window's code is now loaded only when you open the Mod Manager.
- If you opened the Mod Manager and then go online without restarting the game, the lobby tells you to restart the game first. Restart it, and you play online as before.
- A mod that must load after another mod now does so also in an order you saved or set by hand. Example: you add Reinforced - LAN later and it ended below Reinforced - Core, where Core's lobby was lost and the game's own Custom Game window showed. Now Core goes right under LAN, and only that mod moves. Your saved order is rewritten once.
- Players need the same Quartermaster version to meet in a room: update it before you play together.

Workshop change note:

> 0.1.10: a guest is no longer taken out of an internet match at its start, and a mod that must load after another now does so in a saved order too. Everyone in a room needs the same Quartermaster version; if you opened the Mod Manager, restart the game before going online.

## 0.1.9 (2026-11-08)

- Quartermaster speaks your language: the manager window, its messages and the button it puts in the main menu follow the language of the game. English, Czech, German, Spanish, French, Italian, Polish, Portuguese, Russian, Turkish and Ukrainian, and with Reinforced - Core also Hungarian, Dutch, Chinese, Japanese and Korean. A text without a translation reads English.
- Not translated: the report (`report.txt`, `conflicts.txt`) and the game log. In Chinese, Japanese and Korean the menu button still reads English.
- For mod authors: `name.<code>`, `group.<code>` and `label.<code>` in about.cfg give your mod's name, group titles and setting labels in other languages (UTF-8). A language you give no row for shows your English text. An older Quartermaster shows a warning for each row and the English texts.

Workshop change note:

> 0.1.9: Quartermaster now follows the language of the game: the window and its messages are translated into 15 languages. For mod authors: name.xx, group.xx and label.xx in about.cfg translate a mod's settings.

## 0.1.8 (2026-10-18)

- Mods that must load after another mod (their about.cfg says so) now do, the first time the game starts. No Auto-sort needed. Only that mod moves. A list you arranged by hand is never touched.
- Example: you add Reinforced - LAN after Reinforced - Core. Before, LAN stayed below Core and Core's lobby was lost. Now Core goes right under LAN.
- If the rules of two mods contradict each other, nothing moves and the report says so.
- For mod authors: `carries = <id>` in about.cfg marks a mod that already holds another mod's changes. If it loads after that mod, the shared files show no warning. An older Quartermaster ignores the line.

Workshop change note:

> 0.1.8: mods that have to load after another mod now land in the right place on their own, no Auto-sort needed. A list you arranged by hand stays as it is. For mod authors: a new about.cfg line, "carries", for a mod that already contains another mod's changes.
