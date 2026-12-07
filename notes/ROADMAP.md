# Roadmap: current state and outstanding work

Maintained 4 December 2026. Read this after `AGENTS.md`. The exact scope,
priorities, dependency order and ownership are in the
[unified completion plan](../plans/unified-completion.md).

**Execution is paused at the owner's request.** All workers have finished.
The publication batch consolidates the completed mathematics and tooling;
resume from the [unified plan](../plans/unified-completion.md), without treating
publication as completion of the study.

**Compact Hausdorff study & WIP Monograph (`v0.8.0`, updated 7 December 2026) and
Set Theory by Example WIP Monograph (`v0.3.0`, updated 7 December 2026):**
- The **Lean 4 CTM forcing library** (`lean/TopologyByExample/Forcing/`, WIP
  Monograph at `monographs/wip/set-theory-by-example/` `v0.3.0`) now covers
  **19 set-theoretic axioms** (adding `OCAAleph1In` and `DominatingNumberEqAleph1In`)
  across **12 machine-checked countable transitive models** (Model 1 $L$,
  Model 2 $L[\mathrm{Add}(\omega, \omega_2)]$, Model 3
  $L[\mathrm{Add}(\omega, \aleph_\omega)]$, Model 4 Solovay–Tennenbaum
  $\mathsf{MA}(\aleph_1)$, countably closed Models 5a
  $L[\mathrm{Add}(\omega_1, \aleph_{\omega+1})]$ and 5b
  $L[\mathrm{Add}(\omega_1, \aleph_3)][\mathrm{Add}(\omega, \omega_2)]$,
  Model 6 NSV $L[\mathrm{Add}(\omega, 1)][\mathbb{Q}_{\mathsf{NSV}}][\mathsf{MA}(\aleph_1)]$,
  $\sigma$-centred Souslin-preserving Models 7a ($\mathsf{ST} + \mathsf{MA}(\sigma\text{-centred}) + \neg\mathsf{CH}$)
  and 7b ($L[\mathrm{Add}(\omega_1, \aleph_3)][\mathbb{M}^{\omega_2}]$),
  Model 8 ($\mathsf{OCA}(\aleph_1) + \mathsf{MA}(\aleph_1) + \neg\mathsf{NSV}$),
  Model 9 ($L[\mathrm{Random}(\omega_2)]$, $\omega^\omega$-bounding with $\mathfrak{d} = \aleph_1 < \mathfrak{c} = \aleph_2$),
  and Model 10 (length-$\aleph_{\omega+1}$ $\mathsf{MA}(\aleph_1) + \aleph_\omega \le \mathfrak{c}$)),
  verifies **199 / 228** cells of their simultaneous-satisfiability matrix
  (**68 / 68 = 100%** on Models 1–4 across all 17 non-`NSV`/`OCA` axioms;
  **19 / 19 = 100%** on Models 6 and 8), proves full syntactic $\mathrm{ZFC}$
  independence (**19 / 19**, 38 unprovability theorems, including `ExistsNSVTower`,
  `OCAAleph1In`, and `DominatingNumberEqAleph1In`), verifies van Douwen diagram
  separations across Models 1, 9, 2, 7b, and 4, and directly certifies
  **14 / 14 (100%)** of the joint consistency entries in `content/consistency.yaml`.
- The **Compact Hausdorff study** (`content/slices/compact-hausdorff.md`, WIP
  Monograph at `monographs/wip/compact-hausdorff/` `v0.8.0`) stands at
  **426 / 598 resolved candidates (71.2%)** — 179 ZFC + 247 conditional,
  0 / 1,568 size-$\le 2$ frontier, only **7** minimal size-3 triples (down from
  36 in `v0.5.0` and 9 in `v0.6.0`), **111 / 172 (64.5%)** remaining unresolved
  rows already refuted by Lean-verified conditional exclusion theorems, **10
  complete layers** (`Fin`, `Cnt`, `Met`, `βℕ`, `T₆*`, `hPar`, `LO`, `Dy`,
  `ED`, `F`), `Sc` at **39 / 43 (90.7%)**, **100% Lean forcing certification**
  of all 14 consistency regimes, and **26 additional Lean-verified locally
  compact paracompactness theorems** in
  `Theorems/CompactHausdorffBatch11LocallyCompactParacompact.lean` toward the
  Arkhangel'skiĭ–Tall / Gruenhage–Koszmider programme. See
  [the v0.8.0 frontier audit](compact-hausdorff-study/frontier-audit-v0.8.0.md)
  (updating [the v0.6.0 audit](compact-hausdorff-study/frontier-audit-v0.6.0.md))
  and [the v0.3.0 handoff note](compact-hausdorff-study/handoff-v0.3.0.md).

**Latest study checkpoint:** 454 ZFC patterns, 15 additional diamond patterns,
eight additional patterns under a normal binary Souslin-tree hypothesis, and
seven additional club-guessing-star patterns: **484 checked resolutions and
593 remaining**, out of 1,077. The seventh study is published explicitly as
incomplete, with separate conditional counts and individual proof links.
[Batch 7](study-automation/batch-7.md) records the publication and its validation.
The new compact Suslin interval, product and uniform-cone transfers account for
five additional conditional patterns; the 454–1,077 ZFC bounds are unchanged.

The three earlier candidate packages remain complete: Solomon's scattered
space, the Suslin line and its Cantor cone, and Good's Dowker manifold, using
its precise combinatorial club-guessing-star premise. See the
[batch 5 record](study-automation/batch-5.md) for their source/proof boundary.
No topological existence hypothesis or forcing framework has been added.

[Automation batch 6](study-automation/batch-6.md) completes dependency-bound
proof reuse. The real 454-witness baseline took 750.8 seconds; the conditional
addition took 93.2 seconds with no large-proof compilation. An ordinary rerun
made no compiler calls and took 75.9 seconds, principally hashing dependency
bytes. Batch 7 aligns the standalone verifier with all library compiler options
and adds a small real generation/lint preflight before expensive integration.

The [connected long-plank pilot](study-automation/connected-long-plank-pilot.md)
is proved, independently reviewed and checkpointed at `d2568796`. Its regular
Hausdorff connected locally connected seed is not completely regular; its full
profile and eight forecast clients remain unproved. It stays outside publication.

The two bounded [Miller support parcels](study-automation/miller-support.md) are
proved, reviewed and checkpointed at `82c2fd64`: an actual stage extension and a
Baire-section/non-completeness theorem. The global connected-separator criterion
and final CH recursion remain. The completely metrizable twin is separate.
A next-parcel audit compares this one-pattern route with broader constructions;
no forecast is credited as a new resolution.

The separate [Conjecture 5 formalization](connectedness-separation-study/conjecture-5-formalization.md)
constructs, under CH, a nontrivial nonseparable complete metric biconnected
space with no dispersion point and connected complements of every finite set.
`Conj5Complete.exists_counterexample` has CH as its sole hypothesis and uses
only the standard Lean axioms. The construction is now canonical in
`Spaces/CompleteMetricBiconnected` and `Theorems/CompleteBiconnected*`.
The [publication pass](connectedness-separation-study/publication/plan.md)
adds the interesting Polish examples, the countable-dispersion property and
theorem, and a [working research account](connectedness-separation-study/working-notes/README.md)
outside the site. The separable question remains outside the CH result.

The owner's partial-profile policy now permits new spaces with unresolved
properties. Focus on the 28 study coordinates; missing individual facts need
neither a value file nor a researched open-problem record. Verified partial
profiles can be published, with other facts shown as currently unknown. This
does not turn missing study witnesses into open problems or source claims into
proved facts. The [candidate registry](../staging/candidates.json) and staged
space records preserve plausible literature examples, assumptions, source
claims and proof obligations without admitting them to the verified study.

Consult the 2,828-entry textbook index before commissioning later mathematics;
its 251-property vocabulary and signed mappings are research aids. Verify the
cited passage before using any entry. A wider [reference index](reference-index/README.md)
covers the whole reference collection (47 sources, 39,435 machine-extracted entries with PDF and printed pages);
search it with `uv run tools/reference_index.py find --text 'TERMS' [--kind K] [--source ID]`. The conditional universe repair and open-extension integration are complete;
the historical accounts below retain their original checkpoint counts.

## Current verified state

The owner now prioritizes **completion of the 28-property study through reusable
mechanical automation**. The construction-tooling goal is complete; the revised
[execution plan](../plans/unified-completion.md) makes the study its client.
Book and literature obligations remain preserved, with active work selected for
its contribution to the study after the indexing interruption above. The latest
clarification treats a checked
resolution under an explicit consistent extension of ZFC as nearly as good as
a ZFC resolution. Expensive removal of assumptions or pursuit of the opposite
case becomes an open question; prioritize rows with no checked resolution.
Conditional results keep their hypotheses and are not labelled independent
without both directions and the relevant consistency evidence.
[Batch 1](study-automation/batch-1.md) delivered the resumable update workflow
and independently checked the full 424-witness classification bundle.
The original merge review consolidated
duplicate proofs and archived superseded implementations; its evidence is in
[the integration review](unified-integration/review.md). The ninth integration
batch has passed independent mathematics/source/exposition review, a clean
warning-free Lean build, full lint and all 728 Python tests across the initial and affected-suite runs,
including both publishing modes. See [batch verification](unified-execution/batch-9/review.md).

| Item | Count |
| --- | --- |
| Spaces | 285 |
| Properties | 57 main, representing all 61 book columns; 23 secondary |
| Main cells | 16,245: 16,193 Lean-backed, 16 researched questions, 36 currently unknown |
| Independent main cells | 83, included in the Lean-backed count |
| Theorem records | 1,093 |
| Operators / axioms / published studies | 8 / 12 / 7 |
| Pinned source differences | 79 |

The tools remain authoritative. Earlier notes retain counts at their own
checkpoints. The latest batch completes S19 and S24: Nyikos's diamond Dowker space and
Ważewski's universal dendrite. It also integrates the completed b/d/s and
selection-theory package and the generic CH Luzin construction, while retaining
all remaining T24/T26 obligations.

The dedicated [construction-search checkpoint](unified-execution/construction-search-robustness.md)
adds full-state dominance, fair scheduling, direct inventory input, safe resumable
checkpoints and automatic Lean witness export. It found six additional study
patterns whose emitted proofs passed Lean. There are now 424 known witnessed
patterns and 653 remaining candidates. The refreshed 424-row classification
bundle passed Lean; it has not been published as the seventh study.
The second automation batch adds two arc-product patterns and one uniform-cone
pattern: **427 checked ZFC patterns, 650 still without a ZFC witness**. Its merged
certificate, clean warning-free library build and lint have passed. A fresh run
using only tracked recipes reproduces the identical certificate. Five further
patterns have checked witnesses under diamond: **432 patterns have a checked
resolution, 645 still have none**. This closes the zero-dimensional stratum under
the revised priority. The Python finishing gate has passed; see the
[resumed integration](study-automation/batch-2.md#resumed-integration).

[Batch 3](study-automation/batch-3.md) adds nine more ZFC patterns: its complete
**436-witness** certificate, clean library build, lint and all 1,143 Python tests
passed. The projection remains 1,077. A fresh run using only tracked recipes
reproduces the exact source bundle. The earlier five diamond results remain
accepted mathematics; the refreshed conditional batch is not yet accepted.
It discovered ten additional patterns, but compilation exposed an unnecessary
same-universe restriction in the paracompact-product theorem used by one chosen
witness. Batch 5 repairs the theorem and checks the full conditional batch.

[Batch 4](study-automation/batch-4.md) integrates the textbook-derived
Katětov rule, long lexicographic product and lexicographic Dowker cone. Its
**445-witness** certificate passed Lean and regenerates identically using only
tracked recipes. The library build/lint, full Python run with corrected affected
regressions, and strict/draft site checks pass. Partial space profiles are now
supported throughout validation, publication and browser decisions; the two
new spaces leave 17 properties outside the study currently unknown.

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

The [resumable study update](../docs/study-update.md) now reproduces and checks
the complete 424-witness baseline. Its unchanged verified rerun takes 8.2 seconds,
against 716.4 seconds for initial generation/checking. The
[opportunity reporter](../docs/study-opportunities.md) now runs in 7.7 seconds and
finds 79 one-fact potential targets, or 246 through three missing facts, with
hidden-context consistency checks and exact task IDs. These are hypothetical
alternative completions, not gains. With the arc-product and uniform-cone rules
integrated, the refreshed report takes 9.3 seconds and finds 92 one-fact targets
or 294 through three facts. These remain hypothetical. The cone closes one of
the three metric targets.

The [conditional workflow](../docs/study-conditional.md) passed independent review
and its five full diamond witness/existence certificates passed Lean. It reuses
the unconditional cover and records cited relative consistency separately. The
initial sweep of all 22 recorded contexts completed with those five additional
patterns and no conditional SAT refutations. Expensive assumption removal
for those five patterns is a refinement, not the next completion task.

The ultraconnected-product and closed-extension packages are integrated.
Conditional replay now takes 223.7 seconds within contexts against 699.8
previously; the 21 contexts with identical recipe inputs have identical full-state
classifications and agendas. A generic bounded priority search found all three
previously missed targets plus seven more in 1,000 evaluations and 2.38 seconds.
The checked-conditional opportunity reader is independently reviewed and tested;
its real acceptance waits for the repaired proof batch.

The corrected open-extension arc package and universe repair are integrated
in batch 5. Automatic propagation checks eight additional ZFC patterns from
the arc package and ten additional diamond patterns from the universe repair. The
publication audit identifies a narrow extension of the existing sparse-study
page: explicit incomplete publication, distinct conditional results, proof links
and honestly unclassified candidates. The supplied Solomon primary paper now
supports the scattered, completely regular, non-zero-dimensional construction
lead; batch 5 now integrates its actual construction and complete study profile.
The continuing loop is:

1. Generate a ranked report of property strata, common unresolved combinations
   and precise missing transfer/fact obligations, with distinct-row coverage.
2. Run bounded mechanical search and batch proof checking; propagate every
   accepted result before commissioning more mathematics.
3. Select focused automation improvements or a coherent theorem/operator package
   from measured obstacles. Continue the stratum review with the two metrizable
   candidates; include the recorded bridge/hedgehog/cone programme where useful.
4. Keep the sparse classification and study presentation current, and research
   residual questions before classifying them as open.

The [plan](../plans/unified-completion.md) defines measurable acceptance cases,
effort limits and validation cadence. Agent attention goes to reusable rules and
specific obstacles; scripts perform enumeration, propagation, proof generation
and repeated reporting. Track checked row gains, exclusions, closed strata,
wall time and agent effort rather than lemma or literature-item counts.

Miller, S18/S29 and remaining T24/T26 work are retained, not
standing worker assignments. Their exact requirements, reusable interfaces and
Wip provenance remain in the [programme history](../plans/unified-completion-history.md).
Resume one when a study target warrants it. The other book and literature
completion contracts remain intact. No forcing framework is planned; approved
external non-topological theorems may be cited trusted inputs under the recorded
policy, with explicit deferred-proof disclosure and dependency tracking.

The 28-property study is now the published seventh study, explicitly incomplete.
Its current merged Lean certificate proves **454–1,077** in ZFC, with 30 further
conditional patterns recorded separately. The older fifth-batch certificate covered
418 witnesses, with 95 canonical minimal unresolved triples and 94 source-assisted
triples; these frontier counts have not yet been refreshed. The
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
goal work. The first automation batch passed all 1,037 Python tests in 283.31 seconds
and the complete refreshed Lean certificate. Unchanged canonical library inputs
retain their clean build/lint evidence. Its measured near-miss report supplies
concrete targets for the next automation parcel, with speculative gains kept
separate from checked rows.

## Reference and historical records

- [Literature requirements and credits](literature-integration/scope.json).
- [Book item audit](grid-completion/book-construction-coverage.md) and
  [Example 32 details](grid-completion/book-32-coverage.md).
- [Study specification](connectedness-separation-study/study.yaml) and
  [research history](connectedness-separation-study/research.md).
- [Earlier unified execution record](../plans/unified-completion-history.md): detailed batch credits and unfinished obligations.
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
