# Architecture — obsidian-dynbedded

Source file map and the `dynbedded` code-block syntax reference. The rendering flow and toolchain are in `CLAUDE.md`.

## Source files

| File | Role |
|------|------|
| `src/main.ts` | Plugin entry point. Registers the `dynbedded` (and opt-in `quoth`) code block processors + commands. |
| `src/EmbedRequest.ts` | Syntax-agnostic internal model (`EmbedRequest`, `Selector`, `Anchor`, `ParseFn`, `DynbeddedError`) shared by both parsers and the resolver. |
| `src/parsers/DynbeddedParser.ts` | Native syntax → `EmbedRequest`, plus `serializeDynbedded` (inverse, for Copy reference). |
| `src/parsers/QuothParser.ts` | Opt-in, deletable compat adapter: Quoth syntax → `EmbedRequest`. |
| `src/parsers/shared.ts` | `splitTopLevel` / `parseShow` shared by both parsers. |
| `src/SelectorResolver.ts` | `Selector` → content slice (whole / heading / `#^block` / after / between / multi). |
| `src/DynbeddedProcessor.ts` | Orchestrator: parse → date-substitute → resolve file → extract → render (block/inline) → attribution. |
| `src/HeadingMatch.ts` | Pure `#Header` lookup: exact match first, opt-in case-insensitive fallback (`headerIgnoreCase`, #87). Unit-tested in `tests/`. |
| `src/Weekday.ts` | Pure weekday-offset logic for date tokens (`D[±N]Wed`, #11): parse + resolve against a configurable week start. Unit-tested in `tests/` (`npm test`, `node --test`). |
| `src/ErrorDisplay.ts` | Error-box rendering: turns the `[[Target]]` in a message into a working link and appends the shared open-note icon (#39). Owns `createOpenNoteIcon`, reused by the success-path source link. |
| `src/DynbeddedSettingTab.ts` | Settings UI, declarative only (`getSettingDefinitions()`, no `display()` fallback since `minAppVersion` 1.15.0, #55): banner row, embedding options incl. week start, quoth, debug logging. |
| `src/commands/CopyReference.ts` | Builds an `EmbedRequest` from the editor selection/cursor (#29). |
| `src/commands/ConvertQuoth.ts` | Rewrites `quoth` blocks → `dynbedded` in one note's text (#30, reduced). |

## Code block syntax

````
```dynbedded
[[FileName]]
[[FileName#Header]]
[[{{YYYY-MM-DD}}]]
[[{{YYYY-MM-DD|offset}}#Header]]
after: "anchor"        # anchor line (exclusive) → end of file
from: "X"              # text-anchored range, both ends inclusive
to: "Y"
display: inline        # embedded (default) | inline
show: title, author    # attribution footer
includeHeading: true   # render the heading line in a #header section (overrides setting default)
headerHierarchy: true  # section ends at equal/higher heading only
headerIgnoreCase: true # #Header falls back to a case-insensitive match (true|false, overrides setting default)
quoteStyle: true       # quote-style accent + indent (true|false, overrides setting default)
showSourceLink: true   # link icon to the source note (true|false, overrides setting default)
```
````

- `{{format}}` — replaced with `moment().format(format)`, supports ISO duration, day offsets or weekday offsets via `|` (e.g. `{{YYYY-MM-DD|-1}}` = yesterday, `{{YYYY-MM-DD|D-1Wed}}` = last week's Wednesday, week start from the `weekStart` setting); applies to the filename and to text anchors
- `#Header` — extracts only the content under that heading (until the next heading); `after:` instead runs to end of file
- The opt-in `quoth` front-end (`renderQuothBlocks`) maps `path` / `ranges` / `join` / `display` / `show` onto the same model — see the Quoth replacement spec under `docs/XDD/specs/001-quoth-replacement/`.
