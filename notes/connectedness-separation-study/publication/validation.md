# Conjecture 5 publication: validation record

The publication branch first merged `origin/main` at `bbb2ea41`, recorded by
merge commit `54d1df4d`. After the publication checkpoint `a8b6b4da`, it merged
main again at `1ab13264`, including the expanded 30-property study. The checks
below apply to the combined result. Validation follows the merged build guide:
incremental builds preserve the Mathlib and project caches. The toolchain,
Mathlib pin, dependency manifest and lakefile are unchanged.

## Checks

* `lake build --no-build Mathlib`: passed, confirming the dependency cache.
* `lake build --wfail`: passed, 21,369 jobs, no errors or warnings.
* `lake lint`: passed for the canonical library.
* `lake build --wfail TopologyByExample.Wip.Conjecture5Research`: passed,
  no errors or warnings. Its complete 45-file dependency fingerprint is
  unchanged by the later merge, so this check is reused.
* Lint of the research entry point's 29 auxiliary modules: passed; reused
  against the same unchanged dependency fingerprint.
* Full `pytest`, including content validation, generated-file freshness,
  strict and draft site builds, links and browser parity: passed, 1,439 tests
  and one skip in 249.35 seconds. The skipped optional check needs a separate
  local pi-Base source clone; it does not skip canonical content validation.
* Content validation, included in the full suite: passed, 58 main and 27
  secondary properties, 476 spaces, 1,286 theorems, seven studies.
  All source-difference pins remain valid.
* The sparse-study certificate was regenerated from its existing selected
  recipes and import plan; content assertions were regenerated with the
  production generator. No generated Lean file was edited by hand.
* All new and promoted mathematical endpoints passed targeted worker checks;
  independent expanded-statement and axiom checks used only `propext`,
  `Classical.choice`, and `Quot.sound`. CH remains an explicit hypothesis
  solely where required by the CH construction and its consequences.
* `git diff --check origin/main` and links in the working-notes entry pages:
  passed. The diff check excludes pre-existing whitespace in main's generated
  witness shards; those files are regenerated without hand edits.

The earlier publication checkpoint independently passed its full build and
lint and the same 1,439 tests (111.14 seconds). The later merge required only
generated-certificate conflict resolution and combining the new study's grid
column counts with the countable-dispersion column. No example or auxiliary
mathematical proof changed in that merge.

The first integration pass found an import-order mistake in the library root,
a missing math delimiter in the double's description, and test expectations
needing the new property among witness-specific consequences and grid columns.
Three result titles also triggered the source-name check by spelling the
mathematical term “clopen π-base” as plain text; their titles now say “clopen
refinement family”, with the mathematical term retained in the exposition.
These were corrected before the final check pass. No mathematical proof was
weakened to resolve a validation failure.

## Input fingerprints

Each digest is SHA-256 over sorted repository-relative paths and file bytes,
with a NUL separator after each path and after each file. These fingerprints
permit reuse of the recorded checks only while the corresponding inputs are
unchanged.

| Inputs | Files | SHA-256 |
| --- | ---: | --- |
| All canonical Lean sources, library root, lakefile, manifest and toolchain | 1,517 | `a34574cd8168343310f430523e1d57b1af6899691851bdd01972daf656eb5237` |
| The research entry point's transitive own-library import closure, lakefile, manifest and toolchain | 45 | `1e80ca772f46f3659501628e5612502ff7bc26f93b8f3a7cc9d8b628199084a7` |
| `src/`, `tests/`, `tools/`, `content/`, `data/`, `pyproject.toml`, `uv.lock`, excluding Python bytecode caches | 6,243 | `1d2b41755ea6075ca9ee4b2865fa1f7d55c9bc3305e0a64c998151a31d0c7a9c` |

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
