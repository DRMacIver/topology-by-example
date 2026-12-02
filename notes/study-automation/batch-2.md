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
  mathematics and exposition. Full-row propagation and integration remain.
- **Metric stratum.** A bounded primary-source audit selected
  `UniformCone BernsteinPlane.carrier` for target
  `1111111111111100000000000101`. Existing base and cone results support a
  focused package of local connectedness/second-countability preservation and
  local-path-connectedness/complete-metrizability reflection. The worker is
  proving these interfaces; one metric-row gain remains expected.

The other two metric rows require special care: the checked Miller construction
uses CH, and Lipham's complete-metric question has a separability qualification
in its 2018 paper formulation. A dated literature question is not proof that it
remains open today. The bounded audit and exact sources are retained under
`work/study-automation/metric-stratum/`; no current-open or independence claim
has been published from it, and no broad Miller lane was restarted.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
