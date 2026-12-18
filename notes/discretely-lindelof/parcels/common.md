# Common working conditions (all TBE-OP-0261 parcels)

- Repository: `/Users/drmaciver/.gemini/antigravity/worktrees/topology-by-example/tbe_op_0261_counterexample`.
  Read `AGENTS.md` (the hard rules), then `notes/discretely-lindelof/research.md` (the full
  informal proofs), then `lean/TopologyByExample/Wip/DiscretelyLindelofDefs.lean` (the shared
  definitions; **do not edit it**. If you need a change, say so in your hand-back, or message the
  coordinator).
- Write **only** your own file `lean/TopologyByExample/Wip/<YourFile>.lean` and, if you want a
  notebook, `work/tbe-op-0261/<parcel>.md`. You may split your work into several files named
  `lean/TopologyByExample/Wip/<YourFile><Suffix>.lean`.
- **Never run state-changing git commands** (no commit, add, stash, reset, checkout). Do not run
  full builds, `lake lint` on the whole library, pytest or inventory searches.
- Build only your own module from `lean/`:
  `lake build --wfail TopologyByExample.Wip.<YourFile>`. Lake needs access to `~/.elan`, so run
  Lean commands with the sandbox bypassed. For quick experiments use
  `lake env lean /tmp/<scratch>.lean` (also unsandboxed).
- The Mathlib pin is 2026-11-29 (`d747d523`), Lean v4.37.0-rc1. Some names differ from older
  Mathlib: for example `Ordinal.iSup_lt_ord`, `Ordinal.exists_fundamental_sequence` and
  `Ordinal.isRegular_cof` do **not** exist under those names. Find the current ones with `#check`,
  `exact?` and grep in `lean/.lake/packages/mathlib/Mathlib`.
  (Verified to exist: `Cardinal.isRegular_succ`, `Cardinal.isStrongLimit_beth`,
  `Cardinal.beth_strictMono`, `Ordinal.small_Iic`, `Ordinal.small_Iio`,
  `Cardinal.infinite_pigeonhole_card`, `Ordinal.cof`, `CompactIccSpace Ordinal`.)
- File conventions: copy the header, `module` line, `public import`s and the
  `@[expose] public section` style from `DiscretelyLindelofDefs.lean`. Use the namespace
  `TopologyByExample.OpenProblems.Solutions.TbeOp0261`. The module docstring ends with
  "This file was written by <your model name> (<vendor>'s AI model) working under the direction of
  David R. MacIver, who reviews it and is responsible for it." Follow Mathlib style: lines ≤ 100
  characters, docstrings on every public `def`/`theorem`, no `sorry`, no `admit`, no new `axiom`,
  no `set_option maxHeartbeats` above 400000 unless unavoidable.
- **Done** means: your target theorem, with exactly the stated signature, builds with
  `lake build --wfail` (no errors, no warnings), and
  `lake lint -- --no-build TopologyByExample.Wip.<YourFile>` passes.
- **Mathematics first.** If you find a gap or error in the informal proof, stop and report it with a
  precise counterexample or fix, rather than changing the statement.
- **Hand-back:** reply with the file paths, the exact target statement, build and lint results,
  any deviations from the informal proof, and the public lemmas you introduced (names and
  one-line statements). Deliver in stages if the work is long: message the coordinator when a
  milestone builds.
