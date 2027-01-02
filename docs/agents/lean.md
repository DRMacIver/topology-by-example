# The Lean library

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). Read this, with `lean/README.md` (every file described), before writing or moving Lean.

## Build and conventions

Build the library directly. Check catalogue inputs, solution awards and study replay
as described in [verification](../verification.md). Only generate Lean as a one-time
starting point for an author. Builds and checks always use the edited source.

The Lean 4 project is in `lean/` (library `TopologyByExample`; see `lean/README.md`). It pins
Mathlib to commit `d747d5237e0ed5c590edf2e8a9bf17702373c0a4` (2026-11-29) with toolchain
`leanprover/lean4:v4.37.0-rc1`. Mathlib is a [vendored path package](../../lean/vendor/README.md).
Build from `lean/` with `lake exe cache get`, `lake build --no-build Mathlib`, then `lake build --wfail`.
Keep upstream mathematical files byte-identical. Add project definitions and bridges in
`TopologyByExample`. Check the import closure with `uv run python tools/vendor_mathlib.py check`
from the repository root when imports change.
**Never build Mathlib from source**: always use the prebuilt cache. Lean code follows Mathlib's
style and naming conventions, and its standard linter set is enabled. The build must pass with no errors
and no warnings: check with `lake build --wfail`. `lake build` applies the syntax linters (line
length, headers, style); `lake env lean File.lean` does not. An incremental `lake build --wfail` is
the normal check: Lake replays the stored messages of every up-to-date module, so an old warning
fails it as a new one does (verified 2026-12-05, below). Rebuild our library from scratch
(`rm -rf lean/.lake/build`; Mathlib's cache is elsewhere and untouched) only after changing the
toolchain, the manifest or the lakefile, or when a build behaves unexpectedly. `lake lint` runs the
environment linters (`docBlame`, `simpNF`, ...), which `lake build` does not. Run it on the modules you
changed; linting the whole library is blocked (see "Environment lint" below).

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
parent touches `lean/` (except `lean/Textbooks/` and Markdown), the build, lint, sharding and
verifier scripts (`tools/prune_lean_cache.py`, `tools/lean_solution_lint.py`, `tools/lean_lint_guard.py`,
`tools/lean_ci_shards.py`, `tools/check_awards.py`, and the `.lean` verifier scripts under `tools/`),
`.github/actions/restore-lean-deps/`, `checks.yml`, or the catalogue, crosswalk and solution inputs.
After the build the job checks these inputs against the compiled declarations.
When only the Counterexamples test's inputs change (`content/`,
`data/`, `notes/open-problems-survey/`, the Python package outside `site/` and editorial/export
helpers, `tools/lean_env_export.lean`, `pyproject.toml`, `uv.lock`), the job runs that test, which
reads only Mathlib's sources, without compiling or linting. The job also compiles the proofs
that the query engine emits in `rust/tbe-query-core/tests/hegel_properties.rs`, random queries included,
after a build, and against main's library when only the engine changes. In that case the base commit's
cached build is used as restored. If main has not saved it (its run is unfinished, was superseded, or
never ran, as for the bounds-snapshot commits), the job restores the newest other build, prunes deleted
modules and runs an incremental `lake build --wfail` before the proofs, without linting; `decide-cold`
applies as below, and a base that is too far ahead of the cache gets a full cold run. Theory discovery
is not run in CI. Otherwise the job's steps are skipped and the required check still passes. On the warm
path, a pull request mounts the SquashFS + OverlayFS dependency cache (`lean-sqfs-v7`, ~15–25s) and
immediately restores main's cached build of the base commit if present, or failing that the newest
matching cache on main, without waiting for an in-flight main run.

The cache prefix depends on the toolchain, manifest and lakefile. A warm run re-elaborates and
kernel-checks every changed module, and a dependent only when the hash of an imported artefact (its
public interface) changed; everything else is replayed. When the SquashFS dependency image is built
on a cache miss, `lake build --no-build Mathlib` confirms that every dependency comes prebuilt, so
CI never builds Mathlib. A scheduled run every Monday builds the library from scratch, as does any
run with no matching cache, any manual `clean=true` dispatch, or a diff whose estimated warm
single-runner rebuild exceeds our fanout/time thresholds (`>= 80` changed `.lean` files, `>= 250`
transitively impacted modules, or `>= 420s` estimated single-runner wall time via
`tools/lean_ci_shards.py decide-cold`) — all of which use the persistent multi-wave DAG sharder
below (`tools/lean_ci_shards.py`). To force one, run the Checks workflow by hand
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
A full `lake build --wfail` and a lint of the changed modules belong to a completed integration
batch with changed Lean inputs, not each lemma. Reuse the recorded result when sources, original catalogue claims,
build/lint configuration and pinned dependencies are unchanged (for example, Python-only
or plan-only work). The [validation matrix](../../plans/unified-completion.md#study-workflow-and-validation-budget)
sets the cadence. After a targeted build, endpoint environment lint is
`lake lint -- --no-build TopologyByExample.Wip.<Endpoint>`; only arguments after `--`
reach the lint driver. Never clear a shared cache during worker builds.

**Warm builds in a new worktree (`tools/lean_cache.py`).** Each git worktree has its own
`lean/.lake`, so a new one starts cold. `uv run tools/lean_cache.py seed` fills a worktree that
has no `lean/.lake` with a copy of the `lean/.lake` of the closest other checkout: one with
byte-identical `lean-toolchain`, `lake-manifest.json` and `vendor/mathlib/snapshot.json`.
It also copies `lean/vendor/mathlib/.lake` if absent. Donors are ranked by how many of our sources
under `lean/` differ there or were never built there (it prints the choice and the runners-up;
`--from PATH` picks one, `--dry-run` only shows it). It then runs `lake exe cache get`, normally
a no-op. Lake checks content hashes, not paths or times, so the copy is accepted where it lands
and its stored messages still replay under `--wfail` (verified 2026-12-14: an incremental
`--no-build --wfail` at a new path found only the modules whose sources differed). On macOS it
clones with `cp -c` (APFS copy-on-write: a 29 GiB `.lake` takes about three minutes and almost no
space); on Linux with `cp --reflink=auto`, which makes a full copy on filesystems without
reflinks. Elsewhere, or if the clone fails, it makes a full copy in Python and says how large it
is; `--copy-mode plain` forces that. Only macOS has been tested.

When no compatible sibling checkout exists (such as in a cloud sandbox), on Linux `x86_64`
`uv run tools/lean_cache.py seed` falls back to prebuilt GitHub Releases published by
`.github/workflows/lean-release.yml` (implemented in `tools/lean_release.py`). That workflow runs
after green `Checks` runs on `main` (with a nightly `schedule` safety net), publishes the pinned
toolchain, Lake packages, and any vendored Mathlib cache once per dependency hash
(`lean-deps-linux-x64-*`), and publishes `lean/.lake/build` at most once every 23 hours (or
immediately when `lean-toolchain`, `lake-manifest.json`, `lakefile.toml`, or
`vendor/mathlib/snapshot.json` changes) partitioned into subsystem tarballs (`core`, `forcing`,
`open-problems`, `external-libs`, chunked at `<= 1500 MiB`). Pass `--for <ModuleOrPath>` to
download only the subsystems reachable from your target's imports, or `--subsystems core,...` to
choose explicitly; plain `seed` restores all subsystems so full `lake build --wfail` stays instant,
and runs `tools/prune_lean_cache.py` afterwards. This downloads several GiB and unpacks over 20 GiB;
pass `--no-release` to stay offline. The checksums come from the same release as the archives, so
they detect corruption, not tampering.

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
This is a local measurement: CI does not run it. The target remains outside the
published library while under development.

`--profile TopologyByExample.Theorems.Example` instead recompiles one already-built
module into the measurement directory using Lake's module setup and compiler
options, with declaration/tactic profiling enabled. Its imports are prebuilt;
this is a focused profile, not a cold whole-project build. The GitHub runner size
is unchanged; local thread selection does not change CI resource allocation.
Scheduled, manually requested `clean=true`, cache-miss, and large/high-fanout CI
runs execute the parallel multi-wave cold build described below rather than a single-runner build.

Batch compilation uses `-DElab.async=false` through Lake's `moreLeanArgs`:
Lake runs independent modules in parallel, while each module elaborates its
proofs synchronously. This reduces nested scheduling overhead. The editor's
options remain asynchronous. The standalone study verifier uses the same build
options, checked by `test_verifier_options_match_the_pinned_package_options`.

**Environment lint.** Only CI lints the whole library: the changed modules on a warm run, and every module
on a cold one, which happens at least weekly. A linter process maps the compiled files of every
module it imports, and each worktree has its own copy of them. On 2026-12-28 full lints running in several
worktrees filled the macOS vnode table, which stopped `launchd` and panicked the kernel. `lake lint` therefore
runs `tools/lean_lint_guard.py` first. It refuses a lint with no targets, or whose targets load more than 2500
library modules counting imports. Vendored libraries are not counted. Any single module except the root is well within that. If your changed modules
exceed it together, lint the ones most likely to fail and leave the rest to CI. Do not work through the library
in smaller pieces or call `runLinter` directly.

CI lints with `tools/lean_solution_lint.py`, which the same guard limits outside GitHub Actions. Each run
imports up to 600 modules together under the `TopologyByExample` package root so Batteries checks their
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
put the entire proof in a new module under `OpenProblems/Resolved/`. When the library needs a
result from it, move the reusable construction or theorem into `Spaces/` or
`Theorems/` and state it there in mathematical terms. The solution imports
that module and applies the result to the catalogue statement. Keep the
contributor's authorship and disclosure with the extracted work. The same
dependency rule applies to the main catalogue checks. Import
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

## Cold-build architecture, main-theory structure, and integrating open problems

> **Scope — main theory only, not standalone open-problem submissions.**
> The structuring rules below apply to **main-theory Lean** (`Spaces/`, `Theorems/`, `Operators/`,
> `Properties/`, `Cardinals/`, `Axioms/`, `Forcing/`, `Slices/`, `BooleanAlgebra/`, etc.), to
> **integrating solved open problems into the main library**, and to changes touching the Lean CI
> pipeline. They do **not** apply to standalone open-problem submissions under
> `lean/TopologyByExample/OpenProblems/Resolved/`, which remain self-contained, conflict-free PRs
> following [`data/open-problems/solutions/README.md`](../../data/open-problems/solutions/README.md)
> and [Keeping solution builds incremental](#keeping-solution-builds-incremental) above.

CI is tuned to keep **cold Lean builds under 10 minutes** on GitHub Actions (public-repo limit of 20
concurrent 4-vCPU `ubuntu-latest` runners) while keeping **warm incremental PR builds well under 1
minute** (`lake build --wfail` typically 18–37s). Understanding how the pipeline works makes it easy
to avoid accidentally regressing either number.

### How the CI Lean pipeline works

1. **Change detection (`lean-plan` in `.github/workflows/checks.yml`).**
   On pull requests, `lean-plan` diffs against the merge commit's first parent (`base`) using
   `build_paths` / `not_build`. Docs-, prose-, site-, journal-, and `lean/Textbooks/`-only PRs skip
   Lean compilation and linting entirely. When Lean inputs do change, or an engine-only PR's base
   commit has no cached build, `lean-plan` compares `HEAD` against the commit of `main`'s newest
   matching build cache (`lean-build-v1-...`).
2. **Warm incremental path (`cold=false`).**
   A single runner mounts the read-only SquashFS + OverlayFS dependency cache (`lean-sqfs-v7` via
   `.github/actions/restore-lean-deps/`, ~15–25s instead of ~86s tar unpack, prebuilt with
   `lake build --no-build Mathlib` and `batteries/runLinter`), restores `main`'s newest
   `lean/.lake/build` immediately (without waiting on an in-flight `main` run), runs incremental
   `lake build --wfail`, verifies claims/awards, and lints only changed modules.
3. **Cold sharded path (`cold=true`).**
   Triggered by weekly Monday `schedule`, manual `clean=true`, a build-cache miss (toolchain,
   manifest, Mathlib snapshot, or lakefile change), or a high-cost diff relative to the restored cache (`tools/lean_ci_shards.py decide-cold`:
   `>= 80` changed `.lean` files, `>= 250` transitively impacted downstream modules from public-interface
   edits, or `>= 420s` estimated single-runner wall time — while keeping purely indented `theorem`/`lemma`
   proof-body edits on the fast warm path):
   - **Planning (`tools/lean_ci_shards.py plan`)**: scans `lean/lakefile.toml`, the live `.lean`
     import graph, and measured module timings in `tools/lean_ci_timings.json` to build a multi-wave
     DAG plan (up to 9 waves) for persistent workers: `17` workers on `main`/`clean`, `18` on PRs
     when Monographs skip, and `19` on weekly `schedule` (plus 1 Merge runner = 18–20 runners total).
     `lean-plan` uploads `/tmp/lean-shard-plan.json` and a minimal `lean-src.tar.zst` bundle
     (excluding `.lake`, `Textbooks`, and `Wip`). The plan, worker outputs and download
     patterns share the planning job's attempt prefix. A full rerun can assign different
     modules to a worker, so the REST client also filters artifacts by this prefix.
     Do not rerun a failed worker on its own (`gh run rerun --failed`): it measures its
     speed again, so its rebalanced share can differ from what the other workers built.
     Use a full rerun. If every worker passed, rerunning only the merge job is safe.
   - **Turns (`wait-turn`, the last step of `lean-plan`)**: a worker holds its runner while it waits
     for its siblings, so several cold builds at once can each get a few runners and time out together
     (2026-12-27). A cold build therefore starts its workers only when the runners can hold them beside
     the builds ahead of it: pushes to `main` first, then the oldest run. A pull request opened in a
     burst can show "Lean plan" as running for a long time; it is waiting. If the queue cannot be read,
     or after five hours, the build goes ahead.
   - **Wave 0 speed calibration & adaptive rebalancing**: workers boot once, mount the SquashFS
     deps image, and build Wave 0 (`20s` budget, zero duplication) to measure live per-VM speed
     ratios (GitHub runners vary ~0.72x–1.38x). After syncing Waves 0, 1, and 2, every worker and
     Merge deterministically run `rebalance --after-wave k` using `_ci_speeds/w{k}-{W}.json` so
     slower VMs get proportionally less work and faster VMs get more (auto-tuning wave budgets and
     capping leftover `extra_merge` work).
   - **Dual barrier-free silos**: two large external proof libraries have long, self-contained
     dependency chains and zero `TopologyByExample` imports, so they run continuously on dedicated
     VMs outside the wave barriers instead of stalling every wave:
     - `silo-0`: `HilbertSmith` / `HSFormal` + `TauCeti` + `OAI` (assigned to a fast VM; once done,
       it replays Wave 1–2 rebalances, catches up on Waves 1–5 via pipelined streaming `sync-wave`,
       and **rejoins Wave 6** to help finish the final wave).
     - `silo-1`: `VaughtConjecture` + `InfinitaryLogic` + `Palomar` / `PalomarProof` (assigned to
       the slowest VM, absorbing the slowest runner out of every wave barrier; does **not** rejoin
       Wave 6).
   - **Pipelined `Lean` Merge job**: runs concurrently from the start of the build. It streams and
     lints Waves `0 .. W-2` in the background while workers compile the next wave; pre-dumps
     `/tmp/catalogue-payload.json` and `/tmp/awards-payload.json` during Wave 1 wait; prioritizes
     early-check targets (`Crosswalk.AssertDecl`, `Slices.S1.Complete`, `study_inputs.lean` imports,
     `Axioms.Independence.PFA`, `ForbiddenTriples.Generated.Rules`) so `test_compiled_claims.py` and
     `study_inputs.lean` complete free during Wave 2–4 waits; runs incremental early `catalogue`
     (`probe-indices`, `TBX_CHECK_WORKERS=4`) during Wave 5 wait and incremental early `check_awards`
     (`--incremental-state`, `TBX_CHECK_WORKERS=4`) during Wave 6 wait; streams Wave 6 via pipelined
     `sync-wave`; runs `lake build --wfail` in parallel with single-batch (`BATCH_SIZE = 600`)
     pre-merge lint and `RankExport.lean`; and finishes the remaining complement of `catalogue`
     (Bucket A) and `check_awards` + `merge-post` lint (Bucket B) in **2 balanced buckets**.

### Structuring main-theory Lean

Follow these practices whenever authoring, refactoring, or consolidating modules in the main library
(`Spaces/`, `Theorems/`, `Operators/`, `Properties/`, `Cardinals/`, `Axioms/`, `Forcing/`, `Slices/`,
etc.):

1. **Keep individual modules under `~15–20s` CI compile time (hard ceiling `~30s`).**
   Cold CI builds in synchronized waves across 17–19 workers: a single 60–90s file becomes a wave
   straggler that idles 16+ runners waiting for it. When a module grows heavy, split it into a shared
   `Helpers`/`Base` module plus **parallel** `Part01`, `Part02`, ... modules (and, if downstream code
   expects one import, a thin `public import` facade — see `MediumCluster5MainClosures` or
   `PolishSpacesPseudoArc`).
2. **Keep the dependency DAG wide and shallow, not a linear chain.**
   Prefer `Base → {Part01, Part02, Part03}` over `Part01 → Part02 → Part03`. Deep serial chains raise
   the graph's critical path (`max_cp_s`), forcing extra sequential waves (each adding ~22s of sync
   overhead across all workers). Similarly, do not bundle unrelated proofs into one linear chain of
   `ConsolidatedPart01 → ConsolidatedPart02 → ...` files.
3. **Keep imports narrow.**
   Never write `import Mathlib`, `import TopologyByExample`, `import TopologyByExample.Core`, or
   `import TopologyByExample.OpenProblems` in a library module. Import only the specific Mathlib and
   `TopologyByExample` modules actually needed. Note that `lean/lakefile.toml` already builds
   `Theorems.+`, `Spaces.+`, `Operators.+`, `Axioms.+`, and `OpenProblems.+` via globs; nothing inside
   the library should ever import the root `TopologyByExample.lean` index.
4. **Protect warm incremental builds on high-fanout files.**
   Foundational files (`Prelude.lean`, `Properties/`, `Theorems/GridProperties.lean`, core `Spaces/`
   definitions) sit beneath hundreds or thousands of downstream modules. Editing a proof body inside
   an existing `theorem` leaves its public `.olean` hash unchanged and does not cascade, but adding
   or modifying any `public` declaration invalidates every transitive importer. Keep high-fanout
   files small and stable: put newly proved derived theorems or extra property facts for an existing
   space in a separate leaf/extension module that imports the space rather than appending to the
   space's core definition file.
5. **Avoid bare `simp`-family calls in non-trivial proofs.**
   Bare `simp`, `simpa`, `dsimp`, and `simp_all` search the full Mathlib simp set and are the single
   largest avoidable source of Lean elaboration CPU time. Prefer `simp only [...]`, `simpa only [...]`,
   `dsimp only [...]`, and direct `rw` / `exact` / `refine` (use `simp?` during authoring and keep
   the squeezed `simp only [...]`).
6. **Preserve both barrier-free external silos.**
   - `HSFormal`, `TauCeti`, `OAI` (`silo-0`) and `VaughtConjecture`, `InfinitaryLogic`, `Palomar`,
     `PalomarProof` (`silo-1`) must have **zero** imports of any `TopologyByExample.*` module.
   - No shared or mid-DAG `TopologyByExample` module may import either silo. Connect them only
     through tiny leaf bridge modules (such as `OpenProblems/Resolved/ExternalHilbertSmith.lean`,
     `OpenProblems/Resolved/ExternalOAI.lean`, `OpenProblems/Resolved/ExternalVaught.lean`, and
     `Theorems/Consolidated/ExternalHilbertSmith.lean`) so the silos stay off the main wave barriers
     and `extra_merge` stays tiny.
   - The libraries under `lean/ComplexDynamics` and `lean/Moise` are not a silo: the main library imports them, so the
     waves build them. `TauCetiPlane` also imports some `TauCeti` modules. The waves own and upload
     those, and `silo-0` builds its own copy (`shared_inputs` in `tools/lean_ci_shards.py`).
7. **Handle Lean 4 `module` visibility (`import all`) when splitting files.**
   This library uses Lean 4's `module` system. `import all Foo` exposes `private` declarations
   defined directly in `Foo`, **not** `private` declarations moved into a `public import`ed submodule
   `FooBase`. Before splitting a module, check `grep -rn "import all.*<Mod>" lean/TopologyByExample/`
   and either make shared helpers `public` (adding docstrings so `docBlame` passes) or add
   `import all <ModBase>` to the callers.
8. **Respect CI workflow and sharder invariants** (when editing `.github/workflows/checks.yml`,
   `tools/lean_ci_shards.py`, `tools/check_awards.py`, `src/topology_by_example/catalogue.py`, or
   `tools/lean_solution_lint.py`):
   - `lean-worker` jobs have **no `.venv`** — `tools/lean_ci_shards.py` must stay stdlib-only
     (enforced by `tests/test_lean_ci_shards.py::test_lean_worker_job_never_uses_venv`).
   - Do not run 3+ heavy concurrent Lean processes on the 4-vCPU Merge runner (keep post-build checks
     in 2 balanced buckets; 3 concurrent Lean processes thrash CPU and make checks slower).
   - Keep early incremental `catalogue` in the Wave 5 wait (moving it into Wave 6 overruns fast Wave
     6) and early incremental `check_awards` in the Wave 6 wait.
   - Keep `silo-1` (`Vaught`, slowest VM) out of Wave 6 rejoin; only `silo-0` rejoins Wave 6.
   - Keep `lean-plan`'s `build_paths` / `not_build` accurate so non-Lean PRs skip Lean build and lint.
   - After large Lean additions or refactors, refresh `tools/lean_ci_timings.json` from a clean CI
     log if shard balance drifts, and always run `uv run pytest -n 0 tests/test_lean_ci_shards.py`
     after changing any sharder or workflow logic.
   - In a long proof, give a slow `nlinarith` the facts it needs with `nlinarith only [...]`. Without
     `only` it tries the product of every pair of facts in scope, which can take ten seconds or more.

### Integrating solved open problems into the main theory

Standalone open-problem submissions land under `lean/TopologyByExample/OpenProblems/Resolved/` first
so contributors can submit self-contained, conflict-free PRs without worrying about library
organization. When a future session promotes or integrates a solved open problem's mathematics
(a new space, operator, cardinal bound, or general theorem) into the main theory, do the cleanup
there:

1. **Keep the dependency boundary one-way.**
   Main-library modules (`Spaces/`, `Theorems/`, `Operators/`, `Cardinals/`, `Axioms/`, `Slices/`,
   etc.) must **never** import `TopologyByExample.OpenProblems.*`. The direction is always
   `OpenProblems/Resolved/<Sol> → main library`.
2. **Extract reusable mathematics into focused, well-factored modules.**
   Move the mathematical construction or theorem out of `OpenProblems/Resolved/` into its subject
   directory (`Spaces/<Name>.lean`, `Theorems/<Topic>.lean`, `Operators/<Op>.lean`,
   `Cardinals/<Topic>.lean`, `Axioms/<Topic>.lean`), stated in clean mathematical terms rather than
   catalogue problem IDs. Apply all main-theory rules from the section above during extraction:
   - split any `> 20s` file into `Base` + parallel `Part01`/`Part02` leaves instead of one monolith;
   - replace broad imports with narrow module imports;
   - squeeze bare `simp`/`simpa`/`dsimp`/`simp_all` calls to `simp only [...]` where practical;
   - avoid appending new public declarations to high-fanout core files when an extension/leaf module
     works just as well.
3. **Preserve human authorship and AI disclosure.**
   Keep the original human contributor's `Copyright`, `Authors:`, and honest AI disclosure in every
   extracted file (`AGENTS.md`, "AI authorship"). If you substantially restructure or split a file,
   retain the original attribution and add your own honest disclosure sentence.
4. **Turn the `OpenProblems/Resolved/` file into a thin adapter.**
   Replace the duplicated proof in `OpenProblems/Resolved/<Sol>.lean` with an import of the new
   main-theory module(s) plus the exact `lean_module` of the catalogue statement (never
   `TopologyByExample.OpenProblems`), applying the extracted theorem to close the catalogue `Prop`.
   Leave `data/open-problems/solutions/<ID>.yaml` pinned points untouched (and keep
   `lean_declaration` pointing to a valid theorem of the exact expected type — if you rename or move
   the declaration, update `lean_declaration` without altering `points`, and verify with
   `tools/check_solution_points.py`).
5. **Register cleanly without bloating shared roots.**
   Remember that `lean/lakefile.toml` already builds `Theorems.+`, `Spaces.+`, `Operators.+`, and
   `Axioms.+` automatically. Add new canonical public-facing modules to `lean/TopologyByExample.lean`
   as needed (for example, modules under `Cardinals/`, `Forcing/`, or `Slices/` that are not covered
   by a separate glob, or published spaces/theorems), and avoid adding anything to `Prelude.lean` or
   `Core.lean` unless it is genuinely foundational across the library.
6. **Keep external-silo integrations isolated.**
   If an open-problem solution relies on `HSFormal`/`TauCeti`/`OAI` or `Vaught`/`InfinitaryLogic`/
   `Palomar`, keep those external libraries completely free of `TopologyByExample` imports and expose
   only a thin leaf bridge module in `Theorems/` or `OpenProblems/Resolved/`.
7. **Verify incrementally before opening a PR.**
   ```sh
   (cd lean && lake build --wfail <ExtractedModule> <AdapterModule>)
   (cd lean && lake lint -- --no-build <ExtractedModule> <AdapterModule>)
   uv run tools/check_no_wip_imports.py
   uv run python -m topology_by_example.catalogue
   uv run tools/check_awards.py
   uv run tools/check_solution_points.py --base origin/main
   ```
   When integrating many modules in one batch, finish with `uv run tools/lean_cache.py build` (or
   `(cd lean && lake build --wfail)`) and a lint check on the changed modules.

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
`Slices/S2.lean`), so the catalogue checks it. `Slices/S2.lean` instantiates the framework for the second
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
The catalogue test compares the compiled decisions with Python. A slice's `lean` field
may also name its `count` theorem (the number of realised rows), checked like the others.

**Studies with open rows.** `Slices/Open.lean` extends the framework to a study whose rows include
some an open problem asks about: `SliceData.solveExcept` sets them aside (answering `open`), with
`solveExcept_correct`, completeness outside them, completeness given spaces for them, and bounds on the
number of realised rows. `Slices/S3.lean` instantiates it for the merged study (`S3.openRows`, the two rows
of Nyikos's question); `Slices/S3/Complete.lean` supplies the eighteen base spaces and states the
unconditional results (`S3.solve_correct_library`, `S3.exists_topCat_realises_iff_consistent` outside the
open rows, `S3.ncard_setOf_realisable_mem_library`: between 86 and 88); `Slices/S3/Conditional.lean` proves
completeness and the count of 88 under `𝔱 = ℵ₁` and under CH, each axiom an explicit hypothesis (named in
the study record's `conditional` field and checked by the catalogue verifier with the axiom statements as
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
