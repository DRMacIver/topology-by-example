# Roadmap: current state and outstanding work

Maintained 2 December 2026. Read this after `AGENTS.md`. The exact scope,
priorities, dependency order and ownership are in the
[unified completion plan](../plans/unified-completion.md).

## Current verified state

The three former queues share one programme, deferred after the owner’s
[stocktake](unified-execution/stocktake-2026-12-02.md). The owner ended its app goal
and authorized a separate goal to make construction search robust and usable.
The mathematical requirements remain in the unified plan. One coordinator and three
substantial parallel worker parcels have executed the programme. The original merge review consolidated
duplicate proofs and archived superseded implementations; its evidence is in
[the integration review](unified-integration/review.md). The ninth integration
batch has passed independent mathematics/source/exposition review, a clean
warning-free Lean build, full lint and all 728 Python tests across the initial and affected-suite runs,
including both publishing modes. See [batch verification](unified-execution/batch-9/review.md).

| Item | Count |
| --- | --- |
| Spaces | 278 |
| Properties | 57 main, representing all 61 book columns; 23 secondary |
| Main cells | 15,846: 15,830 Lean-backed, 16 researched questions |
| Independent main cells | 83, included in the Lean-backed count |
| Theorem records | 1,041 |
| Operators / axioms / published studies | 6 / 10 / 6 |
| Pinned source differences | 78 |

The tools remain authoritative. Earlier notes retain counts at their own
checkpoints. The latest batch completes S19 and S24: Nyikos's diamond Dowker space and
Ważewski's universal dendrite. It also integrates the completed b/d/s and
selection-theory package and the generic CH Luzin construction, while retaining
all remaining T24/T26 obligations.

The dedicated [construction-search checkpoint](unified-execution/construction-search-robustness.md)
adds full-state dominance, fair scheduling, direct inventory input, safe resumable
checkpoints and automatic Lean witness export. It found six additional study
patterns whose emitted proofs passed Lean. There are now 424 known witnessed
patterns and 653 remaining candidates. The older 418-row classification bundle
has not been regenerated or published as the seventh study.

| Verified batch | Completed literature obligations |
| --- | --- |
| [1](unified-execution/batch-1/research.md) | S20, S27, T06, T14; sparse publishing support |
| [2](unified-execution/batch-2/research.md) | S26, T16, T25; finite book illustrations/order account |
| [3](unified-execution/batch-3/research.md) | S09, S11, S32, T08 |
| [4](unified-execution/batch-4/research.md) | S21, S22, S28, T09; Parovičenko and zero-set accounts |
| [5](unified-execution/batch-5/research.md) | S05, T10, T11; pointed compactification and corkscrew cone |
| [6](unified-execution/batch-6/research.md) | S23, T07, T12, T27 |
| [7](unified-execution/batch-7/research.md) | S10, S33, T21, T22 |
| [8](unified-execution/batch-8/research.md) | S17 |
| [9](unified-execution/batch-9/research.md) | S19, S24; substantial T24/T26 prerequisites |

## Active programme

Owner priority: **book spaces first, then the 28-property study, then literature
imports primarily for their contribution to the study**. The mathematics remains deferred.
The next study work should finish rare remaining property strata, starting with
the three metrizable candidates, and reactivate the recorded bridged-sum,
hedgehog and cone construction programme. Historical lane assignments below
record unfinished work, not an overriding priority order.

The deferred programme retains all three completion contracts: actual remaining
book constructions and final source reconciliation; every S01–S34/T01–T27
requirement; and the exact 28-property study with researched classification
and actual publication. Forcing constructions and consistency proofs are deferred to cited literature,
as required by the design decision. Conditional topology packages need a scope
audit against that boundary. Established external non-topological theorems may
be explicit trusted inputs with cited provenance and proofs deferred; p=t is
the first intended application, not a required full formalization programme. Completed material is reused, not reconstructed.

- A3 builds Miller's actual Cantor-strip continuum and CH point/curve recursion;
  the universal dendrite is integrated.
  Miller's supplied primary proof has been read in full; the pseudo-arc does
  not replace its construction.
- C3 builds S18 and S29 using the integrated standard Diamond/ladder and
  compact-piece extension interfaces; S19 is complete.
- G2 builds full T24/T26 extension and selection theory, including the actual
  cardinal-characteristic and rigidity prerequisites. It reuses the now
  canonical generic Luzin construction and cardinal/selection interfaces.
- The coordinator owns S14's complete dense
  Suslin line with its explicit existence assumption, alongside serial review
  and integration. C3 retains the separate Souslin-tree construction.

The 28-property study is not yet the published seventh study. Its fifth-batch
Lean certificate proves **418–1,077**, with 418 witnessed patterns, 95 canonical
minimal unresolved triples and 94 source-assisted triples. The
[frozen review](unified-execution/batch-5/review.md) records that evidence.
The sixth and seventh batches add no new study patterns or deduction clauses;
they do not claim the old verification matches their changed input digests.
The eighth batch adds a shared implication but exact SAT projection remains
unchanged at 1,077 candidates; its space has an existing unconditional pattern.
The ninth batch also leaves the exact projection unchanged; its new unconditional
space has an existing pattern and its two conditional spaces retain their axioms.
Every surviving candidate still requires a proved witness, obstruction or
honestly researched unresolved question, with conditional outcomes separate.
Missing witnesses are not automatically open problems.

One expensive finishing gate covers each substantial integrated batch.
Workers use warm endpoint checks; unchanged Lean inputs reuse prior clean
verification, and study certificates are refreshed only for mathematical
changes that affect their classification. Full pytest already includes content,
generator and strict/draft site checks. Use `pytest -m 'not integration'` for
relevant fast development checks. See the
[performance investigation](python-performance.md#check-cost-and-cadence-follow-up).
After local verification and a push, continue the next parcel immediately.
CI is checked asynchronously at natural checkpoints and never blocks further
goal work. Both workflows for checkpoint `a4311c9e` passed at the last observation.

## Reference and historical records

- [Literature requirements and credits](literature-integration/scope.json).
- [Book item audit](grid-completion/book-construction-coverage.md) and
  [Example 32 details](grid-completion/book-32-coverage.md).
- [Study specification](connectedness-separation-study/study.yaml) and
  [research history](connectedness-separation-study/research.md).
- Earlier handoffs: [book](../plans/remaining-book-spaces.md),
  [literature](../plans/literature-integration-remaining.md),
  [study](../plans/connectedness-separation-study.md). Their execution restrictions
  and isolated-worktree counts describe the old sessions; follow the unified plan.
- [Earlier backlog](backlog.md): smaller follow-ups, remaining wider π-Base queue,
  later properties/invariants and owner decisions, preserved for later audits.
- [Project design](../docs/agents/design.md) and
  [historical phase inventory](../docs/agents/state.md).

No new main-property expansion or unrelated study is scheduled. Keep source
layers faithful, open questions honest, and set-theoretic assumptions explicit.
The owner decides contested definitions, the Mathlib pin, contributions policy
and any upstream contact. Nyikos's separate Problem 1 remains deferred.

This note was written by Claude (Anthropic's AI model) and updated by Codex
(OpenAI's AI model), working under the direction of David R. MacIver, who reviews
it and is responsible for it.
