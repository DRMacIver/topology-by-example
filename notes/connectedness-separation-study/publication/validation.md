# Conjecture 5 publication: validation record

The publication branch was based on the merge of `origin/main` at `bbb2ea41`,
recorded by merge commit `54d1df4d`. Validation follows the merged build
guide: incremental builds preserve the Mathlib and project caches. The
toolchain, Mathlib pin, manifest and lakefile are unchanged.

## Checks

* `lake build --wfail`: passed, 21,237 jobs, no errors or warnings.
* `lake lint`: passed for the canonical library.
* `lake build --wfail TopologyByExample.Wip.Conjecture5Research`: passed,
  no errors or warnings.
* Lint of the research entry point's 29 auxiliary modules: passed.
* Full `pytest`, including content validation, generated-file freshness,
  strict and draft site builds, links and browser parity: passed, 1,439 tests
  and one skip in 111.14 seconds. The skipped optional check needs a separate
  local pi-Base source clone; it does not skip canonical content validation.
* Standalone content validation: passed, 58 main and 27 secondary properties,
  386 spaces, 1,252 theorems, seven studies. All source-difference pins remain valid.
* The sparse-study certificate was regenerated from its existing selected
  recipes and import plan; content assertions were regenerated with the
  production generator. No generated Lean file was edited by hand.
* All new and promoted mathematical endpoints passed targeted worker checks;
  independent expanded-statement and axiom checks used only `propext`,
  `Classical.choice`, and `Quot.sound`. CH remains an explicit hypothesis
  solely where required by the CH construction and its consequences.
* `git diff --check` and links in the working-notes entry pages: passed.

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
| All canonical Lean sources, library root, lakefile, manifest and toolchain | 1,451 | `2f1271b5c487e867470ad98e1915fd8bcb735ab36248d70a48d36b368d3e66d3` |
| The research entry point's transitive own-library import closure, lakefile, manifest and toolchain | 45 | `1e80ca772f46f3659501628e5612502ff7bc26f93b8f3a7cc9d8b628199084a7` |
| `src/`, `tests/`, `tools/`, `content/`, `data/`, `pyproject.toml`, `uv.lock`, excluding Python bytecode caches | 5,516 | `bd4960187cf74e485b817a430067aae08e15f15e876002c12a45453ff4bf6d5d` |

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
