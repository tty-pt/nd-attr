all := libnd-attr

LDLIBS-libnd-attr := -lxylem

FOLDER := nd


# macOS ld rejects undefined symbols in shared libs, but WARN needs
# stllog: an engine-provided function pointer resolved at dlopen (Linux
# allows this by default). dynamic_lookup is the Darwin equivalent.
LDFLAGS-libnd-attr-Darwin += -undefined dynamic_lookup
LDLIBS-libnd-attr-Windows := -lstele
LDFLAGS-libnd-attr-Windows := -Wl,--export-all-symbols

-include ttypt/include.mk
