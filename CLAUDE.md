# CLAUDE.md — obsidian-dynbedded

Obsidian plugin that enables dynamic embeds: embed files or header sections with optional date-based filename substitution.

@~/Kouzou/standards/general.md

---

## Build & Dev

```bash
npm run build   # type-check + production build → build/
npm run dev     # watch build → Dynbedded/.obsidian/plugins/obsidian-dynbedded/
npm run live:open -- [--settings|--empty|--keep|--smoke]   # throw-away Obsidian (temp profile + temp vault copy) with build/
```

For checking a change in real Obsidian without touching the user's profile or the `Dynbedded/` vault (and for `--smoke` status checks from Claude, which need the Bash sandbox disabled), see `docs/live-testing.md`.

The test vault is `Dynbedded/` in the repo root. `npm run dev` writes directly into it so Obsidian hot-reloads the plugin instantly (hot-reload plugin must be enabled in the vault).

---

## Architecture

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

### Code block syntax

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

### Rendering flow (`DynbeddedProcessor.render`)

1. `parse(source)` (dynbedded or quoth front-end) → `EmbedRequest`
2. Resolve `{{...}}` date tokens in `fileName` and every selector anchor
3. Resolve file via `app.metadataCache.getFirstLinkpathDest()`
4. `SelectorResolver.resolve()` extracts the content slice for the `Selector`
5. Render via `MarkdownRenderer.render()` (block) or unwrap a single paragraph (inline)
6. Optional `show:` attribution footer

The pre-refactor single-pass logic now lives split across the parser (link/header/date-token extraction) and the resolver (heading-section slicing, `headerHierarchy`); existing whole-file and `#header` embeds are byte-identical.

---

## Toolchain

- **TypeScript 5** — type checking only (`tsc -noEmit`); esbuild does the actual bundling
- **esbuild 0.28** — bundles to CJS, target ES2018; watch mode uses `esbuild.context()` API
- **eslint 8 + @typescript-eslint 8** — linting (`.eslintrc`)
- **stylelint + stylelint-no-unsupported-browser-features** — CSS browser-compat lint that mirrors the Obsidian community-plugin review bot (doiuse + browserslist + caniuse). Run via `npm run lint` (chained after eslint) or `npm run lint:css`. The `browserslist` floor in `package.json` is pinned to **`chrome 114`** (Electron 25, the installer of the 1.4.x era). It deliberately stayed there when `minAppVersion` rose to 1.15.0 (#55): the Chromium comes from the user's *installer* (Electron), not from the app version — 1.15.x runs on older installers too (e.g. the Windows installer was rolled back to Electron 39.6.0), and mobile uses the system WebView. Raise it only when Obsidian enforces a minimum installer that guarantees a newer Chromium; pinning too high hides features Obsidian's older Chromium can't run, pinning too low produces noise on long-stable features (grid/flex/gap). With `ignorePartialSupport: false`, partially-supported features (e.g. the `text-decoration` shorthand carrying a line-style like `underline dotted`/`wavy`) are flagged — these slip past ESLint, which never lints CSS. Prefer `border-bottom` (inherits currentColor) over `text-decoration` for underline-style cues.
- **semantic-release 25** — automated releases via GitHub Actions (`.github/workflows/release.yml`)

## Release

Releases are fully automated via semantic-release on push to `main`. Commit message format follows Angular convention:
- `fix:` → patch
- `feat:` → minor
- `BREAKING CHANGE:` → major

Build artifacts committed back to repo: `build/main.js`, `build/manifest.json`, `build/styles.css`.

---

## Known Issues / Backlog

See `TASKS.md` for the full issue list with implementation notes.

Quick wins ready to implement:
- **#4** null guard on `getFileCache()` return value
- **#5** `break` after header found in loop
- **#3** distinguish "header not found" from "header empty"
