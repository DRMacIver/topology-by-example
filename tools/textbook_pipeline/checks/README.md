# Acceptance checks for consolidating a textbook library

`tools/consolidate_textbook.py` merges a per-item textbook library (one Lean file per book item) into
per-chapter modules. Two small Lean scripts and a shell wrapper back the acceptance checks for that step;
the third check, a strict build, needs no script.

- `DeclDump.lean.in`: a template that prints one line per non-private declaration of a library (name, kind,
  instance, simp and noncomputable flags, reducibility, universe parameters, and hashes of the type, the
  value and the docstring), sorted, ending with a `TOTAL` line. Private constant names and auxiliary proof
  constants are read as placeholders, because consolidation may rename or share them; nothing else is
  normalised. Module names are not printed, because they are expected to change.
- `AxiomAudit.lean.in`: a template that classifies every declaration of the library as `proved` (depends only
  on `propext`, `Classical.choice`, `Quot.sound`), `sorry` or `BAD` (any other axiom), and prints a `TOTAL`
  line.
- `run_check.sh`: instantiates a template for a library (substituting its name and the list of modules to
  import) and runs it with `lake env lean` inside a Lake project that has built the library.

```sh
sh run_check.sh (dump|axioms) LIB "IMPORT1 IMPORT2 ..." PROJECT_DIR OUT
```

`IMPORT...` are the modules whose declarations should be in scope (the library's root module), `PROJECT_DIR`
is the Lake project (for the tracked libraries, `lean/Textbooks`), and `OUT` receives the output (errors go to
`OUT.err`). The instantiated file is written to `$CHECK_GEN_DIR`, a fresh temporary directory by default.

## Before and after consolidation

Consolidation reads the per-item build's `.ilean` files, so the per-item build output must still exist when it
runs, and the "before" dump must be taken first.

1. Build the per-item library with `lake build <Lib> --wfail`, then take the "before" dump and audit:
   `run_check.sh dump <Lib> "<Lib>" lean/Textbooks before.txt` and
   `run_check.sh axioms <Lib> "<Lib>" lean/Textbooks axioms-before.txt`.
2. Consolidate (command shapes in `docs/textbook-imports.md`).
3. Rebuild with `lake build <Lib> --wfail` (clean: no errors, no warnings), then take the "after" dump and
   audit in the same way.
4. Accept only if all three hold: the build is clean; `before.txt` and `after.txt` are byte-identical
   (`diff before.txt after.txt`); and the axiom audit reports `sorry=0 bad=0` after consolidation.

The dump comparison is the check that consolidation changed no public statement, definition, flag or
docstring; the axiom audit shows that every declaration still depends only on the three standard axioms.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
