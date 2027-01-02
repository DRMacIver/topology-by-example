# Local Mathlib subset

The main project and the textbooks use one Lake path dependency in
[mathlib/](mathlib/). The mathematical sources come from
[Mathlib at d747d5237e0ed5c590edf2e8a9bf17702373c0a4](https://github.com/leanprover-community/mathlib4/tree/d747d5237e0ed5c590edf2e8a9bf17702373c0a4)
under its [Apache 2.0 licence](mathlib/LICENSE). They keep their upstream paths,
bytes and authorship. The [snapshot](mathlib/snapshot.json) records the revision,
module counts and a SHA-256 digest of the selected files.

## Building and checking

From the repository root, with the project's Lean toolchain installed, run

```sh
uv run python tools/vendor_mathlib.py check
(cd lean && lake exe cache get && lake build --no-build Mathlib)
```

The first command checks the checked-in sources without needing Lake packages,
an upstream checkout or any compiled modules. The second restores precompiled
artifacts and confirms that every selected Mathlib module is ready. Do this
before building proofs. If the check fails, diagnose the cache miss before
continuing. Both projects use `lean/vendor/mathlib/.lake` for Mathlib artifacts.
The smaller dependencies, including Batteries and Aesop, remain pinned in
`lean/lake-manifest.json` and use `lean/.lake/packages`.

## Changing imports

Use specific `Mathlib.…` imports. There is no `Mathlib.lean` umbrella here.
As definitions move into project modules, remove the imports they no longer
need. To prune the subset, run these commands from a full project checkout.

```sh
uv run python tools/vendor_mathlib.py sync
uv run python tools/vendor_mathlib.py check
```

This uses the verified snapshot and needs no external Mathlib checkout. It
removes only files that no remaining import or crosswalk entry requires. If
an import needs a module outside the subset, point the following commands
at a local Mathlib checkout at the recorded commit.

```sh
uv run python tools/vendor_mathlib.py sync --source /path/to/mathlib4
uv run python tools/vendor_mathlib.py check --source /path/to/mathlib4
(cd lean && lake exe cache get && lake build --no-build Mathlib)
```

Review the source changes together with `snapshot.json`. With `--source`, the tool verifies
each selected input against the pinned Git tree, copies new files and prunes
obsolete ones. It leaves `.lake` alone and refuses to overwrite a modified
snapshot. Give new project definitions and bridges their own modules in
`TopologyByExample` so that the upstream mathematical files stay reusable
with their existing cache keys.

## What is included

[The selection tool](../../tools/vendor_mathlib.py) asks `lean --deps-json`
to read import headers, including public, meta and import-all forms. It starts
from every Lean file in `lean/`, `tools/` and `tests/` outside hidden and vendor
directories, so textbook, work-in-progress and standalone tool imports count
even when the default Lake target skips them. It adds `Cache.Main` and the
module references in the
[Steen–Seebach crosswalk](../../data/crosswalks/steen-seebach--mathlib/),
then follows imports transitively. Counterexample declarations are checked
against their source files. They are outside the precompiled Mathlib target.

The tool also includes the upstream licence, package metadata and cache
documentation. It verifies both Lake manifests against the upstream dependency
pins. The snapshot digest covers each relative path, a zero byte and the raw
SHA-256 digest of its contents in sorted path order. The snapshot itself and
local build artifacts are excluded. With `--source` the checker additionally
verifies the Git revision and blob contents and replays the three local edits
in memory. Builds and checks never rewrite Lean sources.

## Local changes to the upstream package

* `lakefile.lean` sets the `Mathlib.+` glob. The existing `Mathlib` Lake target
  checks all selected modules without a generated aggregator.
* `Cache/Main.lean` starts from that same selection by default and uses the
  upstream artifact repository. Single-module requests still work.
* `Cache/Hashing.lean` uses the supplied roots and removes the exact glob line
  when computing the upstream package hash. The original build options,
  manifest, toolchain, source files and transitive imports still contribute
  to the cache keys.

Upstream documentation and Lake targets also describe the full Mathlib
checkout. Its release tools, tests, umbrella modules and unrelated libraries
are outside this subset. Use the project's own build instructions and run
cache commands from `lean/`.
