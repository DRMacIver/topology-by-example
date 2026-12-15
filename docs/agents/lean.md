# The Lean library

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). Read this, with `lean/README.md` (every file described), before writing or moving Lean.

## Build and conventions

For full sparse study replay, first run `uv run tools/gen_study_bundles.py --library-only`
at the repository root. In `lean/`, run
`lake build --wfail TopologyByExample TopologyByExample.StudyCertificates`.
The default build includes the generic verifiers. The explicit second target also
checks the compact data and study corollaries. See [sparse studies](sparse-studies.md).

The Lean 4 project is in `lean/` (library `TopologyByExample`; see `lean/README.md`). It pins
Mathlib to commit `d747d5237e0ed5c590edf2e8a9bf17702373c0a4` (2026-11-29) with toolchain
`leanprover/lean4:v4.37.0-rc1`. Build from `lean/` with `lake exe cache get`, then `lake build`.
**Never build Mathlib from source**: always use the prebuilt cache. Lean code follows Mathlib's
style and naming conventions, and its standard linter set is enabled. `lake build` checks three generated
files: `Crosswalk/MathlibCheck.lean` (the Mathlib crosswalk), `Generated/ContentCheck.lean`
(every `lean`-status item of `content/`) and `Generated/SliceCheck.lean` (each dense slice's
data against `content/`, the Lean algorithm against Python's `decide` on every row, and the
correctness and completeness theorems the slice's `lean` field names). It also builds the
open-problem award link check under `OpenProblems/Solutions/LinkCheck/`, which is not committed:
generate it with `uv run tools/gen_open_problem_solution_check.py` (gitignored, never hand-edited;
CI's Lean job runs the generator before building). It must pass with no errors
and no warnings: check with `lake build --wfail`. `lake build` applies the syntax linters (line
length, headers, style); `lake env lean File.lean` does not. An incremental `lake build --wfail` is
the normal check: Lake replays the stored messages of every up-to-date module, so an old warning
fails it as a new one does (verified 2026-12-05, below). Rebuild our library from scratch
(`rm -rf lean/.lake/build`; Mathlib's cache is elsewhere and untouched) only after changing the
toolchain, the manifest or the lakefile, or when a build behaves unexpectedly. `lake lint` runs the
environment linters (`docBlame`, `simpNF`, ...), which `lake build` does not, and must pass too.

**Incremental builds and CI.** Until 2026-12-05 CI rebuilt the library from scratch on every run
(about 17–20 minutes), because on 2026-11-29 an incremental build hid header warnings that a clean
one showed. On 2026-12-05 the owner chose a fast feedback loop instead, after these checks on the
pinned toolchain (Lean v4.37.0-rc1): in a test project using the module system, `lake build --wfail`
fails on a replayed warning (unused variable, `sorry`, and a header warning from importing a
deprecated module), whether or not the previous build used `--wfail`, after `touch`ing every source
and after copying the project to another path; a module that fails to compile keeps no outputs, so
it is rebuilt (and fails again) next time; a change to a lakefile option invalidates every module.
On a copy of the real library at another path, with every source touched and the `*.setup.json`
files deleted, `lake build --no-build --wfail` reports everything up to date. Lake decides by content
hashes, not times: a comment or proof change rebuilds only its module (dependents read only the
public `.olean`, which is unchanged); a new public declaration rebuilds every module that imports
the file, directly or not (691 modules for `Theorems/CountableChainCondition.lean`). The 2026-11-29
incident was not reproduced. No module reads files at elaboration time, so Lake's traces cover all
inputs.

CI (`.github/workflows/checks.yml`) caches `lean/.lake/build` without the disposable
`*.setup.json` compiler inputs. Only main publishes project builds. In December 2026
seven PR-specific copies of roughly 1 GiB each left no shared build alongside the
2.86 GiB dependency cache. A PR now restores main's build and recompiles its own
changes on each run. An active push build on main can finish saving its cache even
when newer pushes arrive. Superseded runs on the same PR still cancel.

On a pull request the Lean job builds and lints only when the diff from the merge commit's first
parent touches `lean/` (except `lean/Textbooks/` and Markdown), the build and lint scripts
(`tools/prune_lean_cache.py`, `tools/lean_solution_lint.py`, `tools/lean_build_profile.py`) or
`checks.yml`, or the inputs of the generated award link check (`data/open-problems/solutions/`,
`data/open-problems/bonuses/`, the catalogue, the record parser and
`tools/gen_open_problem_solution_check.py`). Other generated Lean is committed and the Python job checks it
is up to date, so a content or crosswalk change that alters it appears under `lean/`. When only the Counterexamples test's inputs change (`content/`,
`data/`, `notes/open-problems-survey/`, the Python package outside `site/`, the exporter,
`pyproject.toml`, `uv.lock`), the job restores main's build of the base commit and runs that test
without compiling or linting. Theory discovery is not run in CI. Otherwise the job's steps are skipped and the required check still passes. Before
restoring, a pull request waits up to 30 minutes for main's build of the base commit when a Checks run
on main for that commit is still running its Lean job (a merge just before the PR's push would
otherwise force a rebuild of everything it changed), then restores that commit's entry, or failing
that the newest. Main needs no wait: its runs are serialized, so the parent's build is already saved.

The cache prefix depends on the toolchain, manifest and lakefile. A run re-elaborates and
kernel-checks every changed module, and a dependent
only when the hash of an imported artefact (its public interface) changed; everything else is
replayed. Before building, `lake build --no-build Mathlib` confirms that every dependency comes
prebuilt, so CI never builds Mathlib. A scheduled run every Monday builds the library from scratch,
as does any run with no matching cache. To force one, run the Checks workflow by hand
(Actions > Checks > Run workflow, or
`gh workflow run checks.yml -f clean=true`). GitHub notifies a failed scheduled run to the user who
last changed its `cron` line (or created the workflow); GitHub also disables schedules in a public
repository after 60 days without activity.

What this does not guarantee: a replayed module is not re-checked by the kernel. For unchanged
modules the guarantee rests on Lake's trace hashes (64-bit, not cryptographic) and on the cache
holding only what Lake wrote. Main restores only builds written on main and rechecks changes since
that cached state. The weekly clean build is the backstop; an independent kernel replay
of the oleans (`lake env leanchecker`) is not run, because on this library it took over 50 CPU
minutes without finishing (2026-12-05) and needs more memory than a CI runner has. To recover from
a bad cache entry, delete it (`gh cache list`, `gh cache delete <key>`) or, for main, run the
workflow on main with `clean=true` (its result becomes main's newest entry).

Keep the own-library cache during ordinary development and build changed module endpoints.
A full `lake build --wfail` and lint belong to a completed integration batch with changed Lean
inputs, not each lemma. Reuse the recorded result when sources, generated assertions,
build/lint configuration and pinned dependencies are unchanged (for example, Python-only
or plan-only work). The [validation matrix](../../plans/unified-completion.md#study-workflow-and-validation-budget)
sets the cadence. After a targeted build, endpoint environment lint is
`lake lint -- --no-build TopologyByExample.Wip.<Endpoint>`; only arguments after `--`
reach Batteries' configured lint driver. Never clear a shared cache during worker builds.

**Warm builds in a new worktree (`tools/lean_cache.py`).** Each git worktree has its own
`lean/.lake`, so a new one starts cold. `uv run tools/lean_cache.py seed` fills a worktree that
has no `lean/.lake` with a copy of the `lean/.lake` of the closest other checkout: one with
byte-identical `lean-toolchain` and `lake-manifest.json`, ranked by how many of our sources
under `lean/` differ there or were never built there (it prints the choice and the runners-up;
`--from PATH` picks one, `--dry-run` only shows it). It then runs `lake exe cache get`, normally
a no-op. Lake checks content hashes, not paths or times, so the copy is accepted where it lands
and its stored messages still replay under `--wfail` (verified 2026-12-14: an incremental
`--no-build --wfail` at a new path found only the modules whose sources differed). On macOS it
clones with `cp -c` (APFS copy-on-write: a 29 GiB `.lake` takes about three minutes and almost no
space); on Linux with `cp --reflink=auto`, which makes a full copy on filesystems without
reflinks. Elsewhere, or if the clone fails, it makes a full copy in Python and says how large it
is; `--copy-mode plain` forces that. Only macOS has been tested.

`uv run tools/lean_cache.py build [lake build arguments]` adds Lake's local artifact cache,
shared by all worktrees, in `LAKE_CACHE_DIR`, else `TBE_LAKE_CACHE_DIR`, else
`$XDG_CACHE_HOME/topology-by-example/lake` (`~/.cache/...`). It runs `lake build --wfail`
reading the cache (a hit is restored into `.lake/build` as read-only hard links), and only if
that passes publishes our modules to the cache with `lake build --no-build`. A cache hit
replays no messages, so a module built with a warning elsewhere would pass `--wfail` silently;
publishing only after a `--wfail` build of the same targets keeps such modules out. The publish
step uses a generated copy of `lakefile.toml` (`lean/.lake/tbe-publish-lakefile.toml`) that
enables the cache for our package only, with `LAKE_ARTIFACT_CACHE=false` for the
dependencies, so Mathlib's files are never linked into the cache or made read-only. A
publish failure (for example, a source edited during the build) is reported but does not fail
the command; `--no-publish` skips it. Use it for builds in worktrees that share most sources
with others; a plain `lake build` is unaffected, since it never sets the cache directory.
Caveats: Lake never evicts (`status` shows the size, `prune` deletes artifacts no build
directory links to, `clean` deletes the cache; build directories keep their own links); info
messages of a module restored from the cache are not shown; run neither `prune` nor `clean`
during a build, and not two builds in the same worktree at once. CI and
`tools/lean_build_profile.py` do not use it (the profiler sets `LAKE_ARTIFACT_CACHE=false`, as
Lake otherwise reads any existing cache even under `--no-cache`).

**Measuring cold builds and local parallelism.** From the repository root, use
`python3 tools/lean_build_profile.py --cold --threads 4 --output work/build-baseline`
for a fixed-concurrency measurement, or `--threads auto` to use the local logical
CPU count. An explicit `LEAN_NUM_THREADS` is respected when `--threads` is omitted.
The tool first refuses to proceed unless Mathlib is prebuilt, moves this checkout's
own build directory aside, and runs `lake build --wfail --no-cache`. It records
wall and process CPU time, CPU model when available, input hashes, compiler exit status and overlapping
per-module elapsed times. It never deletes the previous build or the dependency cache. Run it with
no other build using this checkout; choose a fresh output directory for each run.
Other CPU-intensive work on the machine must be recorded when comparing timings.
Prefer paired before/after runs on the same machine; matching runner labels and
CPU counts alone do not establish comparable hardware performance.
Restored project artifacts and incremental runs are not cold-build measurements.

**Finite T₀ classification.** The 32-coordinate target is
`TopologyByExample.Wip.FiniteT0Compact`. Run `lake build --wfail` with that target
for development. To time the full table with unrelated imports cached, run
`python3 tools/lean_build_profile.py --cold-table --threads 4 --output work/table-profile`
from the repository root after building the library. It stages a temporary package
with the same sources and pinned dependencies. All transitive imports under
`Wip/` and `Slices/FiniteT0/` start cold, including the projected table, supporting
theory and upper bound. Lake checks that the other
imports are already built before timing starts. The tool rejects a successful run
if the rebuilt modules differ from the expected set. Setup and lint are excluded.
Checks runs this measurement on pull requests changing the target or these
dependencies, on manual runs and on the weekly clean run. The `finite-table-profile`
artifact contains the log and timing report. The target remains outside the
published library while under development.

`--profile TopologyByExample.Theorems.Example` instead recompiles one already-built
module into the measurement directory using Lake's module setup and compiler
options, with declaration/tactic profiling enabled. Its imports are prebuilt;
this is a focused profile, not a cold whole-project build. The GitHub runner size
is unchanged; local thread selection does not change CI resource allocation.
Scheduled and manually requested cold CI runs use the same measurement tool and
upload its log and JSON results as the `lean-cold-build-profile` artifact.

Batch compilation uses `-DElab.async=false` through Lake's `moreLeanArgs`:
Lake runs independent modules in parallel, while each module elaborates its
proofs synchronously. This reduces nested scheduling overhead. The editor's
options remain asynchronous. The standalone study verifier uses the same build
options, checked by `test_verifier_options_match_the_pinned_package_options`.

After a complete build, reproduce the clean CI environment lint from the repository root.

```sh
cd lean
lake lint -- --no-build TopologyByExample || exit
lake env python3 ../tools/lean_solution_lint.py
```

The root runs alone. Each temporary import module collects up to 256 solution
modules under the same `TopologyByExample` package root so Batteries checks their
declarations and shared dependencies together. This bounds memory and avoids
reloading the same dependencies thousands of times. Each group has a combined
environment, so global linters such as `simpNF` can see declarations from other
solutions. If a group fails to import, the script splits it recursively. A
linter failure always fails the run. The script removes its temporary modules
on exit and never modifies the library's import list.

Keep theorem statements, short attributions and proof explanations in Lean.
Put longer source discussions in the relevant study note and link to it from
the module docstring. Editing a bibliography then leaves the compiled module
and all its dependants unchanged.

### Keeping solution builds incremental

Use the catalogue entry's `lean_module` for the statement import. The namespace of
the declaration may differ from its module. For example, `RealBoxProductNormal`
lives in the namespace `TopologyByExample.OpenProblems.FrontierMined`, and its
module is `TopologyByExample.OpenProblems.FrontierMined.Questions`. Importing
`TopologyByExample.OpenProblems` would make a solution depend on every example
imported by the catalogue.

Keep shared proof helpers independent of the problem catalogue where possible.
Import the modules defining the particular spaces, theorems and instances they
use. When adding results to a widely imported space, consider a separate module
that imports the space and proves the new results. This lets Lake reuse compiled
statements and solutions that only depend on the definition.

The library never imports a problem statement or a submitted solution. Initially
put the entire proof in `OpenProblems/Solutions/`. When the library needs a
result from it, move the reusable construction or theorem into `Spaces/` or
`Theorems/` and state it there in mathematical terms. The solution imports
that module and applies the result to the catalogue statement. Keep the
contributor's authorship and disclosure with the extracted work. The same
dependency rule applies to generated checks and study certificates. Import
discovery uses the module defining a declaration, even if the declaration's
namespace still records its origin in a solution.

Lake builds `TopologyByExample` and `TopologyByExample.OpenProblems` independently.
The `TopologyByExample.OpenProblems.+` glob also builds every submission. Adding
a solution needs no change to either root. CI checks added and modified
non-generated modules outside `Wip/` on pull requests and pushes. It checks all
solutions on clean runs. Large changes share the clean lint driver's bounded
batches, which split recursively when modules cannot be imported together.

Run `uv run python -m topology_by_example.lean_dependencies --commits 100 --csv work/imports.csv --dot work/imports.dot`
from the repository root to inspect the graph. Each edge points from importer
to dependency. The report replays the most recent first-parent changes touching
the Lean library against today's graph. An edit counts a change to the file
itself. An invalidation counts a change to the file or any of its dependencies,
at most once per commit. Exposure multiplies this count by the number of
downstream modules. Scores overlap and should not be summed. Lake may reuse
an unchanged public interface, so use timings to verify suspected costs.

**Slice algorithm in Lean.** `Slices/Basic.lean` and `Slices/Horn.lean` are the generic framework:
properties `P : Fin n → SpaceProperty`, rows `Fin n → Bool`, Horn clauses, `SliceData` (clauses in
priority order, base rows, top space), witness expressions `Expr` (binary trees over the base spaces,
`Expr.base` and `Expr.node`; the node carries no operation) and the algorithm `SliceData.solve`. A tree is
evaluated by a `Combinator`, `.sum` or `.prod` (`Expr.evalBy`; `Expr.eval` reads every node as the disjoint
sum), for properties conjunctive for it (`SpaceProperty.SumConjunctive`, or `ProdConjunctive`: a product of
nonempty spaces has the property iff both factors do) and admissible base spaces (nonempty, for products).
Its theorems (`not_realises_of_solve_eq_refuted`, `realises_of_solve_eq_witness`, `solve_correct`,
`exists_realises_iff_consistent`; for any combinator `Outcome.CorrectBy`, `solve_correct_by`,
`exists_realises_iff_consistent_by`, and for products `solve_correct_prod`,
`exists_realises_iff_consistent_prod`, `ncard_setOf_realises_prod`) assume valid clauses, conjunctive
properties, a base library and the decidable `SliceData.Covers` (proved by `decide`). `Slices/S1.lean` instantiates it for S1
for any base library `S1.BaseSpaces`; `Slices/S1/Complete.lean` supplies the library from the space
files and states the unconditional results, `S1.solve_correct_library` and
`S1.exists_topCat_realises_iff_consistent` (named in `content/slices/s1.md`'s `lean` field). Name a
slice's module `Slices/<Id>.lean` (`s1` → `S1`), or give the slice a `lean_name` (the compactness study is
`Slices/S2.lean`), so the generator checks it. `Slices/S2.lean` instantiates the framework for the second
study for any `S2.BaseSpaces`; `Slices/S2/Complete.lean` supplies the library and states the unconditional
results, `S2.solve_correct_library` and `S2.exists_topCat_realises_iff_consistent` (named in
`content/slices/compactness.md`'s `lean` field), and `S2.ncard_setOf_realisable` (22). The study of the
separation axioms is `Slices/S4.lean` and `Slices/S4/Complete.lean` (`S4.solve_correct_library`,
`S4.exists_topCat_realises_iff_consistent`, `S4.ncard_setOf_realisable`: 19 of 512), named in
`content/slices/separation.md`'s `lean` field; the separation axioms' general theorems are in
`Theorems/Separation.lean`, products in `Operators/Product.lean`, the invariance of every property under
homeomorphism and the characterisation of spaces with at most one point in
`Theorems/HomeomorphInvariance.lean`, and the new spaces in `Spaces/` (`Mysior`,
`IndiscretePair`, `CofiniteNat`, `NonUrysohn`, ...). The connectedness study is `Slices/S6.lean` (with
`S6.prodConjunctive`; `S6.solve_correct` reads witnesses as products) and `Slices/S6/Complete.lean`
(`S6.solve_correct_library`, `S6.exists_topCat_realises_iff_consistent`, `S6.ncard_setOf_realisable`: 41 of
1024), named in `content/slices/connectedness.md`'s `lean` field; its general theorems are in
`Theorems/Connectedness.lean` (with `PathPreconnectedSpace`, path connectedness without nonemptiness),
`Theorems/Indiscrete.lean` and `Theorems/SierpinskiContinuum.lean` (Sierpiński's theorem on countable
partitions of continua, `IsPreconnected.subsingleton_setOf_inter_nonempty`), and its new spaces include
`Spaces/CombSpace`, `Spaces/ConeLexicographicSquare`, `Spaces/CofiniteReal`, `Spaces/TwoLimitSequence`
and `Spaces/UnitInterval`.
The generated per-row table checks use `decide +kernel` (plain `decide` exceeds the recursion limit at 512
rows). A slice's `lean` field
may also name its `count` theorem (the number of realised rows), checked like the others.

**Studies with open rows.** `Slices/Open.lean` extends the framework to a study whose rows include
some an open problem asks about: `SliceData.solveExcept` sets them aside (answering `open`), with
`solveExcept_correct`, completeness outside them, completeness given spaces for them, and bounds on the
number of realised rows. `Slices/S3.lean` instantiates it for the merged study (`S3.openRows`, the two rows
of Nyikos's question); `Slices/S3/Complete.lean` supplies the eighteen base spaces and states the
unconditional results (`S3.solve_correct_library`, `S3.exists_topCat_realises_iff_consistent` outside the
open rows, `S3.ncard_setOf_realisable_mem_library`: between 86 and 88); `Slices/S3/Conditional.lean` proves
completeness and the count of 88 under `𝔱 = ℵ₁` and under CH, each axiom an explicit hypothesis (named in
the study record's `conditional` field and checked by `SliceCheck.lean` with the axiom statements as
hypotheses). The study of metrizability, normality and compactness is `Slices/S5.lean` (four open rows,
`S5.openRows`), `Slices/S5/Complete.lean` (nineteen base spaces, Vaughan's space among them;
`S5.solve_correct_library`, `S5.exists_topCat_realises_iff_consistent` outside the open rows,
`S5.ncard_setOf_realisable_mem_library`: between 118 and 122) and `Slices/S5/Conditional.lean` (under `𝔱 = ℵ₁`
and under CH: completeness outside the two non-normal open rows `S5.nonNormalOpenRows`,
`S5.exists_topCat_realises_iff_consistent_of_towerNumber` and `..._of_ch`, and
`S5.ncard_setOf_realisable_mem_of_towerNumber`: between 120 and 122; the record's `conditional` entries name
them, with `except`; `S5.exists_realises_nonNormalOpenRows_iff_t2` reduces the two non-normal open rows
to the Hausdorff form of Vaughan's question). Its new theorems include `Theorems/CountablyCompactRegular.lean` (first countable,
countably compact Hausdorff spaces are regular), `Theorems/PlankNotNormal.lean` (the plank argument for
non-normal products), `Theorems/SeparationQuotient.lean` (what the T₀ quotient inherits; normal iff its
quotient is) and `Theorems/Katetov.lean`; its new spaces
`Spaces/VaughanSpace` (first countable, countably compact, Hausdorff, not normal, in ZFC),
`Spaces/LeftRay` and the Franklin–Rajagopalan variants (`FranklinRajagopalanInitial`, `...Point`,
`...Plank`, `...Sums`).

**The property phase.** The definitions of the grid's later properties (functionally Hausdorff,
semiregular, pseudocompact, locally relatively compact, countably paracompact, ultraconnected, strongly
connected, totally path disconnected, scattered, has an isolated point, sequentially discrete), regular open
sets, the subsingleton and indiscrete instances and the tactic `subsingleton_space` (side conditions of
spaces with at most one point) are in `Theorems/GridProperties.lean`; their invariance under homeomorphism
in `Theorems/HomeomorphInvariance.lean`. Their theory: `Theorems/SeparationVariants.lean`,
`Theorems/CompactnessVariants.lean`, `Theorems/Paracompactness.lean` (with Jones's lemma for countable
paracompactness and one direction of Ishikawa's characterisation), `Theorems/Category.lean` (Baire spaces,
second category, complete metrizability), `Theorems/ConnectednessExtremes.lean`,
`Theorems/Disconnectedness.lean`, and the countable chain condition along maps in
`Theorems/CountableChainCondition.lean`. Their transfers are with the other transfers in
`Operators/{Sum,Product,CountablePower,OnePoint,ClosedExtension}.lean`, and each space's values in its file
under `Spaces/` (the cofinite family's in `Theorems/CofiniteTopology.lean`; the empty and one-point spaces'
in `Theorems/Category.lean`). The instances of `Theorems/CompactnessVariants.lean` make local relative compactness and weak local
compactness imply each other under R₁, a cycle that instance search handles, as Mathlib's for
`LocallyCompactSpace`.

**`Wip/`, the holding directory.** When several agents write Lean for a study in parallel, put the
new files under `lean/TopologyByExample/Wip/` (module `TopologyByExample.Wip.<Name>`): the library
root does not import it, so `lake build` does not build it (build a file with `lake build
TopologyByExample.Wip.<Name>`), and the site does not present it among the Lean pages
(`lean_pages.HOLDING_DIRS`). When the study is integrated, move each file to its final place with
`git mv`, rename its module, add it to `lean/TopologyByExample.lean` and `lean/README.md`, and remove
the directory once it is empty. Promoted implementation copies are removed during integration;
the remaining modules are unfinished work, not part of the published library. See
[`plans/unified-completion.md`](../../plans/unified-completion.md) for their ownership and scope.
