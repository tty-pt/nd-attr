## [1.0.4] - 2026-12-02

### Changed
- Updated README with full 9/9 platform install matrix and published updated software docs.

## [1.0.3] - 2026-12-02

### Added
- **Cross-Platform 9/9 Packaging (`Makefile`, `.github/workflows/ci.yml`)**:
  - Added Windows MinGW64 link flags (`-lstele`, `-Wl,--export-all-symbols`) and enabled Arch Linux (`pacman`), Windows (`winget` + Scoop), Android (`android-lib`), and iOS (`ios-lib` + SwiftPM XCFramework) packaging alongside `deb`, `apk`, `rpm`, `brew`, and `openbsd`.

### Changed
- **Portable `libstele/mk` Build Modernization (`Makefile`, `Doxyfile`, `.github/workflows/ci.yml`)**: Migrated to `include ttypt/include.mk` via Make search paths, dropped legacy `../mk` fallback, adopted `CFLAGS-LIB`/`CFLAGS-BIN` in `objects-set.mk`, updated `Doxyfile` `@INCLUDE` to `../libstele/mk/Doxyfile`, and added explicit `libstele` packaging dependencies in CI (`8109dc5`, `6bd8c71`, `865bc44`, `6c818a7`, `dd86a3d`).
- Removed `#ifdef __wasm__` guards around `bud_app_set_state()` in `on_attr_modal_close()` and `nd_attr_on_action()` (`include/nd/attr-ui.h`) to enable native client UI state updates alongside WASM.
- Stopped event propagation (`bud_event_stop_propagation()`) in `on_attr_modal_close()` (`include/nd/attr-ui.h`).
- Refactored stllog logging comments, removed add-prefix paths, and cleaned dependencies.

## [1.0.2]

- **Character Sheet & Vitality Gauges (`ux/attr_ui.c`, `<nd/attr-ui.h>`, `<nd/attr-bcp.h>`)**:
  - Implemented `nd_attr_render_stats()` (2-column layout) and HP/MP vitality bar renderers.
  - Adopted universal `BUD_DEFINE_STATE` and `BUD_SLOT_CONTRIBUTE` for character stats and vitality bar slots.
  - Registered in-game `stats` CLI command.
  - Added BCP protocol unpacker for HP and MP vitality gauge messages.
- **Two-Header Architecture (`<nd/attr-types.h>`)**:
  - Separated public attribute types and removed `ATTR_IMPL` guards.
- **Documentation**:
  - Standardized README with man-src, art, and modder guide.

## [1.0.1]

- **macOS: link with `-undefined dynamic_lookup`.** macOS `ld` rejects
  undefined symbols in a shared library, but `WARN` needs `stllog` — an
  engine-provided function pointer resolved at `dlopen` time (Linux allows
  this by default). `-undefined dynamic_lookup` is the Darwin equivalent, set
  as `LDFLAGS-libnd-attr-Darwin` so no other platform is affected.

## [1.0.0]

- **nd-attr is now an installable library rather than a build artifact of
  the engine.** It builds and installs exactly two files,
  `lib/libnd-attr.so` and `include/nd/attr.h`, following the same layout as
  `axil-tty` and `axil-auth`, and the same layout `nd-core` was converted to
  first. Previously `make` produced an `attr.so` named by the engine's
  `mods.load` and installed nothing. There is no `lib/nd-attr.so` symlink:
  `mods.load` names this module `libnd-attr`, the installed filename, and
  `module_load_path()` only appends `.so`, so the load name must equal the
  installed name. A symlink would in any case have been dropped from the
  OpenBSD package, whose packing list is built from `find usr -type f`.

- **The link line is libxylem alone.** `LDLIBS := -lxylem`; the engine is not
  linked. A module is `dlopen`'d by an engine that already has XY resident,
  and XY_IMPL/XY_DECL resolve through the injected xy context, not through
  link-time symbols. `NEEDED` is `libxylem.so` and `libc.so.6`.

- **The chain API is declared in `<nd/attr.h>`.** `attr_stat`, `modifier`,
  `effect`, `hp_max`, `mp_max` (plus `mcp_stats`, `train`, `attr_award`,
  `on_reroll`) are `XY_DECL`'d there for race, class, equip and spell to
  co-implement; this TU defines `ATTR_IMPL` because it `XY_IMPL`s the same
  names and the two cannot coexist in one TU.

- **The game's service API is included as `<nd/xy.h>`**, from the engine's
  `$(PREFIX)/include/nd/` — the same include root as `<ttypt/xy.h>`, so this
  library needs no private `-I` for the game headers at all.

- **Dropped the `nd-mod.mk` dependency.** This module resolves the game's
  headers itself, the way every other house library does, and `nd-mod.mk` is
  the SIC-era engine module build contract. It has now been deleted.
