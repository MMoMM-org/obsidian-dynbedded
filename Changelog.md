## [1.10.0](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.9.0...1.10.0) (2026-12-29)

### Features

* opt-in case-insensitive #Header matching ([#88](https://github.com/MMoMM-org/obsidian-dynbedded/issues/88)) ([9b11715](https://github.com/MMoMM-org/obsidian-dynbedded/commit/9b1171521551e8309d92a64971361a1ddc0b80ee)), closes [#87](https://github.com/MMoMM-org/obsidian-dynbedded/issues/87), references [#55](https://github.com/MMoMM-org/obsidian-dynbedded/issues/55)

## [1.9.0](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.8.0...1.9.0) (2026-12-24)

### Features

* declarative-only settings tab with sidebar icon ([#84](https://github.com/MMoMM-org/obsidian-dynbedded/issues/84)) ([37910a0](https://github.com/MMoMM-org/obsidian-dynbedded/commit/37910a026db59e10e6bea9bad79ef9977bd43f5e)), closes [#55](https://github.com/MMoMM-org/obsidian-dynbedded/issues/55)

## [1.8.0](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.7.0...1.8.0) (2026-12-24)

### Features

* weekday offsets in date tokens ([#83](https://github.com/MMoMM-org/obsidian-dynbedded/issues/83)) ([bad2478](https://github.com/MMoMM-org/obsidian-dynbedded/commit/bad2478fd3d2f7b44e6708bfaeba8f9f02c15622)), closes [#11](https://github.com/MMoMM-org/obsidian-dynbedded/issues/11)

## [1.7.0](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.6.3...1.7.0) (2026-11-20)

### Features

* make settings searchable via declarative settings API ([5837d02](https://github.com/MMoMM-org/obsidian-dynbedded/commit/5837d025e7de753989593773472080a4d9b608c2))

## [1.6.3](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.6.2...1.6.3) (2026-07-28)

### Bug Fixes

* replace disallowed eslint-disable with sentence-case ignoreWords ([ecaec85](https://github.com/MMoMM-org/obsidian-dynbedded/commit/ecaec8588c2833a712fc018553d32b8b8f606476))

## [1.6.2](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.6.1...1.6.2) (2026-07-28)

### Bug Fixes

* make the target note reachable from an error message ([b7de3f8](https://github.com/MMoMM-org/obsidian-dynbedded/commit/b7de3f8cf0e3cbc61ea7b02b49d5120379638b16)), closes [#39](https://github.com/MMoMM-org/obsidian-dynbedded/issues/39)

## [1.6.1](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.6.0...1.6.1) (2026-07-01)

### Bug Fixes

* **release:** conventionalcommits preset so semantic-release keeps ! commits ([a7a0a30](https://github.com/MMoMM-org/obsidian-dynbedded/commit/a7a0a308b3aad3df32ef9800c83fd4fd1ad0ee86))

# [1.6.0](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.5.0...1.6.0) (2026-06-19)


### Features

* note per-block override in quoteStyle/showSourceLink/includeHeading settings ([cd09cde](https://github.com/MMoMM-org/obsidian-dynbedded/commit/cd09cdec9566571eff7dac289bcc6b71c70708f2))
* per-block quoteStyle and showSourceLink overrides ([0942020](https://github.com/MMoMM-org/obsidian-dynbedded/commit/09420202ddb904293259d1b82f501498c097f06b)), closes [#31](https://github.com/MMoMM-org/obsidian-dynbedded/issues/31)

# [1.5.0](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.4.0...1.5.0) (2026-06-18)


### Bug Fixes

* use --interactive-accent for quote-style border, not --color-purple ([ee5fe3b](https://github.com/MMoMM-org/obsidian-dynbedded/commit/ee5fe3b76899583830bfb3e86475a6864b1e04a6))


### Features

* "Convert quoth blocks in current note" command ([f3d0a57](https://github.com/MMoMM-org/obsidian-dynbedded/commit/f3d0a57e0e4365c391806acd53972560786db9fa)), closes [#30](https://github.com/MMoMM-org/obsidian-dynbedded/issues/30) [#31](https://github.com/MMoMM-org/obsidian-dynbedded/issues/31)
* "Copy reference" command builds a dynbedded block from selection ([5a947a4](https://github.com/MMoMM-org/obsidian-dynbedded/commit/5a947a48d224e450bb14ce0f5dedabad2a5782aa)), closes [#Heading](https://github.com/MMoMM-org/obsidian-dynbedded/issues/Heading) [#29](https://github.com/MMoMM-org/obsidian-dynbedded/issues/29)
* inline display mode (display: inline) ([111dc78](https://github.com/MMoMM-org/obsidian-dynbedded/commit/111dc780aa0c4082a970e864a96862e00ce8d9c3)), closes [#27](https://github.com/MMoMM-org/obsidian-dynbedded/issues/27) [#31](https://github.com/MMoMM-org/obsidian-dynbedded/issues/31)
* opt-in silent rendering of quoth code blocks ([75af261](https://github.com/MMoMM-org/obsidian-dynbedded/commit/75af2619a0c30b6a8dad3e511c1e14f6bc566071)), closes [#31](https://github.com/MMoMM-org/obsidian-dynbedded/issues/31)
* per-block includeHeading override; nudge source-link icon ([72d224b](https://github.com/MMoMM-org/obsidian-dynbedded/commit/72d224bc37873351f74fee60f989a61de27d6c71)), closes [#31](https://github.com/MMoMM-org/obsidian-dynbedded/issues/31)
* quote styling, source-link icon & include-heading options ([54da5c3](https://github.com/MMoMM-org/obsidian-dynbedded/commit/54da5c3ac930f532e25c10d162fb06224befff45)), closes [#heading](https://github.com/MMoMM-org/obsidian-dynbedded/issues/heading) [#31](https://github.com/MMoMM-org/obsidian-dynbedded/issues/31)
* range embedding — after / from-to / multi-range selectors ([9012670](https://github.com/MMoMM-org/obsidian-dynbedded/commit/90126709e248ef823bae0ef36d195e8af5fee1b5)), closes [#header](https://github.com/MMoMM-org/obsidian-dynbedded/issues/header) [#26](https://github.com/MMoMM-org/obsidian-dynbedded/issues/26) [#31](https://github.com/MMoMM-org/obsidian-dynbedded/issues/31)
* source attribution footer (show: author / title) ([8266583](https://github.com/MMoMM-org/obsidian-dynbedded/commit/8266583a68df1eaad8d0dffe6fac59acf82c9557)), closes [#28](https://github.com/MMoMM-org/obsidian-dynbedded/issues/28) [#31](https://github.com/MMoMM-org/obsidian-dynbedded/issues/31)

# [1.4.0](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.3.1...1.4.0) (2026-06-11)


### Features

* add fundingUrl to manifest for Ko-fi and GitHub Sponsors ([c4e1624](https://github.com/MMoMM-org/obsidian-dynbedded/commit/c4e1624506d86a692a6670b6dde2c9b5a4adb609))

## [1.3.1](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.3.0...1.3.1) (2026-05-13)


### Bug Fixes

* address plugin review warnings surfaced by ESLint 9 migration ([301784f](https://github.com/MMoMM-org/obsidian-dynbedded/commit/301784f293729bc17587470b991712d3f37f5ecc))

# [1.3.0](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.2.3...1.3.0) (2026-05-13)


### Bug Fixes

* avoid returning a Promise from MarkdownRenderChild.onload ([f2e6cc8](https://github.com/MMoMM-org/obsidian-dynbedded/commit/f2e6cc8301bea0e10e942cfe7f06eb9cb69cfac2))
* avoid returning a Promise from settings blur handler ([d1448f3](https://github.com/MMoMM-org/obsidian-dynbedded/commit/d1448f3fc8b10868cd9aaf666e04301790ecb436))
* scope MarkdownRenderer component to the render child ([415bca4](https://github.com/MMoMM-org/obsidian-dynbedded/commit/415bca4e08034584c835573d7aedb57eedd6e8db))
* **settings:** tone down banner subtitle to muted body text ([d400247](https://github.com/MMoMM-org/obsidian-dynbedded/commit/d4002475e771734ddd64fef5deb6601eb9f16f49))
* **settings:** use setHeading and a banner div instead of raw h1-h3 ([81df9d4](https://github.com/MMoMM-org/obsidian-dynbedded/commit/81df9d46cc370aac0cfdc9d61565c96ff44642d5))
* stringify TFile path in error message ([ef1248a](https://github.com/MMoMM-org/obsidian-dynbedded/commit/ef1248ae360249fcd4e5e2a3c47ac7c8fc1fd65f))


### Features

* add Docker Claude Code environment (secure config v1.0) ([e001dfe](https://github.com/MMoMM-org/obsidian-dynbedded/commit/e001dfe464fc53d03d6d539dc0158bf625ab4ce3))

## [1.2.3](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.2.2...1.2.3) (2026-05-05)


### Bug Fixes

* make disabled refresh interval visually obvious ([1f0498a](https://github.com/MMoMM-org/obsidian-dynbedded/commit/1f0498a1ab90b974ee3fa22f1c49f333db61f0fe)), closes [#13](https://github.com/MMoMM-org/obsidian-dynbedded/issues/13)

## [1.2.2](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.2.1...1.2.2) (2026-05-05)


### Bug Fixes

* disable refresh interval input via native HTML attribute ([6c88390](https://github.com/MMoMM-org/obsidian-dynbedded/commit/6c883901502b7cd42bb97207091d32f29e997bff)), closes [#13](https://github.com/MMoMM-org/obsidian-dynbedded/issues/13)

## [1.2.1](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.2.0...1.2.1) (2026-03-24)


### Bug Fixes

* include manifest.json and styles.css in production build output ([933e25a](https://github.com/MMoMM-org/obsidian-dynbedded/commit/933e25aee0d9501508a664db8584e86e60f7fd8b))

# [1.2.0](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.1.4...1.2.0) (2026-03-24)


### Bug Fixes

* allow free typing in refresh interval field, validate on blur ([7d2d1e1](https://github.com/MMoMM-org/obsidian-dynbedded/commit/7d2d1e1946be6b6a679fb079a2990cf9c23a5dde))
* guard rerender() against concurrent execution with isRendering flag ([c9ac201](https://github.com/MMoMM-org/obsidian-dynbedded/commit/c9ac20176b076aee223004b498fff39c7170ba29))
* remove unused app field in DynbeddedBlock ([f428c01](https://github.com/MMoMM-org/obsidian-dynbedded/commit/f428c01279a14e14895a2efbc5be4a0225c33e64))
* save and clamp refresh interval only on blur, not on each keystroke ([acb0b93](https://github.com/MMoMM-org/obsidian-dynbedded/commit/acb0b937f8048097278690f22daf60764b0c4444))
* update interval input field to show clamped value after save ([6818538](https://github.com/MMoMM-org/obsidian-dynbedded/commit/68185383f0b78bb57797f7cb72a56d22c4ec3819))


### Features

* add auto-refresh settings UI with separator line ([f7d85b3](https://github.com/MMoMM-org/obsidian-dynbedded/commit/f7d85b3567f56928fe6418ff46aae7d662af1f74))
* add autoRefresh and refreshIntervalSeconds settings fields ([ae40833](https://github.com/MMoMM-org/obsidian-dynbedded/commit/ae40833609bd7705d2c9170b67d68b0249ecd1a3))
* add DynbeddedBlock MarkdownRenderChild with auto-refresh interval ([0889dcb](https://github.com/MMoMM-org/obsidian-dynbedded/commit/0889dcb7eead5db0b2d989e35dfa2f139ff482b6))
* wire DynbeddedBlock into registerMarkdownCodeBlockProcessor ([ddafe81](https://github.com/MMoMM-org/obsidian-dynbedded/commit/ddafe81bb400a2699f2542cf17a9d75691c249b3))

## [1.1.4](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.1.3...1.1.4) (2026-03-13)


### Bug Fixes

* remove version-bump from prepareCmd to prevent double-execution ([dc39c1e](https://github.com/MMoMM-org/obsidian-dynbedded/commit/dc39c1e43598248a19cd9aac52a398e23e85a7b2))

## [1.1.3](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.1.2...1.1.3) (2026-03-13)


### Bug Fixes

* correct esbuild copy plugin config so manifest.json and styles.css copy with extension ([71681d8](https://github.com/MMoMM-org/obsidian-dynbedded/commit/71681d874e585cffc54600d5121aa18fe46e2ae1))
* run version-bump and full build inside semantic-release pipeline ([6e73abf](https://github.com/MMoMM-org/obsidian-dynbedded/commit/6e73abf66c902ed34cb262defa9af3534074f7c2))

## [1.1.2](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.1.1...1.1.2) (2026-03-13)


### Bug Fixes

* replace date headings oldest-first to prevent cascade overwrites in update-vault ([7fa0b7e](https://github.com/MMoMM-org/obsidian-dynbedded/commit/7fa0b7e902fb24ce6599cec08eb3febd76659937))
* update README section title and build manifest minAppVersion ([dcb58d9](https://github.com/MMoMM-org/obsidian-dynbedded/commit/dcb58d9e068e6e1a4f185000614fb589735b2ea7))

## [1.1.1](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.1.0...1.1.1) (2026-03-13)


### Bug Fixes

* update-vault now sets vault dates to today/yesterday instead of always adding +1 day ([37f252c](https://github.com/MMoMM-org/obsidian-dynbedded/commit/37f252cee9cd92df7a18433d936342b273b9d03d))

# [1.1.0](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.0.0...1.1.0) (2026-03-13)


### Bug Fixes

* log suppressed errors to console when debug logging is enabled ([51eea60](https://github.com/MMoMM-org/obsidian-dynbedded/commit/51eea60e4fdc9d2a4fea693581997100b96e0b92))
* null-guard getFileCache, break after header match, fix empty-header error ([#3](https://github.com/MMoMM-org/obsidian-dynbedded/issues/3) [#4](https://github.com/MMoMM-org/obsidian-dynbedded/issues/4) [#5](https://github.com/MMoMM-org/obsidian-dynbedded/issues/5)) ([0e8951b](https://github.com/MMoMM-org/obsidian-dynbedded/commit/0e8951b820f06a2b90c11c1b99a859ddc4b8ff99))
* replace deprecated MarkdownRenderer.renderMarkdown with render (TD-1, fixes [#9](https://github.com/MMoMM-org/obsidian-dynbedded/issues/9)) ([cf4d4f4](https://github.com/MMoMM-org/obsidian-dynbedded/commit/cf4d4f41c4efa2c42e60f615ef31567a1d567389))


### Features

* add headerHierarchy flag to include subheadings in section embeds ([#2](https://github.com/MMoMM-org/obsidian-dynbedded/issues/2)) ([967cfbd](https://github.com/MMoMM-org/obsidian-dynbedded/commit/967cfbd037492890bd6f7fe5df0a02755f4538f4))
* add silent mode setting to suppress error display ([#8](https://github.com/MMoMM-org/obsidian-dynbedded/issues/8)) ([0a08eaa](https://github.com/MMoMM-org/obsidian-dynbedded/commit/0a08eaa24ba89bc3ba5b6f2367f45034f21f29f6))
* support dynamic date tokens in header references ([#7](https://github.com/MMoMM-org/obsidian-dynbedded/issues/7)) ([b8fe4b7](https://github.com/MMoMM-org/obsidian-dynbedded/commit/b8fe4b7770bfff823d334114389495caa5d6de8f))

# 1.0.0 (2022-10-30)


### Bug Fixes

* refactored DynbeddedProcessor.ts and fixed some issues ([3249154](https://github.com/MMoMM-org/obsidian-dynbedded/commit/3249154c81df20b5268d39f4e5c4c6992c3da35f))
* trying to get the build script to work correclty, without building locally. ([43b7f5d](https://github.com/MMoMM-org/obsidian-dynbedded/commit/43b7f5d1d90ef76db5daa71f8b07eaa14aabbba5))
* will postversion fix the issue? ([3e46b4b](https://github.com/MMoMM-org/obsidian-dynbedded/commit/3e46b4bd1c7cf0b57f8d1d883190a845c0273571))


### Features

* Initial Commit ([f67c68c](https://github.com/MMoMM-org/obsidian-dynbedded/commit/f67c68c04b8ac991c95da3c9726296218fba056a))

## [1.0.2](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.0.1...1.0.2) (2022-10-30)


### Bug Fixes

* trying to get the build script to work correclty, without building locally. ([43b7f5d](https://github.com/MMoMM-org/obsidian-dynbedded/commit/43b7f5d1d90ef76db5daa71f8b07eaa14aabbba5))

## [1.0.1](https://github.com/MMoMM-org/obsidian-dynbedded/compare/1.0.0...1.0.1) (2022-10-30)


### Bug Fixes

* refactored DynbeddedProcessor.ts and fixed some issues ([3249154](https://github.com/MMoMM-org/obsidian-dynbedded/commit/3249154c81df20b5268d39f4e5c4c6992c3da35f))

# 1.0.0 (2022-10-21)


### Features

* Initial Commit ([f67c68c](https://github.com/MMoMM-org/obsidian-dynbedded/commit/f67c68c04b8ac991c95da3c9726296218fba056a))
