# Mechanical opportunity ranking

This batch executes milestone 2 of [the active plan](../../plans/unified-completion.md)
against the checked baseline of 424 witnesses among 1,077 canonical candidates.
The first batch's workflow and tests are committed at `e8bdb894` and pushed.
Checks and Pages were last observed running at that checkpoint; work continues
without waiting for CI. Both workflows at the preceding tooling checkpoint
`3d69c46d` passed.

## Scope and ownership

The `study_update` worker owns new `tools/study_opportunities.py` and
`tests/test_study_opportunities.py`. Deliver signed-property strata, minimal
unresolved combinations and exact hypothetical missing-fact bundles, with stable
statement/task IDs, concrete target rows and reproducible selection commands.
Reuse the canonical implication solver and partial-witness frontier calculation.
No search expansion, proof compilation or canonical edits belong in reporting.

The coordinator owns independent review, real acceptance, documentation and the
updater's redundant-proof reuse fix. One full Python suite already passed on
batch 1; this parcel's isolated additions receive focused independent checks
before the next coherent integration gate. No clean Lean build is warranted
unless canonical Lean inputs change.

## Evidence boundary

A missing-fact bundle lists every additional signed study value needed by a
particular partial recipe to match one full target. It is hypothetical even if
consistent with canonical implications. Check all known result properties and
established side conditions, including coordinates outside this study. That SAT
check does not encode every joint operator-transfer constraint and cannot prove
realizability. A fixed recipe realizes at most one full row; alternative bundles
must not be summed as simultaneous gains.

Deduplicate statements by normalized recipe, property, sign and assumption
context. Count distinct target rows and report overlaps. Operator/property
groupings are navigation aids, not general theorems without hypotheses. The
report must reject stale or tampered study artifacts and never convert missing
witnesses into literature-open claims.

## Reusing identical generated proofs

Independent regression testing confirmed that an additional recipe for an
already witnessed row could force a full Lean recheck, despite unchanged
selected proof sources. The updater now compares the complete generated manifest
and all three source byte strings with the recorded artifacts. When identical,
it preserves prior evidence; the existing verifier still checks dependency
readiness, environment identity and compiled hashes.

The regression failed before the fix; all 27 updater/bundle tests passed after
it in 4.11 seconds. Real acceptance added a redundant iterated sum to the current
recipe inputs. Replay and generation completed in **34.489 seconds**, including
7.125 seconds for verification readiness/reuse. Both bundle and verification
reuse were recorded; all **424 checked witnesses and 653 remaining candidates**
were preserved, with 8,854 retained recipes. No Lean recompilation was required.
Raw evidence is in ignored `work/study-automation/batch2/`.

The refreshed run input digest is
`b029239f02499823ba4a5c16616692e93f5c65851e28b2009ca4e6fd54bcce59`;
the canonical mathematical digest remains
`13c6742dae516edef2471b63065262756ad1ff884711441e8bbe234c82fb813e`.

## Opportunity report acceptance

The [reporter](../../docs/study-opportunities.md) is implemented. Its 28 original
tests plus an independent 30-fixture finite-model oracle cover context integrity,
partial frontiers, hidden constraints, alternative completions, overlap counting
and reproducible task selection. All **71 focused tests** across the reporter,
updater, inventory and certificate bundle passed in **4.85 seconds**. The last
full gate remains batch 1's 1,037 tests; the next integrated gate will include
these additions and the selected mathematical package together.

The frozen real report took **7.653 seconds**: validation 0.388, replay 7.078,
ranking 0.186. It retains 891 partial recipes and 1,972 hypothetical recipe/target
bundles with at most three missing study facts, involving **246 distinct target
rows**. Of these, **79** have a one-fact recipe. Full-context consistency rejected
eight recipe/target pairings; the three-fact union shrank from 181 to 180, and
the overall union from the exploratory 247 to 246. There are 2,894 distinct
ground fact tasks and 95 minimal unresolved combinations through size three.
An exact task's emitted reproduction command returned the identical task.

These are potential alternative targets, not new witnesses or proved
obstructions. The canonical study still has 424 checked witnessed patterns and
653 remaining candidates.

## Selected mathematical parcels

- **Arc products.** Two exact one-fact targets are
  `product(gao-space, indiscrete-reals)` at
  `0000000100111100001000000000` and
  `product(indiscrete-reals, integer-broom)` at
  `0000000100111000001000000001`. The new generic rule makes a product arc
  connected when one factor is path connected and the other is indiscrete with
  cardinality at least continuum. Its endpoint, lint, generated transfer checks,
  concrete applications and axiom checks passed; a separate agent approved the
  mathematics and exposition. Canonical replay over all 8,854 recipes found
  exactly those two additional full patterns in 18.234 seconds. The automatic
  exporter emitted their complete 28-property conjunctions and existence proofs;
  both passed Lean with warnings treated as errors and standard-axiom checks.
  There are now **426 known checked witnesses and 651 remaining candidates**;
  the merged 424-row bundle will be refreshed once with the cone integration.
- **Metric stratum.** A bounded primary-source audit selected
  `UniformCone BernsteinPlane.carrier` for target
  `1111111111111100000000000101`. Existing base and cone results support a
  focused package of local connectedness/second-countability preservation and
  local-path-connectedness/complete-metrizability reflection. The worker is
  proving these interfaces; one metric-row gain remains expected.

One follow-up construction batch expanded 100,000 transitions in about 25 seconds,
retaining 6,989 full states, and found no further complete row. Its checkpoint is
preserved; this budget stop does not establish exhaustion. Work moves to the
selected cone construction rather than extending the same unproductive search.

The complete accepted baseline recipes are now durable in the spec's recipe
file, alongside the two new arc-product recipes. Earlier tracked recipes covered
the higher-depth discoveries, while many simple baseline recipes lived only in
the historical scratch inventory. Keeping the selected accepted representatives
allows a fresh checkout to reproduce the study without that scratch artifact;
partial exploratory recipes remain available in the local checkpoint.

The other two metric rows require special care: the checked Miller construction
uses CH, and Lipham's complete-metric question has a separability qualification
in its 2018 paper formulation. A dated literature question is not proof that it
remains open today. The bounded audit and exact sources are retained under
`work/study-automation/metric-stratum/`; no current-open or independence claim
has been published from it, and no broad Miller lane was restarted.

## Paused checkpoint and revised priority

The owner paused goal execution and clarified that resolution in a consistent
extension of ZFC is nearly as valuable as a ZFC result. Once a conditional
direction is checked, expensive assumption removal or the opposite direction
belongs to a refinement question rather than the critical path. Reassess Miller
and other conditional parcels under that policy on resumption; the earlier
absence of unconditional gain is not itself a reason to reject them.

The opportunity tool checkpoint is committed locally at `7e4efcb0`; the last
pushed checkpoint is `e8bdb894`. Arc-product promotion and the accepted recipe
list are uncommitted integration work. The canonical
generated checks have deliberately not been refreshed yet, and no finishing
gate or further push has run for the mathematical changes.

The cone worker was interrupted at the pause. Its latest report says that the
new staged operator and nine transfer records mechanically derive the exact
metric target; both Wip endpoints passed build/lint. Full-row witness and actual
transfer-check source had been generated and their compilation was in progress.
Do not credit the metric row until those outcomes and the separate review are
verified. Owned files are `Wip/StudyConeLocalProperties.lean`,
`Wip/StudyBernsteinCone.lean`, `staging/operators/uniform-cone.md` and
`staging/theory/study-cone/`; scratch evidence is under
`work/study-automation/metric-stratum/`. No worker remains active.

On resumption: review the retained cone parcel, finish the coherent mathematical
integration and its single required gate, then extend the automated workflow to
separate consistent assumption contexts and count distinct conditionally
resolved rows. Existing conditional search/export and consistency schemas are
the starting point. Goal execution remains paused while this policy is recorded.

## Resumed integration

Execution resumed under the revised conditional-resolution priority. The cone
parcel passed independent mathematics/exposition review and its endpoint,
transfer and complete 28-property witness checks. Canonical integration registers
the uniform cone and nine transfer theorems, alongside the two arc-product
transfers. The real content generator caught three missing declaration fields;
these were supplied before regenerating the checks. The specialized Bernstein
cone endpoint remains scratch evidence: generic rules now generate its proof.

The resulting inventory has **427 checked ZFC witness patterns and 650 remaining
canonical candidates**. The full three-module certificate passed once in 739.376
seconds, including 714.273 seconds of verification. A fresh run using only tracked
recipes reproduces all 427 patterns and exactly the same three Lean sources and
manifest, without a historical scratch inventory. The complete accepted recipe
representatives are durable.

One clean library gate passed: pinned Mathlib readiness 6.861 seconds, our clean
warning-free build 221.630 seconds, and lint 25.601 seconds. Frozen Lean-input
hashes remained unchanged. These results are retained rather than rerunning the
gate for Python or documentation edits. The integrated full Python gate passed
1,108 tests in 277.29 seconds, including both site builds. Subsequent focused
checks of the changed conditional/updater/exporter code passed 98 tests in 6.03
seconds; together these cover the current 1,118 collected tests. The full suite
was not repeated for the final focused fixes.

Adding the seventh operator exposed a checkpoint limitation. Explicit refresh
can now safely replay recipes after an operator-set change, discarding the old
agenda. Default construction-cache isolation and assumption-context isolation
remain strict. The updater opts into this refresh; 143 focused tests passed.

The refreshed opportunity report takes 9.321 seconds and finds 92 one-fact
potential targets, 294 through three missing facts, and 92 minimal unresolved
combinations through size three. These are hypothetical opportunities, not gains.
One bounded 100,000-transition cone-era search found no further full pattern;
its useful partial states remain in the checkpoint.

Conditional coverage is now the active automation parcel. A bounded audit found
exact recipes for all five remaining zero-dimensional patterns under diamond:
Nyikos's space, its sums with Thomas's plank, the Tychonoff plank and Cantor space,
and its product with the indiscrete pair. All 28 coordinates derive using current
canonical rules. The recipes are tracked separately in
`notes/connectedness-separation-study/conditional-witnesses.txt`; their generated
conditional proofs subsequently passed. No new topological foundation was needed
for this stratum. There are **432 checked resolutions: 427 ZFC witnesses plus five
diamond witnesses; 645 candidates still lack a checked resolution**. These
conditional results do not claim independence or a ZFC existence theorem.

Independent review found and fixed context-ledger recovery issues: narrow reruns
retain valid earlier contexts, changed implication closures use versioned caches,
and interruption cannot discard untouched pending contexts. Stale evidence remains
visible without contributing checked counts. The initial bounded diamond search
expanded 100,000 transitions and found the same five patterns, without further
gain; its checkpoint was preserved until a source-fingerprint refresh.

Actual Lean acceptance then caught a universe mismatch in existential export for
the ordinal model of the Tychonoff plank. The property conjunction passed; the
carrier could not directly inhabit the existential's `Type`. The repaired exporter
keeps that existential and uses a homeomorphic small copy when Lean can infer
`Small.{0}`, transporting both positive and negative facts through their checked
invariance theorems. Independent review accepted the repair and all five complete
conditional certificates passed; the diamond context took 73.12 seconds including
replay and verification. The conservative Python-input refresh reused the unchanged
427-row compiled bundle: 36.845 seconds total, 7.147 seconds verification readiness,
with no repeated 714-second compilation.

The all-recorded-context sweep completed: 22 contexts, the same five additional
checked diamond witnesses, no additional witnesses in the other contexts, and no
conditional SAT refutations. Context processing totalled 699.789 seconds (excluding
the shared baseline setup). A subsequent CH-only run retained all five previously
checked diamond patterns, reporting zero selected and five retained conditional
witnesses without compiling either the diamond proofs or the ZFC cover again.
Its measured 26–43-second no-gain replays motivate
safe computation reuse: an independent audit finds unchanged enabled rule sets
and 202,815 of 221,936 recipe/context pairs (91.38%) with unaffected full fact
dependencies. A 1,024-recipe sample took 2.492 seconds cold versus 0.003 seconds
cache copying plus 0.176 seconds primed, with identical complete derivations.
This is a sample speedup, not yet a whole-workflow result. A separate targeted enumeration
found three additional exact conditional recipes missed by the fair search.
They remain unverified leads for the next batch. The staged product and
closed-extension packages contribute nine worker-checked rows; their promotion
and single combined integration gate are next, not yet part of the 432 count.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
