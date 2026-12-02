# Python test performance

The initial performance pass was completed on 2026-11-30. The
[2026-12-01 follow-up](#check-cost-and-cadence-follow-up) below covers the merged
repository and the unified programme's validation schedule.

The owner requested faster Python tests after the minimal-Hausdorff follow-up's
629-test suite took 529.51 seconds. That baseline shared CPU with the Lean build
and a site build, so the full-suite comparison is an observed development-workflow
comparison, not an isolated speed ratio. The targeted measurements below compare
the old and new operations directly.

## Causes and changes

- Constructed expressions were evaluated afresh for every caller, including repeated
  subtrees and the same witnesses appearing in several studies. `content.evaluate`
  now caches them with the named rows, under a separate expression key and normalised
  axiom hypotheses. Existing cache invalidation clears both; copied content starts
  fresh. A 300-call nested-expression benchmark fell from 1.214 seconds to 0.00040
  seconds after the initial evaluation.
- Preferred-derivation selection scanned later phases even after choosing every
  derivation. It now stops at completion and skips the duplicate phase when there
  are no deferred clauses. Selection order and verification-status rules are unchanged.
- Frontier construction evaluated full proof trees for candidates that it immediately
  discarded as dominated. It now compiles the same clauses to bitsets, screens
  candidates, and constructs and cross-checks full derivations for retained candidates.
  Mixed statuses, contradictions and unsupported inputs fall back to the original
  evaluator. On 300 real product candidates, evaluation fell from 0.457 to 0.0278
  seconds, with exactly the same states. The real-data invariant test passed in
  35.09 seconds after these and the shared-engine changes.
- The real-site tests built the drafts site twice. A shared module fixture retains
  both consumers' checks while building it once.
- Lean highlighting allocated formatted `Markup` objects for each token. It now
  joins explicitly escaped fragments before wrapping the result. All 20,388 actual
  snippets produced byte-identical HTML; time fell from 5.13 to 2.70 seconds.
- The reader-vocabulary test searched every page separately for each of 6,183 Lean
  identifiers. A trie-factored literal regular expression now matches the same substrings
  in one pass per page. Across all 890 reader pages, compilation and scanning took
  0.426 seconds instead of 13.853 seconds; every page's result matched the old search,
  and deliberate insertion of every known identifier was detected.

Under the same profiling setup, site initialisation fell from 77.30 to 26.47 seconds
and rendering from 50.76 to 38.18 seconds. These include profiler overhead and are
not ordinary build times. No test or integration assertion was removed.

## Correctness checks

The new regressions cover expression-cache reuse and invalidation, separate axiom
hypotheses, filtered content, unknown-space lookups, frontier equality with the
original evaluator, side conditions and unconditional forward clauses, fallback on
mixed statuses and contradictions, parallel consistency checks, and HTML escaping.

An independent reviewer compared 2,800 derivation selections, 3,000 frontier
candidates and 600 HTML outputs with their previous implementations. Two edge cases
found in review (cache-key separation and the parallel contradiction diagnostic)
were fixed and gained regression tests. A separate 5,000-case propagation comparison
covered verification statuses, deferred clauses and contradictory systems exactly.
The identifier matcher also passed 14,000 independent differential comparisons;
unusually long names use a flat literal-pattern fallback to avoid recursion limits.

Use `uv run pytest --durations=20` to expose future regressions. Profiles and
benchmark scripts are kept under `work/performance-*` and are not tracked.

## Final measurements

The complete suite passes **639 tests in 170.65 seconds (2 minutes 50 seconds)**,
with ten new regression cases and no removed tests. An intermediate run before
the batched identifier scan passed 635 tests in 185.28 seconds.

The remaining largest individual costs are the real frontier invariant (33.45 seconds),
the published-site build fixture (31.40 seconds), and the shared drafts-site build
fixture (29.94 seconds). The entire reader-vocabulary check now takes 3.57 seconds,
down from 16.97 seconds in the intermediate run; the rest of that check still
extracts reader text and applies the prose rules.

Content validation and both generated-Lean checks pass without any output change.
The mathematical content is unchanged by this performance pass. The immediately
preceding proof checkpoint passed a clean Lean build and lint; no Lean source was
changed during these optimisations.

## Inventory-growth follow-up

With 203 spaces and 56 main properties, the real frontier invariant test took
244.03 seconds. It requested construction closures under every independent
axiom even though all its assertions concern the unconditional closure and
minimal gaps. Disabling those unused annotations preserves every assertion
and the full property and construction range. The synthetic conditional-witness
test still checks axiom annotations, classification and realization under an
assumed axiom. Independent review confirmed that the optional branch does not
change the values inspected by the real-data test.

The final full suite passed all 654 tests in 184.93 seconds, with this test
taking 19.03 seconds; a separate unconditional analysis took 18.54 seconds. These are workflow measurements rather than an
isolated benchmark. No mathematical content or frontier behaviour was changed.

## Check-cost and cadence follow-up

Investigated 1 December 2026 after integration checkpoint `81c49e44`: 263 spaces,
885 theorem records, 711 tests and 1,878 published pages. The latest full test run
before this follow-up took **251.17 seconds**. Its largest costs were the published
and drafts site fixtures (50.16 and 50.01 seconds), the real frontier invariant
(30.57 seconds), the three-mode remaining report (12.55 seconds), and a duplicate
link check (10.98 seconds). That run shared the broader integration workload;
these timings identify expensive work, not an isolated before/after speed ratio.

A fresh strict site build took **48.40 seconds**. Its main stages were page
rendering (18.18 seconds), HTML/link validation (10.59), study/grid reasoning
(9.21), and reading the Lean sources (3.75). Writing output took only 0.40 seconds.
A separate cProfile run confirmed the concentration in rendering, HTML parsing
and propagation; its 146-second total includes profiler overhead and is not a
normal build time. The profile began near the end of the ordinary build, so the
48.40-second observation is not claimed as a strictly isolated benchmark either.
The site reads Lean source text; these Python costs are not Lean compilation.

### Changes

- Explicit `integration` markers separate the 87 real-data/source/site checks
  from 624 synthetic tests. `uv run pytest -m 'not integration'` is an optional
  broad development check. The default `uv run pytest` still selects all 711.
  Focused files or cases remain preferable during an individual edit loop.
- Slice parametrization reads filenames at collection, matching the loader's
  ID rules, instead of loading the entire canonical content before deselection.
- The real publishing fixture now builds with `strict=True`. A fixture-local
  spy records the builder's actual HTML/link check; the link test requires one
  successful call on the built directory. The previous second traversal is gone.
  There is no persistent filesystem cache, and synthetic tests still check broken
  links, malformed HTML and strict rejection. Both real site modes remain.
- Full pytest already checks content/prose validation, the grid, every study,
  source differences and the exact bytes of ContentCheck, SliceCheck and
  MathlibCheck. The duplicate content/generator CLI steps were removed from the
  same CI Python job. The Lean job runs just the Mathlib-source test unavailable
  to that Python job. Pages still builds its actual deployment artifact.

The [unified plan](../plans/unified-completion.md#study-workflow-and-validation-budget)
and agent guides now select checks by changed inputs. Workers build affected
endpoints and run focused tests; the coordinator runs one full suite at a frozen
executable/content checkpoint. It supplies the local content/generator/site gates
without rerunning the same checks through standalone commands. CLI wrapper/option
changes still need focused CLI smoke checks. Inspect the test site's rendered
output where possible; produce another build when a separate deployment or preview
artifact is needed. Do not automatically run the fast selector and then the full
suite on every edit. Plan-only changes need no executable checks.

The first two integration batches each exposed a missing content-link target
only after the costly site fixture started. In both cases, a proof page linked
to a derived property with no separate Markdown file. Before the next finishing
gate, parse changed record bodies with the existing `Renderer.content_links`
and check the returned content paths against actual files. An all-record scan
of 3,651 records took **2.97 seconds**, with no site generation. This catches
missing targets early while retaining the complete publishing/draft link checks.
The same preflight must call `content_lint.lint_content` on the complete overlaid
content, including consistency metadata. `content.validate` alone does not run
that lint. The third batch exposed this distinction: mathematical prose and
plain-text cardinal formulas passed structural scratch validation but failed
prose lint, aborting the shared site fixture. The whole-corpus lint takes only a
few seconds and should precede the expensive finishing gate. Workers include it
in their single completed-parcel scratch check as well.

For prose/metadata repairs, rerun the affected content tests and real-site module
and retain unaffected Python and Lean evidence; do not restart the full gate.
A new general theorem can also change a family's preferred derivation: update
an expectation only after inspecting the actual theorem/condition chain, then
rerun that test. The batch-three family change was failure of countable
paracompactness implying failure of fully T4, discreteness and (under T1)
Alexandrovness under the same family hypothesis. It required no Python logic
change or repeat Lean build.

### Lean costs and cache policy

A fresh timed **warm unchanged `lake build --wfail` took 5.023 seconds**, with
zero compiled modules. Existing logs give these approximate costs; no cold build
or large certificate check was repeated just to measure it:

| Operation | Observed cost and scope |
| --- | --- |
| Clean own-library build, dependencies cached | About 191 seconds; 639 project modules compiled |
| Small canonical Novák proof refactor | About 33 seconds; 13 modules rebuilt, including ContentCheck (14 s) and SliceCheck (18 s) |
| Candidate / witness / classification certificates | About 285 / 384 / 3 seconds; reconstructed from existing artifact/log timestamps |

The two large certificates previously ran concurrently, so those numbers are
neither a serial benchmark nor a promise of completion time. A Lake message such
as `19619 jobs` counts cached dependency jobs too, not 19,619 recompilations.
ContentCheck imports 614 project modules and SliceCheck 627; changing a shared
declaration can invalidate expensive dependants even with a warm dependency cache.

Preserve both caches during normal work: Mathlib's prebuilt dependency cache under
`.lake/packages/` and our incremental output under `.lake/build/`. Fetch the pinned
prebuilt cache when needed; never build Mathlib from source. Delete only our output
for the single clean integration gate required when Lean inputs change. Reuse
recorded clean-build/lint evidence when sources, generated assertions, options,
lint configuration and pins are identical. This follow-up changes no Lean input,
so the successful clean build and lint at `81c49e44` remain applicable.

After a targeted endpoint build, `lake lint -- --no-build
TopologyByExample.Wip.<Endpoint>` passes that endpoint to the pinned Batteries
driver. `lake lint Module` alone does not restrict that driver. Full lint is still
required for changed canonical Lean or lint configuration. CI intentionally
caches dependencies but not our library output, preserving a clean independent
publication check; substantial verified pushes amortize that cost.
The owner further clarified that CI must not block goal-mode progress after local
verification. Push, release the freeze and continue ready work; check CI at natural
checkpoints, investigate failures and record the last observed status. A pending
run does not justify an idle watch or delay handoff. Plan-only follow-ups are
committed locally and included in the next substantial push.

Direct sparse-certificate invocations are not incremental Lake targets. Do not
repeat them for planning, prose or same-statement proof factoring. Refresh the
shared inventory and check affected certificates once when mathematical inputs,
recipes, generator logic or relevant pins change, preserving exact input/source
digests and verification status. F1's planned verifier owns reliable artifact
reuse; an unchecked generated manifest remains unchecked.

### Verification and remaining work

The new fast selector passed **624 tests in 31.97 seconds**, with 87 explicitly
deselected. The default full suite passed **all 711 tests in 233.81 seconds
(3 minutes 54 seconds)**. Its strict and draft fixtures took 49.10 and 49.26
seconds; the frontier invariant took 31.11 seconds. The two measurements ran
serially, without other heavy jobs; the fast run was
needed to validate the new selector and is not an extra recurring gate.

Independent review checked every real-site fixture consumer's marker, slice ID
collection against the loader, the real link-check spy, and coverage equivalence
with the removed CLI gates. Default coverage is preserved. `git diff --check`
passes. Relevant input evidence is the unchanged `lean/`, `src/`, `content/`,
`data/`, generator and dependency trees at `81c49e44`, plus this checkpoint's test
and workflow changes. Logs and the profile are under ignored
`work/check-performance/`; earlier clean Lean evidence is under
`work/unified-review/` and Checks run `46742823782`.

The full suite will still take minutes as the real library grows. Remaining
opportunities include cheaper rendering/HTML parsing, shared immutable test
inputs, and splitting large generated Lean checks. They require their own
measurements and correctness work; none is needed to stop running the current
expensive checks after each small parcel. Do not remove frontier invariants,
publication modes or kernel verification to make a timing smaller.

### Study-proof invalidation after the Good integration

The Good manifold changes only conditional study coverage; the unconditional
candidate set and its 454 witnessed patterns are unchanged. Nevertheless both
unconditional generated modules acquire all 83 newly canonical imports.
Removing import lines gives byte-for-byte identical remaining source in all
three certificate modules before and after this integration.
`CandidateCoverage.lean` and `AllWitnessRows.lean` import the complete canonical
catalogue, and `tools/study_certificate_bundle.py:environment_digest` hashes all
canonical Lean sources. The existing verifier therefore correctly rejects reuse
under its current broad contract and recompiles the unchanged ZFC classification.
The prior complete check took 678.1 seconds; the Good integration refresh
took 737.5 seconds. This is a concrete next automation
opportunity, separate from Python test runtime or a cold Mathlib cache.

Before another large mathematical batch, measure and implement narrower proof
imports and dependency-bound reuse. Generated assertions must import every
actual declaration dependency, including instances and quoted theorem proofs;
checking only property names or top-level recipes is insufficient. Reuse must
still bind the exact generated source, complete transitive proof dependencies,
Lean pin/options, and compiled artifacts, and reject stale or missing imports.
Keep complete inventory/provenance digests separately from the mathematical
proof identity. Do not edit successful evidence to bypass the existing verifier.

Acceptance cases should cover an unrelated conditional space addition (no old
ZFC proof compilation), a used theorem-body change (affected proof invalidation),
a used statement or recipe change, transitive dependency changes, stale compiled
imports, corruption, interruption/resume, and unchanged reruns. Compare the
emitted statements and kernel-checked results with a full fresh run. Preserve the
candidate-cover proof, existence checks, all property signs and standard-axiom
checks. The Good mathematical checkpoint retained those conservative checks. The
following section records the subsequent implementation and measurements.

### Measured proof reuse

[Automation batch 6](study-automation/batch-6.md) implements the proposal above.
One fresh 454-witness baseline took 750.8 seconds; restoring Good's conditional
space to the catalogue took 93.2 seconds with unchanged ZFC proof bodies. The
latter compiled only the current-statement interface (16.5 seconds), with zero
calls compiling the three large proofs. An ordinary rerun made no compiler
calls and took 75.9 seconds. All three non-import sources match the independently
checked full-catalogue source from the Good checkpoint.

This first implementation retains conservative checked imports; it does not
minimise declaration imports or add per-witness caching. The full dependency
probe reads about 8.6 GB across 12,366 modules, taking about 34 seconds. One fresh
union scan serves both contexts, and a second scan after checking protects
against concurrent changes. Reuse remains a substantial validation step,
including on unchanged invocations; it must not become a per-action habit.

Run `--verify` once for the combined substantive input batch. Reuse saved
inventory/opportunity reports for repeated planning questions instead of
verifying again to display recorded counts. Conditional contexts should share
one verified ZFC baseline in one update. Read-only evidence validation also
rehashes dependencies: regenerate an opportunity report when its inputs or
requested ranking change, then read the saved report. The full Python and
canonical clean-build/lint gates retain the existing change matrix, rather
than running after every helper lemma or CI completion.

## Publication checkpoint cost

The first canonical publication compiled the candidate-cover module in 305 seconds
and the 454-witness module in 620 seconds, in the same Lake build; classification
took 2.3 seconds. Those completed objects were retained through fixes to the
separate generated conditional checks. The full Python run took 371.1 seconds;
strict/draft site setup each took approximately 70–78 seconds. Follow-up runs
covered only affected modules, and the last diagram assertion reused successful
rendered output instead of rebuilding the site.

The initial inline conditional publication proofs hit their time budgets after
819.2 seconds. Reusing the existing shared-proof exporter reduced the actual proof
check to approximately 40 seconds, with the same statements and assumptions.
Final warning-free build/lint timing is in
[batch 7 verification](study-automation/batch-7/verification.json). On resumption,
consider retaining separately checked conditional proof modules with small fresh
interface checks, as the existing conditional workflow already does. Do not
repeat this entire compilation for status/planning questions or unchanged inputs.
Further modularisation is deferred to resumption; this wind-down reused the existing shared-proof engine.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
