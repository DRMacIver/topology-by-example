# Connectedness under separation and covering conditions

Historical execution ledger. The [unified completion plan](../../plans/unified-completion.md)
now owns priorities and worker assignments. Earlier counts and per-session execution
instructions below belong to their checkpoints; requirements and proof evidence remain useful.

Status: started, 2026-12-01. This is an active research study, not a published or
complete slice. The owner explicitly authorised starting it in a new worktree
while another session completes the grid on main. The earlier sequencing rule
is superseded for this parallel work only.

## Scope and evidence

`study.yaml` fixes the order of all 28 canonical properties, retaining strong
connectedness and countable metacompactness. Empty spaces are included. No
additional axiom is assumed. Only book-property coordinates are displayed;
other canonical and pi-Base properties may occur in intermediate deductions.

The chat's initial sizing was 1,287 assignments consistent with the combined
canonical and pinned pi-Base theory. That was exploratory evidence, not a
Lean-verified upper bound: the source theorems still require verification.
The worktree starts at main commit `5d22a14`, which already includes later
biconnectedness and dispersion results. Its reproducible baseline is **1,237**
candidates, **54** named patterns witnessed by verified canonical values, and
**93** named patterns supported by the combined theory and source claims.

After the first two new implications, the corresponding counts are **1,171**,
**55**, and **94**. Thus these implications exclude **66** candidate assignments.
These numbers are computed by `tools/study_inventory.py`, not mathematical
classification claims. No closure under operators is included in this inventory;
the earlier chat's constructed-witness counts are not directly comparable.

The report distinguishes verified witness values from source-supported values,
lists missing cells, and records rejected source assertions. The integer broom's
asserted complete normality is rejected against its verified canonical row.
No source layer is modified. pi-Base-derived data retain its CC BY 4.0 provenance;
see `data/sources/pi-base/NOTICE.md` and the pinned snapshot recorded in the report.

Miller's biconnected set and the two Luzin sets are excluded from unconditional
witnesses, following the roadmap. Miller's assumptions still need a source audit;
this exclusion is conservative rather than a claim of an exact independence result.
Incomplete named rows do not stand for all their logically possible completions.
Multiple source aliases may need further representative audits as the grid grows.

## First results

**Lean-verified:** an arc-connected scattered space has at most one point.
Scatteredness pulls back along continuous injections, so a nontrivial arc would
make the unit interval scattered. The definition of arc here requires an
injective continuous path, not an embedding; the proof needs no separation
hypothesis on the target.

**Lean-verified:** a locally arc-connected scattered space is discrete.
Every point has an open arc-connected neighbourhood; it is scattered and hence
has at most one point. Both results include the empty space. The statements are
in `Theorems/ArcScattered.lean`, with canonical implication records. They are
presented as ordinary results with no novelty claim.

An independent mathematical and prose review approved both arguments, including
the non-Hausdorff and empty cases. Its requested links to the existing theorem
on continuous injections into scattered spaces have been added.

## Reproduction

From this checkout, after installing the project dependencies:

```sh
uv run tools/study_inventory.py --spec notes/connectedness-separation-study/study.yaml --output work/connectedness-separation-study/inventory.json
uv run pytest tests/test_study_inventory.py
```

The report records HEAD, main, dirty state and the pinned source revision.
Enumeration blocks projected patterns, so hidden-variable extensions count only
once. A guard raises on excessive models instead of silently truncating. Unit
tests cover projection, signed coordinates, unconstrained properties, inconsistent
theory, blocker retirement, limits and variable freshness.

## Next work

1. Audit the remaining candidate triples against the new theory and classify the
   work as missing general implications, missing facts on known spaces, missing
   examples, or conditional questions. An unresolved database entry is not a
   literature-open problem.
2. Reuse main's new arc, dispersion, cardinality and space results before writing
   overlapping proofs. Prioritise covering obstructions interacting with
   Hausdorffness, normality and connectedness after the scatteredness parcel.
3. Extend witness construction to the new source spaces only after their relevant
   values are verified. Track a separate conditional inventory.
4. Prepare scalable classification certificates. The current slice routines scan
   all `2^n` rows (`slices.py`), so registering a 28-property slice now would scan
   268,435,456 assignments. Keep the research specification outside `content/slices`
   until sparse enumeration and sound Lean certificates are ready. SAT consistency
   with source claims alone is never a publication certificate.

## Worktree coordination

Branch: `codex/connectedness-separation-study`. Initial main: `5d22a14`.
At each coherent parcel and before its finishing checks, inspect `git log HEAD..main`
and the main checkout's status. Read relevant new files; never copy the other
session's incomplete working changes or alter its staging. Commit this worktree's
parcel with explicit paths, then merge useful committed main advances and regenerate
checks and inventory. Record the integrated revision here. Do not merge this
unfinished study into main or publish it merely to checkpoint progress.

Main was checked again after the first proof and inventory; it remained at
`5d22a14`. Its uncommitted grid work is left to the other session.

## First verified checkpoint

The study parcel is committed as `edf8c68`. Main's verified 200-space checkpoint
`f04505d` was integrated in merge `6653fc4`; it fixes inherited source-page instance
names and documentation required by lint. The final inventory remains 1,171
candidates, 55 verified named patterns and 94 source-supported named patterns.

Validation: clean own-library Lean build; successful rebuild and lint after the
main merge; content validation; both generator checks; 643 Python tests passed
with one optional pi-Base clone reproduction check skipped (the source clone is
not present in this worktree); strict site build of 1,283 pages. The new deductions
required extending the real indiscrete family member's witness-only expectations
by `scattered` and `almost-discrete`; both are negative values specific to the
chosen nontrivial witness, rather than all indiscrete spaces.

During the last checks main advanced again to `54c3b4f`, promoting biconnectedness
and dispersion points and adding relevant arc results. **The next parcel starts
by reviewing and integrating that commit**, then refreshing this inventory before
choosing proofs. It is not part of this verified checkpoint. Main's working files
were never changed by this study session.

## Local arc neighbourhoods and construction inventory

Main through `0406f02` was integrated in `a7f33bf`. The next parcel proves
inheritance of local arc-connectedness along open embeddings, its equivalence
on a disjoint sum with the property on both summands, and the equivalence of
arc-connectedness and local arc-connectedness for indiscrete spaces. All
statements include empty spaces and impose no separation hypothesis. Independent
mathematical and prose review approved the four records.

The inventory now separately enumerates the canonical verified implication
theory. Before this parcel it admitted 1,586 patterns; afterwards 1,584. The
combined source theory still admits 1,171. Thus 413 exclusions still depend on
source theorems not established by the canonical implication inventory. The
1,171 count must not be presented as a Lean-certified upper bound.

With verified operator constructions to depth one, complete verified patterns
increase from 182 to 190; source-supported patterns increase from 219 to 231.
Named-space counts remain 68 verified and 94 source-supported. The search
performed 39,109 construction evaluations and retained 5,254 witnesses. It was
not capped, but did not reach a fixed point. These are coverage lower bounds,
not an exhaustive construction search or a completed study.

The final theorem module and generated content check compile without warnings;
projected-enumeration tests include a regression separating canonical candidates
from source-only exclusions. Main has since advanced through `e8ffe1d`; integrate
its committed covering and cardinality work at the next parcel boundary.

## Covering-results integration

Merge `497a43d` integrates main through `e8ffe1d`, including countable
metacompactness results for multiple-origin lines, the pointed irrational
extension and the everywhere-doubled line, and cardinality refinements.
The full Lean build with warnings treated as errors and content validation pass.
Canonical and combined candidate counts remain 1,584 and 1,171. Verified named
patterns increase to 69; source-supported named patterns remain 94. At depth one,
verified coverage is now 202 patterns and source-supported coverage 253, from
38,641 construction evaluations and 5,822 retained witnesses. The search is
uncapped and has not reached a fixed point. The full study remains unfinished.

The integrated library builds with `--wfail` and passes `lake lint` after removing
six unused topology parameters from the imported cardinality transfer lemmas.
Content validation, both generated-file checks, and a strict 1,348-page site build
pass. Main subsequently added `939f31c` (arc joining and modified-plane arcs) and
`e396945` (further cardinalities); review those at the next integration boundary.

## Right-ray arcs and the triple frontier

Merge `305ac9f` integrates main through `e396945`, including the Hausdorff arc
joining theorem and several modified-plane witnesses. Canonical candidates fall
to 1,559, while the combined source count remains 1,171 (388 source-only exclusions).

`RightRayArcs.lean` proves that every open subset of the right-ray real line is
arc connected: its inverse image in the ordinary real line is an upper set,
hence convex, and the identity into the coarser topology is continuous. This
also proves global and local arc connectedness. The member records apply only
to the registered real-line witness, not to every order in the family. Independent
mathematical and prose review approved both records and the generated witness types.

The depth-one inventory now covers 75 verified named patterns and 219 verified
patterns including constructions; the source-supported counts are 94 and 260.
The search retains 5,688 witnesses after 39,596 evaluations and is not a fixed point.

A frontier run restricted to these 28 properties, size at most three, construction
depth one, and no extra axioms found 339 minimal unresolved combinations before
the right-ray parcel (6 pairs and 333 triples). Afterwards it finds 327 (5 pairs
and 322 triples): 1 old pair and 15 old triples are witnessed, exposing 4 new
minimal triples. The remaining categories are 18 source claims on imported
spaces, 27 source theorem exclusions, 84 missing source-space witnesses and
198 unclassified residues. These are database gaps, not claims of literature-open
problems. The largest source-theorem priorities include biconnected non-T0 spaces
having at most three points, Hausdorff path-to-arc extraction, and scattered
metrizable spaces being completely metrizable.

Validation: full incremental Lean build with `--wfail`, lint and content checks
pass. Family witness separation and enumeration tests pass (7 tests). The earlier
full Python run had 642 passes, one optional source-clone skip and two site failures:
the decimal count 10100 was mistaken for a binary row code, and a bibliography
entry repeated its year. Formatting large grid counts with separators and removing
the redundant year from the edition field fixes both; both failing tests now pass.

## Biconnectedness and T₀ separation

`BiconnectedT0.lean` proves that every infinite biconnected space is T₀.
Its canonical contrapositive says that a non-T₀ biconnected space is finite.
The source argument is Steven Clontz's answer recorded in the bibliography;
the formalization uses continuous replacement of inseparable points, connected
complements of components, and continuous collapses of the two parts of an open
separation. The source's sharper four-point bound is not claimed by this module.
The finite consequence suffices for the implication gaps in this study.

The accompanying finite-to-Alexandrov implication exposes existing Lean theory
to deduction. Together these reduce canonical candidates from 1,559 to 1,351:
208 previously source-only exclusions are now established. Combined candidates
remain 1,171, leaving 180 source-only exclusions. Named verified coverage remains
75; depth-one verified coverage remains 219. Source-supported coverage remains
94 named and 260 with constructions.

The minimal frontier through size three falls from 327 to 317 (5 pairs and
312 triples). Ten triples are now refuted. The proof and exposition received
independent review, including the two component ambient spaces and the open-set
preimages of the collapse maps. Full Lean build with `--wfail`, lint, content
validation, generated-file checks and 28 content/inventory tests pass. A fresh
full Python test run is in progress at this checkpoint. Family witness-only
expectations gained Alexandrov deductions for the indiscrete pair and triple,
and Alexandrov/local compactness for the finite reverse-order representative.

Main advanced to `e7c4227` during verification; integrate that committed
checkpoint after saving this parcel.

## Strong connectedness of biconnected spaces

`BiconnectedStrong.lean` proves a general composition lemma: if a connected,
locally connected domain maps continuously into a biconnected space, composing
with any continuous real-valued function is constant. Distinct values would
force disjoint nondegenerate connected subsets above disjoint real open sets.
The fibre argument uses closed singletons only in the real line, so no separation
hypothesis on the biconnected target is needed. Applying the lemma to the identity
and to paths proves strong connectedness for locally connected and path-connected
biconnected spaces respectively. Empty spaces are included.

Independent mathematical/prose review approved the results; its wording fixes
clarify that local connectedness is assumed on the domain, not on its image.
The implications reduce canonical candidates from 1,351 to 1,243 and combined
source candidates from 1,171 to 1,099. Thus 108 canonical assignments are newly
excluded, including 72 not previously excluded by the combined theory. This is
an inventory comparison, not a claim of mathematical novelty. The source-only
exclusion gap is now 144. Witness coverage stays 75 verified named patterns and
219 with depth-one constructions (94 and 260 source-supported).

The integrated Lean build with warnings as errors, lint and content validation
pass. Main has advanced through `55c61a2`, adding relevant ordered-space arcs
and covering values; integrate it after checkpointing this parcel. Its right-ray
and sum local-arc records overlap earlier work here and need deliberate reconciliation.

## Ordered-space and covering integration

Merge `5aeb6f0` integrates main through `55c61a2`. Overlapping sum and right-ray
records keep the reviewed study versions; the imported `SumLocalArcs` module
reexports `LocalArcBasics` instead of redeclaring the same theorem. All other
ordered-space, final-topology and covering results are retained. Family
expectations preserve both sets of witness-specific deductions.

The merged library builds with `--wfail` and passes content validation. Verified
named patterns rise to 83 and verified depth-one patterns to 236; source-supported
counts are 94 and 270. Candidate counts stay 1,243 canonical and 1,099 combined.
The construction search has 40,558 evaluations and 5,796 witnesses, is uncapped,
and is not a fixed point. Before this merge the triple frontier after strong
connectedness had 311 entries (5 pairs, 306 triples); refresh it against these
new witnesses before selecting the next example parcel.

The full Python run launched at the preceding biconnected-T₀ checkpoint finished
with 644 passes and one optional source-clone skip. It does not replace the
post-merge validation of the newly imported files.

## Streaming the construction search

The first depth-two attempt spent its time constructing and sorting the entire
quadratic pair list before reaching the evaluation loop. It was explicitly
interrupted; the traceback confirmed the sort was the active bottleneck. The
replacement merges sorted streams with one fixed argument each, preserving the
original size/text ordering, symmetric-pair orientations and all proof checks.
Only a bounded batch of candidates is materialized, so the node cap can act
without first allocating millions of pairs. Evaluation work can still be quadratic.

Six new regression cases compare candidate order against the former eager
algorithm, test empty and mixed candidate sets, verify that the first yield does
not render every pair, and compare closure witnesses, derivations and counters.
They pass. The real depth-one run agrees exactly with the preceding report on
all rows, witness lists, incomplete values, search statistics and source-only
exclusions: 236 verified patterns, 40,558 evaluations and 5,796 witnesses.

A depth-two run capped at 10,000 retained states is in progress, as is the broader
frontier/inventory test run. No depth-two coverage claim is made yet. Main has
advanced to `b62a340`, completing and promoting the arc columns; integrate it after
these fixed-snapshot measurements finish.

## Deeper witnesses and dispersion compactness

The streamed depth-two search finished at its 10,000 retained-state cap after
1,139,349 evaluations, retaining 17,726 witnesses including retired states.
It found 254 verified patterns and 288 source-supported patterns, increases of
18 each over depth one. It did not reach a fixed point. The 18 additional witness
expressions are saved in `depth-two-witnesses.txt`; they are recipes to re-evaluate,
not stored property values. All 32 frontier/inventory tests passed, including the
real-data invariants, parallel equivalence and new streaming regressions.

`UltraconnectedDispersion.lean` proves that an ultraconnected space with a
dispersion point is compact. Each other point's closure is confined to itself
and the dispersion point. When the complement has at least two points,
ultraconnectedness forces the dispersion point into every singleton closure,
so its only open neighbourhood is the whole space. The smaller case is finite.
Independent mathematical/prose review approved the proof; its requested links
to connectedness between a set and its closure and finite compactness are included.

The theorem reduces canonical candidates from 1,243 to 1,231, with combined
candidates unchanged at 1,099. The remaining source-only gap is 132. The module
and generated content checks compile with `--wfail`, and content validation passes.
Main has advanced through `b473cf6`; integrate its completed arc columns and
universe-polymorphic cardinality transfers after checkpointing this parcel.

## Reusing witnesses after arc-column completion

Merge `d0c6ba0` integrates main through `f9a20e9`, including both completed arc
columns, further covering results, universe-polymorphic cardinality transfers
and the distinct power-set-many-origins representative. Additive imports and
family expectations preserve the study's results. The initial pre-merge build
was invalidated when generated sources changed; a fresh full merged build with
`--wfail` succeeded. Lint, content validation, generator checks and 29 targeted
content/inventory tests pass on the merged state.

The inventory now reads `witness_file` from the research specification and
re-evaluates its saved expressions using current canonical proofs. Recipes are
not counted as named spaces; duplicates are normalized, and only Lean-status
derivations receive verified credit. A regression changes a supporting theorem's
status in a fresh content snapshot and confirms that the saved expression loses
its verified credit, rather than retaining cached values.

With the 18 saved recipes and a fresh depth-one search, coverage is 259 verified
patterns (89 named) and 287 source-supported patterns (96 named). Canonical and
combined candidate counts remain 1,231 and 1,099. This is not a full depth-two
source-supported inventory: only the recipes yielding the 18 additional verified
patterns were retained. The depth-one search takes 41,161 evaluations and retains
5,855 witnesses, without reaching a fixed point or hitting its cap.

## Path-connected spaces with dispersion points

`PathDispersion.lean` proves the specialization dichotomy at a dispersion point
of a path-connected space. Each point is comparable with the dispersion point:
otherwise its singleton is closed and a path fibre is also open, contradicting
connectedness of the interval. Transitivity and the two-point bound on other
singleton closures then give either a dense dispersion point or one whose only
open neighbourhood is the whole space. The statement is attributed to David Gao's
checked answer; the formal proof uses a clopen fibre instead of a first hitting time.

The canonical consequence says that failure of local path connectedness forces
ultraconnectedness. Existing implications then give normality and compactness,
settling eight canonical candidates. Independent review approved the mathematics;
the exposition explicitly identifies the space, links dispersion points, and
states that the clopen fibre contains zero and misses one.

Canonical candidates are now 1,223, versus 1,099 combined-source candidates.
Witness coverage remains 259 verified patterns including saved recipes (89 named)
and 287 source-supported (96 named). The 124 source-only exclusions now concern
Hausdorff path-to-arc extraction and its local consequence, and the complete
metrizability/zero dimensionality of scattered metrizable spaces. These remain
formalization tasks, not recorded open questions.

The full Lean build with `--wfail`, content validation and 29 content/inventory
tests pass. Main advanced to `fe3bba8`, settling further covering values; integrate
that commit at this parcel boundary.

## Michael-product and Katětov integration

Merge `7299ee0` integrates main through `fe3bba8`. The full merged library builds
with `--wfail`. Verified named patterns increase from 89 to 90, while total
verified coverage including saved recipes remains 259; the new named pattern
already had a constructed witness. Source-supported coverage remains 96 named
and 287 total. Candidate counts remain 1,223 canonical and 1,099 combined.
The refreshed depth-one search evaluates 41,659 constructions and retains
5,856 witnesses, with neither a fixed point nor a cap reached. Lint and all 29 targeted
content/inventory tests pass after integration. Main subsequently advanced to
`8383742` (countable extent); review it at the next boundary.

## Countable-extent integration and path-image reduction

Merge `b795718` integrates main through `48d8610`, including countable-extent
criteria and the negative values for two discrete product examples. The merged
library builds with `--wfail`, content validation passes, and all 29 targeted
content/inventory tests pass. The refreshed inventory remains 1,223 canonical
candidates, 1,099 combined-source candidates, 259 verified patterns (90 named),
and 287 source-supported patterns (96 named). The depth-one search again performs
41,659 evaluations and retains 5,856 witnesses without reaching its cap or a
fixed point.

Commit `ba206ca` adds checked preparatory lemmas in `Wip/HausdorffPathImage.lean`:
a path into a Hausdorff space is a quotient map onto its image, that image is
compact and locally path connected, and arcs in the image lift to the ambient
space through its inclusion. The module builds with `--wfail`. These lemmas do
not yet prove arc extraction and do not add canonical implications or witness
patterns. The remaining step is to construct an injective path in the image;
local path connectedness alone cannot be substituted for local arc connectedness
in the existing arc-joining theorem.

## Countable metacompactness of sums

Commit `9e5671d` proves that a disjoint sum is countably metacompact if and only
if both summands are, with no nonemptiness or separation hypotheses. The proof
combines refinements transported through the open summand embeddings; the
converse uses the existing closed-embedding inheritance theorem. Independent
review approved the formal theorem and transfer and requested an explicit
instruction to discard empty traces in the prose's converse, which was added.

A fresh depth-one inventory with saved recipes increases verified coverage from
259 to 279 patterns. Source-supported coverage increases from 287 to 298.
Named coverage remains 90 verified and 96 source-supported. Candidate counts
remain 1,223 canonical and 1,099 combined-source: this transfer supplies witnesses
rather than excludes assignments. The search evaluates 41,659 constructions and
retains 6,064 witnesses, with neither cap nor fixed point reached. The theorem
parcel passes the full Lean build, content validation and 29 targeted tests.

## Derived conditional-proof integration

Merge `0960b9a` integrates main through `b7a7a77`, including generated proofs
for derived conditional values and promotion of three cardinality properties
to the main grid. The study keeps its original 28 coordinates. The refreshed
inventory has the same candidate and witness counts as the sum-theorem
checkpoint. A clean rebuild of our Lean library with `--wfail`, content
validation, the Mathlib crosswalk generator check and a strict site build pass.
The strict build produces 1,437 pages. Environment lint exposed unused topology arguments in the uniform generated
conditional-rule wrappers. Commit `22cdcbd` documents a local linter exception
for these wrappers; rebuilding and lint then pass, as do all 15 conditional-proof
tests. The full Python run finishes with 661 passed, five site-test failures and
one skipped optional source-clone check. The site failures concern newly main
cardinality columns, a Lean-link filename mistaken for reader-facing source
comparison, and generic conditional-proof wording; the five failures all pass after targeted fixes. The complete site-data test
module then passes all 39 tests.

## Further product witnesses and covering theory

The second capped depth-two search starts from checkpoint `5df404f`, including
the sum countable-metacompactness transfer. It evaluates 1,210,730 constructions,
retains 17,708 witnesses including retired states, and reaches the 10,000-state
cap without a fixed point. It finds 281 verified patterns and 304 source-supported
patterns. Two new verified witness recipes are appended to the saved recipe file;
no property values are stored there. The source-supported-only recipes are not
all retained, so the subsequent shallow count is not directly comparable with
that depth-two source-supported count.

The theorem that normal countably metacompact spaces are countably paracompact
is proved by shrinking the open supersets in the existing decreasing-closed-set
criterion. It assumes neither T₁ nor nonemptiness. Canonical transfer records
also expose the existing arc-connected product theorem with an indiscrete factor
in both coordinate orders. New lemmas show that nonempty open subsets of a
nontrivial arc-connected space have at least two points, and deduce the analogous
local arc-connectedness transfers when that factor is also locally arc connected.
Independent review approves these statements, clauses and proofs. The generated
checks explicitly introduce the property premises of the transfer clauses.

A fresh depth-one inventory with the two saved recipes gives 281 verified
patterns and 300 source-supported patterns; named coverage is still 90 and 96.
Candidate counts remain 1,223 canonical and 1,099 combined-source. The search
performs 41,659 evaluations and retains 6,058 witnesses. Content validation and
all 29 targeted content/inventory tests pass. The new rules improve available
derivations without increasing this shallow run's pattern count beyond the two
saved depth-two witnesses.

## Completed extent-column integration

Commit `da15618` records the reviewed covering and arc-product proofs, and the
two additional witness recipes. Merge `f1b2fdd` integrates main through
`e2a31d2`, including completed countable-extent and metacompactness columns.
The study's 28 coordinates are unchanged. The merged library builds with
`--wfail`, environment lint passes, and content validation passes. The inventory
remains 281 verified patterns (90 named), 300 source-supported (96 named),
1,223 canonical candidates and 1,099 combined-source candidates. A fresh
41,659-evaluation depth-one run retains 6,252 witnesses without a cap or fixed
point. The countable-extent assertion in the supplementary-facts site test is
updated because that property is now a main grid column. The combined
content/inventory/site-data test run is still in progress at this checkpoint.

## Two implications from the refreshed triple frontier

The preceding combined test run finishes with 67 passes and one failure from
the old in-memory supplementary-facts assertion. Rerunning that test against
the committed source passes. A fresh depth-one frontier initially finds five
unresolved pairs and 288 unresolved triples, with 192 entries in the residue
category. This is an exploratory frontier, not a list of literature-open problems.

Commit `7672851` proves two implications selected from this frontier. Locally
connected zero-dimensional spaces are perfectly normal: open sets are unions
of components, components are open, and thus every closed set is open. This
excludes twelve candidates. A space with a dispersion point that fails T₀ is
indiscrete: an indistinguishable pair must include the dispersion point; replacing
it by the other point leaves a connected, totally disconnected complement,
which must be a singleton. This excludes three more candidates. Both proofs
compile, pass lint, and receive independent mathematical and prose review.
PatrickR's checked answer is cited for the dispersion-point separation argument.

Canonical candidates decrease from 1,223 to 1,208 and combined-source candidates
from 1,099 to 1,084. All 281 verified patterns remain witnessed. A repeat of the
same frontier computation gives five unresolved pairs and 273 unresolved triples.
The frontier search uses depth one and does not seed the saved depth-two recipes;
its unresolved count is therefore an upper bound for this search's evidence,
not the final study frontier.

Main through `e0f0d37` is integrated, including the Sorgenfrey-plane covering
proof and restoration of countable extent to the secondary properties after the
book-column audit. The 28 study coordinates are unchanged. The merged build
with `--wfail`, environment lint and content validation pass. The fresh shallow
inventory retains 6,248 witnesses in 41,659 evaluations, yielding 281 verified
patterns (90 named) and 300 source-supported (96 named). All 83 content, inventory,
site-data and conditional-proof tests pass on the merged state.

## The small non-T₀ biconnected cases

Commit `9adf01f` strengthens the existing biconnected separation proof from
infinite spaces to spaces with at least four points. The proof only needs a
point outside each specified triple; the previous infinite-space declarations
remain as wrappers with unchanged signatures. Contraposition gives a covering
triple for every non-T₀ biconnected space, hence the bound of three points.

A second theorem proves complete normality for spaces with at most two
indistinguishability classes. For nonempty separated sets, points from the two
sets must represent different classes, so the two closures cover the space.
Their opposite complements are disjoint open neighbourhoods. Together with the
three-point bound and a distinct inseparable pair, this makes every non-T₀
biconnected space completely normal. Independent review approves both proofs;
the exposition includes the closure-of-a-pair justification and identifies the
symmetric exchange in the separation argument.

This excludes two more assignments: 1,206 canonical candidates and 1,082
combined-source candidates remain. Witness coverage before integrating main is
281 verified and 300 source-supported patterns. The proof package passes build,
lint, content validation and all 29 content/inventory tests.

Merge `809cae9` integrates main through `29d0b6f`, adding five spaces, the radial-plane
covering obstruction and the completed book-column analysis of its 208 spaces.
The fresh inventory reaches 301 verified patterns (93 named) and 319
source-supported patterns (97 named). Candidate counts stay 1,206 and 1,082.
The shallow construction search performs 43,685 evaluations and retains 6,589
witnesses, with neither cap nor fixed point. Six documented open cells and
missing source spaces remain in main's inventory; completion of the chart-column
analysis is not completion of this study. The merged build, content validation
and environment lint pass, as do all 87 tests in the broader focused Python suite.

## Eventually-zero sequences

The space of eventually-zero real sequences, with the subspace topology inherited
from the countable product of real lines, supplies a metrizable, arc-connected,
locally arc-connected witness that is not completely metrizable. The subspaces
supported below a fixed index are closed and nowhere dense and cover the whole
space. Extension by zero from finite-dimensional Euclidean spaces also proves
σ-compactness. Five direct values settle all 57 main properties; second countability
is derived from σ-compactness and metrizability rather than stored redundantly.
The Lean proofs and exposition received independent mathematical review.

The depth-one inventory in `work/connectedness-separation-study/finite-support-sequences.json`
raises verified coverage from 301 to 304 patterns (94 named), and source-supported
coverage from 319 to 322 (98 named). The three additional patterns are represented
by the space itself, its disjoint sum with a circle, and its product with the
closed infinite broom. Candidate counts remain 1,206 canonical and 1,082 with
source theorems. The search performs 44,198 evaluations and retains 6,639 witnesses;
it hits neither its node cap nor a fixed point. Main remains at `29d0b6f`, already
integrated in this worktree. The clean 19,137-job Lean build with `--wfail`,
environment lint, content validation, strict 1,482-page site build and all 29
content/inventory tests pass.

## Registering the global arc cardinality bound

The existing proof in `Theorems/LocalArcCardinality.lean` that an arc-connected
space smaller than continuum has at most one point is now registered as a
canonical implication. Previously only its local consequence was registered.
The global rule supplies negative arc values on nontrivial countable
constructions. Independent review confirms the statement, including empty spaces
and the absence of separation assumptions.

The shallow inventory `work/connectedness-separation-study/global-arc-bound.json`
now witnesses 317 verified patterns, up from 304; source-supported coverage stays
322. Candidate counts remain 1,206 canonical and 1,082 combined-source. The
19,137-job incremental build with `--wfail`, environment lint, content check and
all 29 content/inventory tests pass. No mathematical proof was changed: the new
generated check applies the existing declaration to the canonical property types.

## Integrating the five-space source checkpoint

Main through `83a6094` is merged, including the two Roy spaces, Duncan space,
the continuum power of the discrete naturals and the finite-support ordinal
power. Additive conflicts in the space grouping and root imports retain both
branches; generated checks are regenerated from the merged canonical content.
The study worktree now has 214 spaces and seven documented open grid cells.

The shallow inventory `work/connectedness-separation-study/after-source-five.json`
reaches 335 verified patterns (96 named) and 339 source-supported patterns
(99 named), an increase of 18 verified patterns over the global arc bound
checkpoint. Candidate counts remain 1,206 canonical and 1,082 combined-source.
The search evaluates 46,808 constructions and retains 6,895 witnesses without
hitting its cap or reaching a fixed point. The merged 19,161-job build with
`--wfail`, environment lint, content validation and all 87 focused Python tests
(content, inventory, derived cases and site data) pass.

## Additional constructions and open-extension reflection

The depth-two search started before the arc-cardinality registration and latest
main merge finished after 1,399,393 evaluations, retaining 21,239 witnesses and
hitting its 12,000-node cap (the retained-witness total includes retired nodes).
It was not a fixed point. Six recipes witness patterns absent from the later
shallow inventory. They are saved in `depth-two-witnesses.txt`; re-evaluation
against the merged canonical theory raises verified coverage from 335 to 341,
with 345 patterns supported by source claims. No values from the older search
are carried forward without re-evaluation.

A new Lean theorem proves that a connected space is biconnected whenever its
open extension is biconnected. A connected partition of the original space
extends to one of the extension by adjoining the new point to a nonempty part;
the new point lies in its closure. The theorem and its canonical transfer clause
received independent mathematical and prose review, including empty cases.
It settles the missing negative biconnectedness of the open extension of the
cofinite naturals, raising verified coverage to 342. The source-supported total
remains 345. Only the patterns supplied by the Tychonoff corkscrew, Erdős space
and pseudo-arc still lack verified representatives among the source-supported
patterns found by this search. This is a statement about the searched witnesses,
not a claim that all other candidate patterns lack examples in the literature.

The latest report is `work/connectedness-separation-study/open-extension-biconnected.json`:
1,206 canonical candidates, 1,082 combined-source candidates, 342 verified
patterns and 345 source-supported patterns; 46,808 shallow evaluations and 6,891
retained witnesses. The study includes main through `83a6094`; a later main
checkpoint, `f3c2961`, adds three further spaces and is pending integration.
The clean 19,163-job build with `--wfail`, environment lint, content validation,
29 focused tests and strict 1,505-page site build pass.

## Three-space main integration

Main through `f3c2961` adds Gao's space, Hart's modified cocountable topology
and the supercontinuum power of the discrete naturals. The worktree now contains
217 spaces and 796 theorems. The merged 19,175-job build with `--wfail`, lint,
content validation and the 29 content/inventory tests pass. The new source
checkpoint raises shallow verified coverage from 342 to 345 (97 named), with
348 source-supported patterns (100 named). The report is
`work/connectedness-separation-study/after-source-three.json`; candidate counts
remain 1,206 canonical and 1,082 combined-source. Main's subsequent `f01c70f`
contains staged literature work, which is not integrated into this checkpoint.

## Focused construction search and recipe validation

`tools/study_witness_search.py` explores constructions using one representative
per signed partial study signature and established side-condition set. It retains
full canonical rows for deductions and checks accepted compiled states against
the ordinary evaluator. Retention is deliberately heuristic: properties outside
the study can distinguish discarded representatives, so no fixed-point or
exhaustion claim follows. The output is recipes to re-evaluate, not stored values.
A 2,000-signature run found one further pattern, represented by the open extension
of the sum of the open extension of Kirch's space and the odd-even topology.
A subsequent 5,000-signature run made 89,241 evaluations without adding another
pattern after the full-search recipes had been incorporated.

The full depth-two search on the previous main checkpoint finished with
1,481,506 evaluations and 21,222 retained witnesses, hitting its 12,000-node cap.
Seven further recipes survive re-evaluation against the latest merge. Together
with the focused search's one recipe, they raise verified coverage from 345 to
353, and source-supported coverage from 348 to 356. The current audited inventory
is `work/connectedness-separation-study/validated-depth-two.json`. Candidate counts
remain 1,206 canonical and 1,082 combined-source; 97 verified named patterns and
100 source-supported named patterns are unchanged.

Independent code review found that the existing row evaluator accepts malformed
expressions, including incorrect operator arities. Both study tools now use a
shared validator before accepting recipes. It checks operator identity, arity,
stub status, unknown spaces, cycles and transitive axiom requirements in named
constructions. Frontier closure filters these requirements before dominance,
respecting explicitly assumed axioms. Every explicit input is checked before
node caps apply. The saved research recipes pass validation; no counted witness
was removed. Regression tests cover the malformed terms and conditional nested
spaces that exposed the bug. Independent re-review approved the fix, and all
69 frontier, inventory, focused-search and canonical-content tests pass.

## Refreshed minimal frontier through triples

The inventory now accepts `--frontier-size 3`. It intersects literal-support
bitsets for all projected models and all partial witness rows, including saved
recipes. A witness with unknown coordinates supports neither sign there; it is
not discarded merely because it lacks a full 28-property assignment. Minimality
requires every immediate proper sub-combination to be witnessed. Canonical and
combined-source evidence are computed separately, and canonical frontier items
record their source theorem exclusion or supporting source witnesses.

Reproduction:

```sh
uv run tools/study_inventory.py --spec notes/connectedness-separation-study/study.yaml --output work/connectedness-separation-study/frontier-triples.json --max-depth 1 --max-nodes 12000 --frontier-size 3
```

There are **no unresolved singletons or pairs** in either evidence mode.
The canonical frontier has **233 triples**. Of these, **15** are excluded by
source theorems not yet available to the canonical deduction, **34** have
source-supported examples, and **184** remain unresolved with the searched
source evidence included. This is an exact count relative to the models and
witnesses in the report, not a claim that the construction search is exhaustive
or that all these questions are open in the literature.

The 15 source-excluded triples fall into two proof packages: Hausdorff
path connectedness implies arc connectedness (and the local counterpart), and
the zero-dimensionality and complete metrizability of scattered metrizable
spaces. The existing source witnesses for the other 34 triples are:

| Source space | Canonical frontier triples supported |
| --- | ---: |
| Hewitt's condensed corkscrew | 10 |
| Rudin's Dowker space | 10 |
| Tychonoff corkscrew | 9 |
| Erdős space | 5 |
| Thomas corkscrew | 4 |
| Pseudo-arc | 3 |
| Solomon's scattered space | 1 |

These cover counts overlap. Among the 184 remaining triples, failure of
countable metacompactness occurs in 62, biconnectedness in 57, and having a
dispersion point in 55. These are concrete priorities for further witness and
theorem work. The full-assignment counts remain 353 verified patterns and 356
source-supported patterns, with 1,206 canonical and 1,082 combined-source candidates.

Independent review approved the algorithm and compared it with exhaustive
partial-assignment enumeration in 780 randomized cases. The tracked tests also
include a deterministic randomized exhaustive oracle, partial-witness regression,
a triple with all pairs witnessed, and empty-evidence cases. All 73 frontier, inventory, focused-search and canonical-content tests pass. No Lean or canonical mathematical records changed in this checkpoint.
Main was checked through `610a2a7`; its changes since the last merge concern staged
literature work, source coverage prose and verification notes, so this checkpoint
does not integrate them.

## Integrating weak Hilbert space and the next source checkpoint

Main through `7706647` is integrated, including the weak topology on separable
Hilbert space, Helly space, Cohen's modified plank, the irrational-coordinate
plane and the hyperbolic region. Additive conflicts in the space grouping retain
both branches; generated checks are regenerated. The merged 19,195-job build,
lint and 180 selected Python tests (including canonical content and site data)
pass. Staged literature files from main remain staged material, not canonical
facts of this study.

The inventory `work/connectedness-separation-study/after-weak-hilbert.json` retains
353 verified and 356 source-supported patterns, with 1,206 canonical and 1,082
combined-source candidates. There are still no unresolved pairs, 233 canonical
minimal triples and 184 with source evidence included. The shallow search now
makes 50,041 evaluations and retains 7,242 witnesses. These source spaces add
useful verified mathematical material without changing these study counts.

## Sparse candidate-cover certificates

`Slices/Sparse.lean` adds a kernel-checked certificate framework for projected
candidate coverage. A decision tree splits on coordinates of the full Boolean
theory. A rejection leaf names a clause whose literals are all forced false by
the branch. An acceptance leaf names a candidate whose selected coordinates are
all forced by the branch. Bounded indices prevent references outside the supplied
clause and candidate tables. Induction proves that every model of the supplied
clauses projects to a listed candidate; no witness existence is inferred.
Hidden intermediate properties can be split without appearing in the study.

The framework does not enumerate `Row.all`. Its executable checks include a
28-coordinate positive-unit-clause example with only 57 tree nodes, hidden
coordinates, and rejected invalid accept/reject leaves. Independent mathematical
review approved the soundness proof and empty/degenerate cases. The clean
19,197-job library build with `--wfail` and environment lint pass.

A scratch prototype of the current canonical theory has 80 variables, 438 clauses
and 1,206 projected candidates. A decision tree with 6,951 nodes (1,206 acceptance
leaves, 2,270 rejection leaves, maximum depth 77) passes an independent Python
check of its leaves. Data, scripts and generated Lean live under
`work/connectedness-separation-study/` as `certificate-prototype.json`,
`benchmark_certificate.py`, `export_certificate_prototype.py` and
`CertificatePrototype.lean`. The concrete Lean kernel check is running at this
checkpoint, so this is not yet a Lean-checked certificate for the study.
A production generator must also connect every encoded clause to its canonical
topological theorem; the generic coverage theorem explicitly assumes clause
satisfaction. Witness certification and the published sparse-study interface
remain further work.

Main now has `43fa693`, which integrates Tychonoff's corkscrew and Erdős space.
These target previously identified frontier gaps and should be integrated next.

## Integrating Erdős space and Tychonoff’s corkscrew

Main through `43fa693` is integrated. The regenerated checks, 19,217-job
`lake build --wfail`, environment lint, canonical content check and 86 selected
content, inventory, witness-search and site-data tests pass. The worktree has
224 canonical spaces, including the study's finite-support sequence space.

The refreshed inventory `work/connectedness-separation-study/after-corkscrew-erdos.json`
has 365 verified full patterns (99 from named spaces) and 366 source-supported
patterns (100 named). Candidate counts remain 1,206 canonical and 1,082 with
source implications. The canonical minimal unresolved triples fall from 233
to 219; 184 remain when source evidence is included. There are no unresolved
singletons or pairs. The shallow construction search evaluates 50,590 expressions
and retains 7,311 witnesses; this is bounded search, not a fixed point.
The pseudo-arc is now the only source-supported full pattern without a verified
witness in this inventory.

The concrete sparse certificate has now passed Lean's kernel, split into 680
small checked subtrees and 679 composition steps. A second version using balanced
lookup trees also passes. Both certify the encoded 438-clause Boolean theory's
coverage by 1,206 candidates. The clause and variable tables exactly match the
current merged canonical extraction. Independent review decoded every candidate,
projection coordinate and clause, reconstructed the full 6,951-node tree, and
independently enumerated the same 1,206 SAT projections.

The monolithic prototype was stopped after excessive memory use; chunking checks
the same obligation successfully. For production, generate all lookup tables
from the same input as the certificate: the first scratch chunk exporter copies
its tables from an earlier generated file, although those tables were verified
to match in this run. Connecting the encoded clauses to actual topological
Lean declarations remains required, as do witness certification and the sparse
publication interface. This is not yet a complete study certificate.

## Reproducible certificate generation

`tools/study_certificate.py` now extracts the canonical clauses and enumerates
projected candidates directly, then generates the balanced lookup tables and
chunked proof from that same payload. It no longer reads tables from a previous
Lean file or relies on a saved inventory for its candidate list. The current
run reproduces 1,206 candidates and the 6,951-node certificate. Three tests pass,
including 80 randomized exhaustive comparisons of projections and independent
checks of every leaf's semantics. The renderer currently requires nonempty
tables, documented explicitly; the pure builder handles contradictory theories.

The generated full-study file is being checked in Lean. The topology bridge
should reuse the canonical generator's implication, induced-implication and
condition-proof construction, give those proofs names, and show that the Boolean
row obtained by deciding each property satisfies every encoded clause. This
must be checked before describing the conditional coverage certificate as a
topological upper-bound theorem. Main has advanced through `7f7b62a`, including
the deleted Tychonoff corkscrew; integration is deferred until the running
certificate check finishes.

## Deleted corkscrew integration and topology bridge

Main through `7f7b62a` is integrated, adding the deleted Tychonoff corkscrew,
countable closed metacompact covers, the exact Cauchy-sequence completion and the
bounded-closed Hausdorff metric. The merged 19,225-job build, lint and content
check pass, as do 89 selected content, certificate, inventory, search and site tests.
The worktree has 225 spaces, 804 theorems and 12,818 Lean-verified
cells, with seven documented open cells. The refreshed inventory remains at
365 verified patterns, 366 source-supported patterns, 219 canonical minimal
triples and 184 source-supported minimal triples. Its shallow search evaluates
51,142 constructions and retains 7,323 witnesses.

The reproducible generated certificate passed Lean (session 48385). Its 438
clauses and 80 variables still match the newly merged canonical extraction.
A scratch topology bridge has proved the first 20 clauses from their canonical
Lean declarations. The full bridge builds named implication proofs, converts
each to its disjunctive clause, and connects it to the Boolean row obtained by
deciding the actual property expressions. The first full run found three propositional-automation failures involving
existential predicates. A second run uses explicit implication application and
clause-negation elimination throughout; it is in progress.
Characterisation-induced clauses share theorem IDs, so bridge generation must
also match their individual conclusions, not collapse them into an ID-keyed map.

## Clause validity for actual topological spaces

All 438 scratch clause proofs now pass Lean, including their identification
with `Satisfies` for the Boolean row formed by deciding the actual property
expressions. Explicit application of each named implication avoids premature
instance synthesis; classical clause-negation elimination avoids propositional
automation failures on existential predicates. The bridge handles ordinary
implications, characterisation-induced implications and condition implications.

`tools/study_certificate.py --topology` now generates that bridge together with
the candidate certificate and a final `topology_coverage` theorem. The combined
file is being checked and independent generator review is pending. This mode
has not yet been promoted as a library theorem. Witness certification, the
unresolved patterns and publication remain unfinished.

## Topological candidate coverage checked

The combined generated `topology_coverage` theorem has passed Lean: for every
carrier in any universe and every topology, its 28-coordinate study pattern
is one of the 1,206 candidates. Independent review reconstructed all 438 clauses
(274 direct, 69 characterisation-induced and 95 condition clauses), matched
their actual proposition expressions and checked the ordered projection.
This is now a topological coverage result, not merely conditional CNF coverage.
It still does not assert that every candidate is realisable.

Review found a general generator defect outside the current dataset: two
condition implications for the same property with opposite signs shared an
origin, and lookup discarded the sign. The renderer now derives polarity from
the encoded literal and validates it against the condition's premises. A new
regression covers both signs; all four certificate tests pass. The current
generated proof statements are unchanged by the fix. The generated header now
distinguishes conditional CNF coverage from topology coverage. An additional
run enforces `assert_standard_axioms topology_coverage`; it is in progress.

Witness reconstruction through the existing `ConditionalProof` engine succeeds
for one recipe for each of the 365 verified patterns, after registering recipe
nodes only in a scratch content view. This is proof generation, not yet a
Lean-verified lower bound: the first three generated proofs are being checked.
All scratch scripts and generated files remain under `work/`.

## Shared witness certificates

The additional coverage run with `assert_standard_axioms topology_coverage`
passed. Thus the checked coverage proof depends only on Lean's standard axioms.

The first three witness conjunctions passed using shared closed lemmas. The
superseded monolithic check of the same three statements was stopped only after
this replacement succeeded. Shared lemmas avoid repeatedly elaborating large
local proof blocks and retain the same explicit signed property conclusions.
`tools/study_witness_certificate.py` now validates recipe structure and axiom
requirements, rechecks every signed inventory value against current content,
and reconstructs proofs through the existing conditional proof engine with no
extra axioms assumed. Anonymous recipe nodes exist only in the scratch content
view. It emits an axiom audit for each witness conjunction.

Five tests pass, covering a wrong claimed value, malformed recipe, duplicate
pattern, contradictory evaluator result, multiline recipe normalization and a
valid reconstructed witness. The full generated file has 365
witness conjunctions and 12,146 shared intermediate facts; Lean checking and
independent tool review checked all 10,220 signed conjuncts and their references.
Review requested canonical contradiction checks and normalized recipe emission;
both fixes are implemented. Regeneration is byte-for-byte identical to the
file in the active Lean run. The Lean run remains in progress. This is not yet the final lower-bound
certificate, which must also relate these conjunctions to the study's row table.
Main through `8906eba` has Thomas and Hewitt corkscrews and a conditional special
Luzin set, queued for integration after the running witness check.

A separate small Lean probe verifies conversion from signed conjunctions to
Boolean row equalities using `decide`. The witness generator still emits
conjunctions; connecting all of them to the common study row representation
remains the next implementation step after full witness validation.

## Main's corkscrews and witness-proof specialization

Main through `eb22ed2` is integrated, including Thomas and Hewitt corkscrews,
doubled discrete reals, the conditional special Luzin set and exact real-subset
identifications. The worktree has 232 spaces and 810 theorems. Its 19,267-job
Lean build, lint, content check, 167 focused Python tests and 156 additional
site/content tests pass. Merge resolution preserves the study's
stronger recipe validation, which already checks named constructions' inherited
axioms, alongside main's conditional-space changes elsewhere.

The refreshed inventory has 367 verified patterns (100 named) and 368
source-supported patterns (101 named), still with 1,206 canonical and 1,082
combined-source candidates. Minimal unresolved triples fall to 210 canonical
and 181 source-supported. The bounded depth-one search evaluates 53,382 recipes
and retains 7,583 witnesses. Its source claims remain predictions, and the
conditional Luzin construction is excluded from unconditional witnesses.

The first full 365-witness Lean check failed on specialization of orderability
implications: a concrete ordinal's ambient order instance was selected inside
a property expression instead of the existentially bound order. The failed
facts were caught by the witness axiom audits. The generator now first attempts
the concrete target's existing Lean instance, then falls back to the reconstructed
proof. The isolated ordinal case passes this way. This does not change any
canonical property or theorem; the new full 367-witness check is in progress,
with output saved to `work/connectedness-separation-study/witness367-check.log`.

The generator's new optional `--rows` mode emits Boolean row equalities and
explicit existence theorems as well as signed conjunctions. Its ordinal test
using the actual 28 study properties passes Lean and the standard-axiom audit.
A test including the secondary linearly-orderable coordinate instead correctly
fails at the abstract-to-concrete property identification: the ambient-order
capture issue remains outside this study's coordinates. This is a generator
limitation to resolve before claiming support for that extended property set.
The full 367-conjunction check remains active; full row certification has not
started. Five witness-tool tests pass after the mode addition.

## Remaining witness-generator failures and row tests

The 367-conjunction run finished with four generator failures: an untyped
carrier alias interpreted a set as a value; indentation was lost inside an
asserted multiline proof; and two intermediate orderability expressions selected
ambient order structures. Witness axiom audits rejected every affected result.
Carrier aliases now explicitly have type `Type _`, multiline blocks retain
indentation, and concrete order witnesses may be supplied directly by existing
instances. The regenerated library builds and 24 focused Python tests pass.

A targeted run over all 15 affected patterns, now including row equalities and
existence, reduced the failure to a mixed-universe construction involving the
Dieudonné plank. The recorded product theorem's carrier universes do not support
that concrete specialization. The tool now ranks available recipes by expanded
carrier-type length before recipe length; every selected full pattern is still
revalidated. A second targeted run uses alternative known witnesses for the same
15 patterns. No pattern is dropped or weakened. The general mixed-universe
reconstruction limitation remains; this is not a repair of that theorem.

Two scratch generic counting lemmas also pass Lean: distinct witnesses contained
in a set and a candidate cover bound its cardinality, and bounded natural-number
encodings induce distinct Boolean rows. They avoid enumerating all `2^28` rows
and remain to be integrated with the concrete certificates.

## Targeted row certification and numerical lower bounds

The 15 alternative witnesses all pass Lean, including their 420 signed row
coordinates, existence in `Type 0` and standard-axiom audits. Independent review
confirmed the row order and bit encodings. Reusing the compiled artifact, a
second checked theorem proves at least 15 realised rows: encoded words are
bounded and strictly increasing, hence their Boolean rows are distinct.
The generated full 367-row certificate includes the same counting argument.
It has not yet finished checking. The clean 19,269-job library build passes
without warnings; the full row certificate and a reusable compiled candidate
coverage certificate are now running. Environment lint also passes.

`Slices/SparseBounds.lean` supplies the reviewed generic lower and upper
cardinality bounds and binary-encoding injectivity theorem. Its clean library
build passes. The generator's `--rows` mode now emits a lower-bound theorem,
not just per-space conjunctions. A nonpalindromic mixed-sign regression protects
coordinate order, and all 25 focused tests pass.

Main has advanced through `10c1e89`, a checkpoint of inventory work and staged
parcels; it has not been integrated during these active certificate checks.

The new counting generator also received independent review: every sorted word
and its original witness index were checked in both the 15-row and 367-row
outputs. It preserves all patterns and proves a lower bound specifically for
spaces in `Type 0`. Twenty-two canonical-content tests also pass. The full
certificates are saved with compiled artifacts so their eventual combination
will not require re-elaborating all witness proofs.

## Full row bounds and a sound sparse classifier

The full 367-row certificate now passes Lean: all witnesses, Boolean row
identifications, existence in `Type 0`, distinctness and the numerical lower
bound. The compiled 1,206-candidate topological coverage certificate also passes,
including its standard-axiom audit. An explicit row-agreement theorem identifies
the 28 study properties with the projected coordinates of the full theory.
The combined theorem passes without warnings and proves that the number of
realised study rows in `Type 0` lies between 367 and 1,206; its axiom audit passes.
The 839 other candidates are unresolved by these certificates, not asserted to
be literature-open. Compiled artifacts are under `work/connectedness-separation-study/`
as `AllWitnessRows`, `CandidateCoverage` and `StudyCombination`.

`Slices/SparseDecision.lean` searches only the witness and candidate families.
A witness result supplies its row index and proves realisation. A refutation
excludes a row by the candidate cover. An unresolved result supplies a candidate
index and proves only that no listed witness matches. Its soundness proof,
including empty families and duplicate rows, passed independent review. Three
kernel examples exercise the cases. The module build passes (19,271 jobs).
It uses executable `Fin.find?`; the initial `Fin.find` formulation's computation
examples could not reduce that imported definition under the module system.

Main now has `90ddbd9`, integrating Tangora's connected space, queued for the
next integration after the current certificate checkpoint. The source and
publication work remains incomplete.

The reproducible bundle generator now emits candidate coverage, all witness
rows and their combined classification module. The two large generated modules
are byte-identical to the checked certificates; the new classification module
also compiles, including the bounds and classifier correctness axiom audits.
Independent review checked every candidate and witness index against the
manifest and verified all three source digests. Files are written as explicit
UTF-8 bytes so those digests describe the stored files on every platform.
The manifest deliberately retains `generated-unchecked`; Lean verification is
a separate step. Artifacts remain under `work/`, outside the published content.

## Tangora integration

Main through `90ddbd9` is integrated, including Tangora's connected space.
The generated checks and merged library build pass with `--wfail` (19,277 jobs),
and canonical content validation passes with 233 spaces and 810 theorems.
The refreshed inventory `work/connectedness-separation-study/after-tangora.json`
retains 1,206 canonical candidates, 1,082 combined-source candidates, 367 verified
patterns (100 named), and 368 source-supported patterns (101 named). The shallow
construction search retains 7,586 witnesses after 53,382 evaluations; it is
neither capped nor at a fixed point. Tangora adds construction witnesses without
adding a full study pattern. The previous full certificates remain a checkpoint;
the new inventory is not itself a new Lean certificate.

## Further witnesses and point attachment

A three-round heuristic search after Tangora reached its 3,000-signature cap
in round two (43,657 evaluations). It found one additional full pattern,
`1111010000000000000000000000`, witnessed by the product of Hewitt's condensed
corkscrew with the product of the Alexandroff square and the disjoint sum of
Mysior's space and the continuum power of the discrete naturals. This recipe is
saved in `depth-two-witnesses.txt`. Its individual 28-property row, existence
and standard-axiom audits pass Lean without warnings in `NewProductWitness.lean`.
The search inventory has 368 verified and 369 source-supported patterns, with
210 canonical and 181 source-supported unresolved triples. The earlier combined
numerical certificate still states 367–1,206; it has not yet been regenerated.
A single-witness generator warning was fixed by marking its constant lookup
argument unused, with a regression assertion.

`Wip/PointAttachment.lean` defines the subspace of `X × Prop` consisting of the
old copy `X × {False}` and the new point `(p, True)`, with the Sierpiński topology
on `Prop`. It proves connectedness preservation, failure of T₁ separation, a
continuous retraction to `X`, and preservation of a dispersion point when the
base is T₁. The punctured attachment is separated into the new open singleton
and the old punctured space. Independent mathematical review approved the
construction and assumptions, including the singleton-base case.

`Wip/AttachedDispersionFan.lean` applies this to the Knaster–Kuratowski apex.
Lean proves that the attachment has a dispersion point, is not T₁, is not
path connected, and is not strongly connected. The two modules build with
`--wfail`. These supply witnesses for several frontier triples, but are not yet
included in canonical counts: the full space grid, exposition and integration
remain to be completed. No claim of novelty is made.

Main has advanced to `0f7e9a0`, integrating Bing and Michael spaces. This is the
next integration checkpoint; the other worktree's uncommitted work is untouched.

## Bing–Michael integration and attachment follow-up

Main through `0f7e9a0` is merged. The regenerated content checks pass: 235 spaces,
811 theorems, and seven recorded open cells. Twenty-eight focused study tests
pass. The new inventory `work/connectedness-separation-study/after-bing-michael.json`
has 1,206 canonical candidates, 1,082 combined-source candidates, 368 verified
patterns and 369 source-supported patterns. Named counts remain 100 and 101.
The depth-one search performs 54,522 evaluations and retains 7,688 witnesses,
without reaching its cap or a fixed point. The clean combined library build
passes with `--wfail` (19,295 jobs), environment lint passes, and both
generated-check freshness checks pass.

The two attachment modules pass their focused environment linters as well as
`--wfail` builds. All four concrete fan conclusions pass standard-axiom audits.
They remain staged mathematical work, not a published space.

Next for the attachment: prove the base inclusion is a closed embedding and
complete its grid. A proposed covering argument is to pull an open cover back
along the base inclusion, refine it there, then pull that refinement back along
the continuous retraction. Every point specializes to its section–retraction
image, so these lifted sets refine the original cover. Local finiteness pulls
back along a continuous map. This suggests paracompactness transfer; it has not
yet been formalised and must not be counted as a result.

## Complete attached-fan grid and 22 triple witnesses

The point attachment is now promoted as `attached-dispersion-fan`. Its definition
is the subspace consisting of the old Knaster–Kuratowski fan in the closed layer
of its product with the Sierpiński space, together with the open point over the
apex. `Theorems/PointAttachment.lean` proves that the original copy is closed and
embedded, that projection is a continuous retraction and quotient map, and that
paracompactness and normality transfer. Complete normality transfers for a T₁
original space; a regular T₁ original space gives a semiregular attachment at a
nonisolated point. The proofs of complete normality, the covering transfer,
semiregularity, and the compactness reflections received independent review.

`Spaces/AttachedDispersionFan.lean` settles all 57 main properties through 15
direct values and canonical implications. A scratch copy containing canonical
content plus only this space has no unknown main cells and no contradictions.
Its generated full 57-property conjunction and standard-axiom audit pass Lean.
All new modules pass `--wfail` builds and their focused environment linters.
The exposition received a separate review; requested links and the explicit
semiregularity containment argument were added before promotion.

The study pattern is `1000000110100000110000000001`. The attachment is completely
normal, paracompact, second countable and semiregular. It has a dispersion point
but is not T₁, path connected or strongly connected. The inventory
`work/connectedness-separation-study/after-attachment.json` has **369 verified
patterns (101 named)** and **370 source-supported patterns (102 named)**.
Candidate counts remain 1,206 canonical and 1,082 combined-source. The new space
witnesses **22 previously unresolved triples**, reducing the canonical frontier
from 210 to **188** and the source-supported frontier from 181 to **159**.
No unresolved singles or pairs are introduced. The depth-one search evaluates
55,098 constructions and retains 7,752 witnesses, without a cap or fixed point.
The earlier full combined certificate still states the 367–1,206 bounds; the
new inventory does not itself update that numerical Lean theorem.

Content validation and generated-file freshness checks pass with 236 spaces,
811 theorems and seven recorded open grid cells. The clean library build passes
with `--wfail` (19,299 jobs), and the strict site build produces 1,612 pages,
including the new space page. The full Python suite passes (708 passed, one
optional clone check skipped), and environment lint passes. Explicit nonempty
and nontrivial side conditions were then added with checked Lean proofs so
construction searches can use the space fully. The regenerated check, content
validation and 37 focused content/inventory tests pass after that metadata addition.
The refreshed `after-attachment-conditions.json` has 370 verified patterns and
371 source-supported patterns: the product with the indiscrete naturals supplies
one further full pattern. Its individual row equality, existence and standard-axiom
audits pass Lean. The frontier counts remain 188 and 159. Final environment lint
also passes after the side-condition addition.

Main has advanced through `5450ddb`, adding the fourteen-set theorem and seven
interval-sum examples. These committed changes are queued for the next useful
integration boundary; no uncommitted main files were used.

## Main integration through the fourteen-set closure

Merged main through `5bcb8c4`, including the fourteen-set closure and its
complement, the finite interval sums and the closed-ray sums. Shared space-group
and root-import lists retain both sets of additions; the content checks were
regenerated. The merged content has 244 spaces and 812 theorems, with 13,901 of
13,908 main grid cells Lean-verified and seven recorded open cells.

The refreshed `after-fourteen-set.json` inventory still has 370 verified full
patterns and 371 source-supported patterns, with 1,206 canonical candidates and
1,082 combined-source candidates. The new main spaces add no study patterns.
The merged library passes `lake build --wfail` (19,317 jobs), and content
validation, environment lint and all 37 focused content/inventory tests pass.
No uncommitted main files were imported.

## Metrizability of Hausdorff path images

`Wip/HausdorffPathImage.lean` now proves that a continuous surjection from a
compact second-countable space onto a Hausdorff space has second-countable
codomain. Take finite unions of a countable basis in the domain; complements
of the images of their complements form a countable basis in the codomain.
Compact fibres provide the finite subcovers needed for the basis property.
The argument is written directly in Lean, using the existing compactness and
basis APIs.

Consequently every path image in a Hausdorff space is second countable and
metrizable. Together with the previously checked compactness and local path
connectedness, this reduces the outstanding arc-extraction problem to compact
metrizable locally path-connected path images. The new declarations pass a
focused `--wfail` build, environment lint and standard-axiom audits. They do not yet prove arc
extraction or change the study counts.

The 370-witness numerical bundle has been regenerated under
`work/connectedness-separation-study/bundle-370`; its 370-witness module passes Lean, including row equalities, existence and
standard-axiom audits. The candidate-cover module is still undergoing checking,
and the final combined module has not yet been checked.

## Refreshed bounds and loop-erasure work

All three modules of `work/connectedness-separation-study/bundle-370` now pass
Lean: `AllWitnessRows`, `CandidateCoverage`, and `StudyClassification`.
The combined theorem proves **370 ≤ realisedRows.ncard ≤ 1,206** for spaces
in `Type 0`. The candidate-cover theorem applies to actual topological spaces;
the witnesses have checked row equalities and existence proofs, and the final
bounds and classifier-correctness theorems pass standard-axiom audits. The
manifest remains the generator's `generated-unchecked` record; the compilation
results, rather than that manifest status, establish this verification.

`Wip/PathLoopErasure.lean` starts the remaining path-to-arc argument. It defines
equality of images at gap endpoints, proves that deleting an interval between
equal images preserves that condition, and proves that a minimal closed domain
retaining both order endpoints has no domain point strictly between two points
with equal images. The whole densely ordered domain satisfies the gap condition.
The module passes its `--wfail` build, environment lint and standard-axiom
audits. These are auxiliary results only: existence of a minimal domain, construction
of the loop-erased continuous map, and injective reparametrisation remain to be
proved. No additional patterns or frontier exclusions are counted.

## Minimal closed domains for loop erasure

The compactness and Zorn steps are now formalised in `Wip/PathLoopErasure.lean`.
For a continuous map from a compact densely ordered linear order into a Hausdorff
space, descending intersections of closed domains preserve equality at gap
endpoints. Given a gap in the intersection, compactness supplies a member missing
a smaller closed interval. Greatest and least points on its two sides give gap
endpoints whose images lie in prescribed neighbourhoods of the limiting images.
Disjoint neighbourhoods rule out unequal limiting images.

Zorn's lemma therefore supplies a minimal closed domain containing both order
endpoints. The checked deletion lemma implies that two points of this domain
with the same image have no domain point strictly between them. The resulting
`exists_reduced_domain` theorem packages the domain and this property. Continuous
extension across its gaps and injective reparametrisation are still outstanding;
the Hausdorff path-to-arc theorem is not yet proved or counted. The focused
`--wfail` build, environment lint and standard-axiom audits all pass.

## Main integration through the original fourteen-set example

Merged main through `4757139`, adding the original fourteen-set real subset and
its complement. The merged content has 246 spaces, 812 theorems and seven recorded
open cells among 14,022 main grid cells. Regenerated checks, content validation,
the library's `--wfail` build (19,323 jobs) and all 37 focused content/inventory
tests pass. Environment lint also passes.

The refreshed `after-fourteen-original.json` inventory has 370 verified full
patterns (102 named) and 371 source-supported patterns (103 named). Thus the
new named example replaces an existing construction witness without increasing
full-pattern coverage. Candidate counts remain 1,206 and 1,082; the minimal
triple frontiers remain 188 and 159. The depth-one construction search evaluates
56,837 expressions and retains 7,738 witnesses, without reaching a fixed point.

## Continuous gap extension and interval fibres

`Wip/GapExtension.lean` proves the continuous extension step. The triples
consisting of two gap endpoints and a point between them form a closed subset
of a compact product. Projection onto the middle point is a continuous
surjection onto the interval, hence a quotient map. Overlapping spans have the
same endpoint image, so evaluation at the left endpoint descends continuously.
The resulting map agrees with the original map on the closed domain and stays
in its image.

For the reduced domain, equal values at two times force the extension to be
constant between those times. The theorem `path_with_interval_fibres` therefore
replaces any Hausdorff path by a path with the same endpoints and interval fibres,
without leaving the original image. This is not yet an injective path, so the
study frontier is unchanged. The focused `--wfail` build, environment lint and
standard-axiom audits pass for the new module and its final theorems.

A possible next reparametrisation route is to build a continuous nondecreasing
real function with exactly the same fibres, then invert its induced map on the
image. Running maxima of continuous real-valued functions are available via
Mathlib's `IsCompact.continuous_sSup`, applied to `min u t` on a fixed compact
interval. A positive weighted sum of a suitable countable separating family
might yield the required parameter. This route has not yet been formalised;
in particular, strict separation of distinct fibres still needs proof.

## Arc extraction and its connectedness consequences

`Wip/PathParameter.lean` completes the reparametrisation argument. Continuous
running maxima on a compact ordered domain are continuous, nondecreasing and
preserve constant intervals. On the compact second-countable Hausdorff path image,
a dense sequence of interval-valued continuous functions supplies countably many
running maxima. They separate distinct path fibres: a continuous function vanishing
on an initial image and equal to one at a later, distinct point can be approximated
uniformly within one quarter by a member of that sequence. A positive geometric
weighted sum is continuous and nondecreasing, and has exactly the path's fibres.

`Wip/PathToArc.lean` factors the path through this real parameter. The induced map
from the parameter range is continuous by the quotient property and injective by
the equality of fibres. Composing it with the real segment between endpoint
parameters gives an injective path inside the original image. The final theorem
`path_contains_injective` applies to any Hausdorff path with distinct endpoints.

The global and local consequences are also proved:
`arcConnectedSpace_of_t2_pathPreconnected` and
`locallyArcConnectedSpace_of_t2_locallyPathConnected`. The first allows the empty
space; the second uses open path components inside open neighbourhoods. Both new
modules pass focused `--wfail` builds and environment lint. The parameter theorem,
arc-extraction theorem and both consequences pass standard-axiom audits.

The five supporting modules remain under `Wip/`. Their promotion, canonical
records, separate exposition review and refreshed study inventory are next; no
numerical change is claimed before that integration. Main is still at `4757139`.

## Canonical arc integration

Promoted the five path-to-arc modules into `Theorems/`, with a general theorem
page and the global and local implications. A separate prose check compared the
statement, the compactness and quotient arguments, the separating family and the
reparametrisation against their declarations. It added an explicit statement that
the gap extension retains endpoints and stays inside the original image. The
prose lint required display mathematics to use the site's dollar delimiters.
Generated checks and content validation pass with 246 spaces and 815 theorems.

The refreshed `after-arcs.json` inventory has **1,087 canonical candidates**,
down from 1,206, and still 1,082 combined-source candidates. The two implications
exclude 119 full patterns and resolve ten minimal triples: path versus arc
connectedness, and their local counterparts, under each of Hausdorff, Urysohn,
functionally Hausdorff, metrizable and completely metrizable hypotheses.
The canonical minimal triple frontier is now **178**, while the source-supported
frontier remains **159**. There are still 370 verified full patterns and 371
source-supported full patterns. Only five source-theorem exclusions remain;
they concern scattered metrizable spaces and zero-dimensionality or complete
metrizability.

`bundle-arcs` has been generated with 370 witnesses and 1,087 candidates. Its
new numerical certificate is not yet checked; the previous combined Lean bound
remains 370–1,206 until that check succeeds. The clean `--wfail` build passes
(19,333 jobs), as do environment lint, generated-file freshness checks and the
strict site build (1,643 pages). The full Python run finished with 706 passes,
one optional clone-check skip and two failures: a prose fixture loaded before
the display-delimiter correction, and witness-only derivation expectations for
six family members. The new path-to-arc implication supplies shorter
witness-dependent proofs of seven negative separation/order/metrizability values;
the values themselves are unchanged. Those exact expectations were updated.
All 22 content-data tests pass on rerun, including both failed tests. Both new
numerical certificate modules are still undergoing Lean checking.

## Refreshed bounds and scattered metric spaces

All three modules in `bundle-arcs` now pass Lean, including the standard-axiom
checks on the combined classification theorem. The verified numerical bounds
are **370–1,087**. These replace the pending checks described above; they do not
classify the remaining 717 candidates.

`Wip/ScatteredMetricGDelta.lean` proves that every scattered subspace of a metric
space is a Gδ set, and consequently that every scattered metrizable space is
completely metrizable. The proof assigns each point a derivative stage at which
it is isolated. A sufficiently small ball contains only that point and points
of strictly smaller stage. For a subspace A of a metric space, take the union
of balls centred on A with radii bounded both by these isolating radii and by
1/(n+1). Their intersection is A: an extraneous point would yield a minimal
stage among centres whose isolating balls contain it, and sufficiently close
approximating centres would have strictly smaller stage. Applying this to the
image in a metric completion gives complete metrizability.

The module builds with `--wfail`. This result is not yet in canonical content;
the inventory counts above therefore remain unchanged. Zero-dimensionality of
scattered metrizable spaces remains to be formalized. Main is still at 4757139,
already integrated into this worktree.

## Scattered metrizability integrated

The complete-metrizability proof is now permanent in
`Theorems/ScatteredMetricGDelta.lean`. The new
`Theorems/ScatteredZeroDimensional.lean` proves zero-dimensionality as follows.
Group the well-founded isolating radii by the bounds 1/(n+1). Each resulting set
is uniformly separated, because two sufficiently close points would each precede
the other. Thus every subset of each set is closed. In a normal space with a
countable cover of this form, extend disjoint closed sets to disjoint closed
neighbourhoods successively covering each set of the cover. The unions of the
interiors are complementary open sets. Applying this separator construction to
a point and the complement of an open neighbourhood gives a clopen basis.

Five canonical theorem pages record the Gδ result, complete metrizability,
the closed discrete cover, the normal-space clopen separator, and
zero-dimensionality. A separate mathematical prose check compared their
statements and steps with the declarations, including the empty cases.

`after-scattered.json` now has **1,082 canonical candidates**, matching the
combined-source candidate count. **No full pattern is excluded only by source
theorems.** The canonical minimal triple frontier is **173**, down by five;
the source-supported frontier remains **159**. There are still **370 verified
full patterns**, 371 with source claims, and 712 candidates without verified
witnesses. The depth-one construction search was uncapped but did not reach a
fixed point (56,837 evaluations, 7,738 witnesses).

The clean `lake build --wfail` passes (19,337 jobs), as do environment lint,
content validation (246 spaces, 820 theorems, unchanged seven recorded open
cells), generator freshness and the strict site build (1,650 pages). The full
Python suite passes: 708 tests, with one optional local π-Base clone check skipped.
A refreshed `bundle-scattered` has been generated;
its candidate and witness modules are checking. Until the combined certificate
passes, the previous kernel-checked numerical bounds remain 370–1,087.
Main is still at 4757139, already integrated.

A promising next witness is the closed subspace of real ℓ² with coordinates
in {0} ∪ {2⁻ⁿ : n ∈ ℕ}. The existing Erdős clopen obstruction uses only finite
positive dyadic sequences and their bounded limits, so it suggests a proof
for this completely metrizable variant. This adaptation and all required grid
properties remain to be checked; no new witness is counted on this basis.

## Dyadic Erdős space

The scattered-space numerical bundle now passes in full: both component modules
and `StudyClassification.lean` compile, including the standard-axiom checks.
The kernel-checked numerical bounds are **370–1,082**. An initial combination
attempt before the witness module finished failed on its missing compiled import;
the combination was rerun successfully after both dependencies passed.

The proposed dyadic-coordinate Hilbert subspace has now been formalized and
integrated as `dyadic-erdos-space`. Its permitted coordinate set is the closed
set {0} ∪ {2⁻ⁿ : n ∈ ℕ}, so the Hilbert metric is complete. The inclusion into
Erdős space is isometric, giving second countability and total separation.
Binary sequences with geometrically decreasing coordinates give cardinality
continuum.

For the zero-dimensionality obstruction, assume a clopen neighbourhood of zero
lies in the unit ball. At each unused coordinate append the largest positive
dyadic value that keeps the finite sequence in the neighbourhood. The values
cannot equal 1, so doubling the chosen coordinate is still allowed but leaves
the neighbourhood. The bounded partial sums converge to a point in the space;
the doubled-coordinate sequences have the same limit, contradicting clopenness.
The Lean recursion explicitly keeps all future coordinates zero, so every
append satisfies the defining coordinate condition.

`SigmaCompactZeroDimensional.lean` proves that normal Hausdorff sigma-compact
totally disconnected spaces are zero-dimensional. Each compact set is
zero-dimensional and admits clopen separation of closed subsets. Use such a
separation to extend disjoint closed neighbourhoods while covering one compact
set at each stage; the limiting unions of interiors are complementary open
sets. This proves the dyadic space is not sigma-compact. Its six direct value
records settle all 57 main properties. A separate prose check verified the
coordinate set, inherited metric, binary encoding, greedy construction and
compact-cover argument against their formal statements and proofs.

The `after-dyadic.json` inventory has **371 verified patterns (103 named)** and
**372 with source claims (104 named)**, among the same **1,082 candidates**.
The new example settles three canonical minimal triples: complete metrizability
and failure of zero-dimensionality together with total path disconnectedness,
total disconnectedness, or total separation. The canonical frontier is **170**;
the source-supported frontier is **157**. No unresolved pairs or singletons
remain. The depth-one search was uncapped but did not reach a fixed point
(57,422 evaluations, 7,758 witnesses). There are 711 candidates without a
verified witness in this search; they are not asserted to be literature-open.

Content validation, generator freshness and the strict site build pass
(247 spaces, 821 theorems, 1,656 pages, no new open grid cells). The clean Lean
build passes with `--wfail` (19,345 jobs), environment lint passes, and the full
Python suite passes with 708 tests and one optional local π-Base clone check skipped.
`bundle-dyadic` has been generated and both component modules are checking;
the checked numerical certificate above remains the previous 370-witness one.
Main is clean and remains at 4757139, already integrated.

## Literature lead: scattered spaces and countable metacompactness

A targeted search found a relevant ZFC construction outside the pinned source
inventory. Carvalho, Inamdar and Rinot,
[Diamond on ladder systems and countably metacompact topological spaces](https://arxiv.org/html/2309.13367v2),
Theorem A and Corollary 4.5, construct regular Hausdorff ladder-system spaces
that fail countable metacompactness. Their defining topology has an isolated
lower layer and a discrete upper layer; this gives scatteredness directly
(an inference from the definition, not a quoted theorem). The ZFC existence
argument uses a diamond principle on high-cardinal ladder systems and Shelah's
revised GCH. Sections 1 and 4 were checked; the combinatorial proof has not yet
been audited or formalized. This is a concrete lead for the scattered/covering
frontier, not a verified witness or an added axiom.

Good's [Large Cardinals and Small Dowker Spaces](https://web.mat.bham.ac.uk/C.Good/research/pdfs/large.pdf),
Theorem 1, gives a scattered Dowker space under the hypothesis that no inner
model contains a measurable cardinal. Its conditional nature must be retained.
Neither source justifies treating the remaining scattered/countable-metacompact
combinations as literature-open merely because the current inventory lacks them.

## Verified dyadic bounds and ladder topology

All three modules of `bundle-dyadic` now pass, including the combined standard-axiom
checks. The verified numerical bounds are **371–1,082**.

`Wip/LadderSystemSpace.lean` begins the ladder-system formalization with a generic
filter-attachment topology: a discrete lower layer, with each upper point attached
along a filter on that layer. Every subset of the upper layer is closed and the
whole space is scattered. The main checked obstruction says that countable
metacompactness would give, for every natural-valued label g on upper points, a
natural-valued function f on lower points with f > g eventually along every
attaching filter. The proof applies the existing decreasing-closed-set criterion
to upper points whose labels are at least n. These lemmas build with `--wfail`,
and the obstruction passes the standard-axiom audit. This is a topological
reduction, not yet a witness: the requisite combinatorial system has not been
constructed or assumed.

Main through 4621621 is integrated, including the countable real box product,
its CH paracompactness proof and recorded ZFC questions. The refreshed study
inventory is unchanged: 371 verified patterns among 1,082 candidates, with
170 canonical and 157 source-supported minimal unresolved triples. The merged
content has 248 spaces and 823 theorems; 14 of its 14,136 main grid cells remain
explicitly unresolved. The clean Lean build passes (19,375 jobs), all 708 tests
pass (one optional source-clone test skips), both generators are fresh, and the
strict site builds 1,676 pages. No CH-dependent box-product fact is counted as
an unconditional study witness.

## Cocountable-fibre attachment

`Wip/CocountableFibreSpace.lean` now constructs a scattered T₁ space failing
countable metacompactness over any uncountable lower set B. Upper points are
functions B → ℕ. For each such function, choose an uncountable fibre and attach
its upper point along the cocountable filter restricted to that fibre. Every
countable subset of the whole space is closed. If the space were countably
metacompact, the previously proved eventual-domination criterion would produce
a function f dominating the chosen fibre labels. At the upper point indexed by
f itself, this is impossible: f is constant at that label on an uncountable
fibre. This proof uses no additional set-theoretic hypothesis.

The module builds with `--wfail` and its two principal proofs have only standard
axioms. This remains a work-in-progress example, not a counted full study row:
its remaining properties and canonical presentation still need to be checked.
No claim of novelty is made. Main remains at the already-integrated 4621621.

### Separation and study signature

The cocountable-fibre module now also proves failure of Hausdorff separation:
the upper points indexed by distinct constant functions both attach along the
cocountable filter, so their open neighbourhoods intersect. It also proves
anticompactness by the countably infinite subset obstruction to compactness.
The module builds with `--wfail`; all four principal declarations pass the
standard-axiom audit.

The canonical implication theory determines all 28 study values from T₁,
scatteredness, failure of T₂ and failure of countable metacompactness. In study
order the signature is `1100000000000000000110010000`. The previous inventory
has neither a verified nor a source-supported witness for this signature.
It covers three currently unresolved minimal triples: scattered and not
countably metacompact together with, respectively, T₁, total path disconnectedness,
and total disconnectedness. These are prospective inventory changes until the
space and its generated checks are integrated; the recorded 371 count remains
the canonical count. Eleven additional main-grid properties remain to be supplied
beyond the existing implications and anticompactness.

### Covering and local compactness of the fibre attachment

Four further obstructions are verified. The isolated lower singletons form an
uncountable disjoint open family, ruling out the countable chain condition.
A compact neighbourhood would be finite by anticompactness; in this T₁ space
that would make its point isolated. Weak local compactness would therefore
make the whole space discrete, contradicting the verified failure of T₂.
The basic open sets with the entire lower layer and one upper point form a
cover with no countable subcover. Finally, any real function supported on a
countable lower subset extends continuously by zero on the upper layer.
Taking unbounded natural-number values on a countably infinite lower subset
rules out pseudocompactness.

All these declarations build without warnings and pass standard-axiom audits.
Together with canonical implications, only five main-grid properties remain:
cardinality-at-most-2-to-c, cardinality-c, cardinality-less-than-c, extremal
disconnectedness and semiregularity. The cardinal comparisons will be supplied
for a concrete continuum-sized lower set. Main remains at 4621621.

### Full main-grid proof coverage for the fibre attachment

The remaining topology proofs now pass. Each attaching filter is nontrivial.
A lower trace belonging to a filter accumulates at its attached upper point;
this shows that the closure of every neighbourhood of the constant-zero point
is a neighbourhood of the constant-one point. The existing twin-point theorem
therefore rules out semiregularity. If the lower set splits into two uncountable
pieces, the image of either piece is open and accumulates at a constant-function
upper point, but its closure is not open: its lower trace is the original piece,
which is not cocountable. This rules out extremal disconnectedness.

`Wip/CocountableFibreProperties.lean` fixes the lower set to ℝ ⊕ ℝ. The two
summands provide the split. The two-layer underlying set has cardinality
𝔠 + ℵ₀^𝔠 = 2^𝔠, supplying all three cardinality comparisons. The space is
nonempty. Both modules build with `--wfail`; all principal declarations have
only propext, Classical.choice and Quot.sound as axioms. The canonical SAT
implication check finds the asserted values consistent and determines every
one of the 57 main properties. Canonical exposition, generated verification and
inventory integration remain; these proofs are still under Wip. Main remains
at 4621621.

## Cocountable fibre attachment: canonical integration

The exposition was written in staging and checked in a separate pass against
the definitions and proof declarations. The choice of an uncountable fibre,
the basic neighbourhoods, the decreasing-closed-set argument, the constant-function
separation obstruction, the unbounded real function and the cardinal arithmetic
all agree with the proofs. The staged check reports the space ready to promote.
It has been promoted as `cocountable-fibre-attachment`, with no source cross-id
or novelty claim. The generic topology now lives in `Theorems/FilterAttachment.lean`;
the two fibre modules now live under `Spaces/`.

The canonical content check passes with 249 spaces, 823 theorems and 14,193 main
grid cells: 14,179 Lean-status cells and 14 documented unknowns. The refreshed
uncapped depth-one study inventory has **372 verified patterns among 1,082
candidates** (104 named patterns), and 373 patterns when source claims are
included. Its canonical and source-supported minimal triple frontiers are
**167 and 154**, respectively; the three anticipated scattered/covering triples
have disappeared. The clean Lean build passes (19,381 jobs), lint passes, all 708 tests pass
(with the optional source-clone test skipped), both generators are fresh, and
the strict site builds 1,680 pages. The refreshed certificate components are
still checking; the previous checked numerical bounds remain 371–1,082 until
the new certificates pass.

## Checked fibre bounds and the next dispersion-point target

All three `bundle-fibre` modules pass, including the combined classification
and its axiom checks. The kernel-checked bounds are now **372–1,082**.

A primary-source lead is David S. Lipham,
[Dispersion points and rational curves](https://arxiv.org/abs/1904.04463),
Example 1: a completely metrizable connected set with a dispersion point.
Its construction and Claims 1–2 were inspected, together with the Gδ argument
at the end of Example 1. It uses repeated compact separators in a Cantor
product. None of this source's claims has been added as a verified witness.

A possible alternative can build on the existing dyadic Erdős space. The new
`Wip/CompleteErdosBoundedClopen.lean` proves that no clopen neighbourhood of zero
is bounded. It extends the earlier unit-ball proof: bounded partial sums converge,
so the chosen coordinate increments tend to zero. Eventually each increment is
smaller than the maximal allowed dyadic value; doubling then leaves the chosen
clopen set, while the resulting points converge to the same limit as the points
inside it. This contradicts closedness of the set and its complement. The module
builds with `--wfail`, and its theorem has only standard axioms.

The remaining proposed steps are to extend this obstruction to every nonempty
clopen set (using finite-coordinate approximation and tail embeddings), then
construct and verify a complete metrizable one-point extension whose new-point
neighbourhoods contain complements of bounded sets. Such an extension would be
connected if every nonempty clopen subset of the original space is unbounded.
These steps are a proof plan, not established claims about a new space. The
original space's total disconnectedness would then supply the dispersion-point
property. Main remains clean at the integrated 4621621.

## Every nonempty clopen dyadic Erdős set is unbounded

`Wip/CompleteErdosTruncation.lean` now proves the full bounded-clopen obstruction.
Finite-coordinate truncations are continuous, converge in Hilbert norm and have
norm at most the number of retained coordinates. Replacing a finite prefix by
that of a fixed point is continuous and changes the norm by at most two such
finite-prefix bounds. Given a nonempty open set, a truncation of one of its
points lies inside it. Pulling the set back along prefix replacement gives a
neighbourhood of zero. If the original clopen set were bounded, that pullback
would be bounded, contradicting `not_clopen_bounded_zero`.

The resulting `not_clopen_bounded` and `exists_norm_gt_of_isClopen` build with
`--wfail` and have only standard axioms. No new full study row is counted yet.

The next concrete construction to check is the following closed-image model in
Hilbert space times ℝ. For x in the dyadic Erdős space put
h(x) = 1 / (1 + ‖x‖) and F(x) = (h(x)^2 x, h(x)), then adjoin (0,0).
The intended proofs use ‖F(x)‖ = h(x) and the inverse (u,t) ↦ u/t^2 for t > 0.
The closure argument should follow from ‖u‖ = t - t^2: a limit with t = 0 is
(0,0), while a limit with t > 0 is recovered by the inverse and closedness of
the original Erdős space. A clopen subset avoiding the added point would pull
back to a bounded clopen subset, yielding connectedness. This is the next proof
plan; the closed-image model and its completeness are not yet formalized.
Main remains at 4621621.

## Complete metric dispersion-point construction

`Wip/NormInfinityEmbedding.lean` verifies the normalized graph model for any
real normed space. The map F(x) = (h(x)^2 x,h(x)), h(x) = (1+‖x‖)^(-1), is
continuous and injective; recovery is (u,t) ↦ (t^2)^(-1)u and is continuous at
nonzero height. The norm of F(x) equals h(x). For any closed set S, the set
F[S] ∪ {(0,0)} is closed. Its limits satisfy ‖u‖ = t - t^2; height-zero limits
are the origin and other limits recover points of S.

`Wip/CompleteErdosInfinity.lean` applies this construction to the dyadic Erdős
space. It is a complete metric space. A clopen set omitting the added origin
pulls back to a bounded clopen set of Erdős space (an origin neighbourhood
excludes all sufficiently large norms), hence is empty. Thus the extension is
connected. Recovery maps the punctured extension continuously and injectively
into the totally disconnected original space, proving that the origin is a
dispersion point. A continuous surjection from the disjoint sum of Erdős space
and a singleton proves separability; metrizability then gives second countability.
The inclusion of Erdős space and the second-countable Hausdorff cardinal bound
give cardinality continuum.

Both modules build with `--wfail`. The completeness, dispersion-point, closedness
and cardinality proofs pass the standard-axiom audit. Canonical implications
determine all 28 study properties, giving signature
`1111111111100000110100000111`. It covers 24 of the current canonical minimal
triples and 22 of the source-supported frontier triples. These remain prospective
counts until canonical integration. Nine main-grid cells remain: compactness,
countable compactness, limit-point compactness, sequential compactness,
pseudocompactness, weak local compactness, local relative compactness,
sigma-compactness and sigma-local compactness. The existing non-sigma-compactness
of dyadic Erdős space suggests a route via its punctured copy; the relevant
inheritance and inverse-map proofs are still to be supplied. Main remains at 4621621.

## Complete Erdős dispersion space: canonical integration

The new space now has all 57 main properties determined. Its failure of
sigma-compactness follows by covering its punctured subspace by the closed sets
whose distance from the dispersion point is at least 1/(n+1). If the full space
were sigma-compact, so would be that punctured subspace; continuous surjective
recovery would make the dyadic Erdős space sigma-compact, a contradiction.

The five supporting modules have moved from Wip to Spaces and Theorems, and
`complete-erdos-dispersion-space` is promoted to canonical content. The bounded
clopen obstruction is exposed as a result on the dyadic Erdős space page.
The clean library build and lint pass, as do generator freshness checks.
The initial site check exposed an unsupported explicit fragment in a prose link;
the link now targets the result record, as required by the site resolver.
The strict site build passes (1,686 pages), and all 708 Python tests pass,
with one optional source-clone check skipped. Content validation passes with
250 spaces and 14,236 Lean-verified cells; the fourteen documented open cells
are unchanged.

The refreshed inventory has 375 verified patterns among 1,082 candidates,
105 verified named patterns, and 143 canonical minimal unresolved triples.
The source-assisted inventory also has 375 patterns, with 106 named patterns
and 132 minimal unresolved triples. There are no unresolved singletons or pairs.
The one-level construction search is uncapped, with 59,201 evaluations and 7,778
witnesses; it is not a fixed-point search. Thus 707 candidate patterns still
lack a verified witness. The new space and its constructions add three full
patterns and settle 24 canonical triples and 22 source-supported triples.
A fresh 375–1,082 certificate bundle is generated and is being checked; the
previous 372–1,082 bundle remains the latest fully checked numerical certificate.
Main is unchanged at 4621621.

## Next witness: continuum power of the real line

`Wip/RealsContinuumPower.lean` now proves the coordinatewise natural-number
inclusion is a closed embedding, and consequently that the continuum real power
is not countably metacompact. It also proves separability: continuous functions
on the unit interval are dense in the full power, since any finite assignment
extends continuously by the finite-set extension theorem. Their separable
function-space topology maps continuously to the product topology.
The module builds without warnings. A scratch check also verifies the existing
instances for path connectedness, local path connectedness and complete
regularity. The full grid and canonical exposition remain to be prepared;
this space is not included in the inventory counts above.

## Updated certificate and real-power grid

All three modules of `bundle-infinity` now compile successfully, including the
standard-axiom assertions for the combined bounds and classifier. The checked
numerical bound is therefore 375–1,082; the generation manifest remains an input
manifest rather than a verification claim.

The continuum real-power module now additionally proves failure of normality,
first countability and weak local compactness by inheritance to the closed
natural-number power. Its cardinality is two to continuum, and evaluation at a
coordinate proves failure of pseudocompactness. All these proofs build without
warnings. Eleven property records and the exposition are prepared in staging.
The grid check settles 56 of 57 main properties: second category remains.
All 28 study properties are determined, but this witness is not yet counted in
the canonical inventory. The next proof obligation is the Baire property of the
arbitrary product of real lines. This needs a product argument, since the
uncountable product is not metrizable. The staged exposition has been checked
separately against the statements and proofs; source-relative links target
existing records. Main remains unchanged at 4621621.

## Baire property of arbitrary real powers

`Wip/ProductRealBaire.lean` proves that every product of real lines is Baire.
A nonempty open set contains a finite-coordinate cylinder whose restrictions
are compact sets with nonempty interior. Successively refine such cylinders
inside their open cores and the prescribed dense open sets. Cylinder inclusion
implies coordinatewise inclusion, by changing one coordinate of a point in the
smaller cylinder. At each coordinate ever restricted, the decreasing closed
restrictions have a compact tail and hence a common point; unrestricted
coordinates may be set to zero. Choosing these coordinates gives a point in
all cylinders and therefore in all prescribed dense open sets.

The theorem and its application to the continuum real power build with
`--wfail` and pass standard-axiom audits. The exposition was checked separately
against the coordinatewise compact-intersection proof. The staged space now
has all 57 main properties settled and its staging check reports ready to
promote. Main is still at 4621621.

The real-power space has now been promoted; the modules have moved to
`Theorems/ProductRealBaire.lean` and `Spaces/RealsContinuumPower.lean`.
Generated checks and root imports are updated. Content validation passes.
The clean library build, full Python suite, strict site build and refreshed
study inventory are running; canonical integration is not yet a verified
checkpoint, and the last recorded inventory counts above are unchanged.

## Real-power inventory and next implication

The refreshed inventory records 386 verified patterns among 1,082 candidates,
106 verified named patterns, and 131 canonical minimal unresolved triples.
Source-assisted counts are 386 patterns, 107 named patterns and 120 minimal
unresolved triples. There are no unresolved singletons or pairs. The search
uses one construction level without a node cap being reached, with 59,798
evaluations and 7,820 witnesses; it is not a fixed point. Thus 696 candidate
patterns still lack verified witnesses. The real power and its constructions
add eleven full patterns and settle twelve triples on either frontier.

The clean build passes (19,395 jobs), as do content validation, generator
freshness and the strict site build (1,689 pages). Lint found two missing
structure-field docstrings in the product Baire theorem; these are corrected
and the affected rebuild and lint pass. All 708 Python tests pass, with
one optional source-clone check skipped. The 386–1,082 certificate bundle is generated and its
candidate and witness modules are being checked. The last fully checked
numerical certificate remains 375–1,082.

A next implication target is that completely metrizable locally connected
spaces are locally path connected (and hence locally arc connected by the
existing Hausdorff theorem). Fremlin, *Spaces of finite length*,
[Lemma 3A, p. 454](https://www1.essex.ac.uk/maths/people/fremlin/n90l18.pdf),
states the Mazurkiewicz–Moore–Menger theorem for connected locally connected
G-delta subsets of complete metric spaces. Applying it to connected open
neighbourhoods gives the local version. This is checked literature evidence,
not a formalized implication. Adding that clause would refute five of the
current 1,082 candidates, none with a verified witness. Mathlib's
`IsPreconnected.transGen_of_iUnion` already supplies finite overlap chains
through open covers; the remaining work is a shrinking-chain path construction
and completeness argument. No canonical theorem has been added for it.
Main remains clean at 4621621.

## Main integration: Bernstein connected set

Main advanced to 161c648 with the completed Bernstein connected-set parcel.
It has been merged into the study checkout, retaining both sides of the
additive group, README and library-import conflicts. Generated checks were
regenerated. Content validation passes; the merged Lean build and inventory
refresh are running. This is useful study evidence: the space is locally
connected and metrizable but totally path disconnected. The prior verified
real-power integration is c238d98, with all integration gates passed; its
386-pattern numerical certificate is still being checked. The candidate counts
above are the pre-Bernstein inventory until the fresh run finishes.

## Bernstein inventory and small connected chains

The post-merge inventory has 393 verified full patterns among 1,082 candidates,
107 verified named patterns, and 128 canonical minimal unresolved triples.
Source-assisted counts are 393 patterns, 108 named patterns and 117 minimal
unresolved triples. No singleton or pair is unresolved. The uncapped one-level
search evaluates 60,401 constructions and retains 7,901 witnesses; it is not a
fixed point. There are 689 candidates without verified witnesses. Bernstein's
space and its constructions add seven full patterns and settle three triples.

The merged incremental build (19,413 jobs), lint, content validation, strict
site build (1,704 pages), and all 708 Python tests pass, with the optional
source-clone check skipped. A clean merged-library build remains to be run.
All three 386-pattern certificate modules now pass, including the combined
classification theorem and its standard-axiom assertions. The checked bound
is 386–1,082. A 393-pattern bundle is generated
separately and is not yet checked.

`Wip/LocallyConnectedPaths.lean` now proves that any two points in a connected
locally connected metric space are joined by a finite chain of small connected
open sets. Reachability by such chains is clopen: a small connected
neighbourhood of each point stays in its reachability class or its complement.
Connectedness makes the class the whole space. Applying the argument in an
open subspace gives chains staying inside a prescribed connected open set.
A separate relation lemma turns reflexive-transitive witnesses into explicit
finite sequences of vertices. All these lemmas build without warnings and
pass standard-axiom audits. They do not yet prove local path connectedness;
no new canonical implication is counted.

A possible continuation is to embed the complete metric space isometrically
as a closed subset of a Banach space, then refine polygonal paths using the
small connected chains. A binary concatenation tree can preserve the timing
of parent pieces while replacing each leaf by a finite subchain. Bounds on
the diameters of the connected sets should give uniform summable errors;
continuous-map completeness then supplies a continuous limit in the closed
embedded space. Starting with a connected neighbourhood whose closure lies
in the prescribed open set keeps the resulting path there. This is a proof
plan, not an established result. Main remains at 161c648.

## Banach embedding and controlled polygon refinement

The clean merged-library build passes (19,413 jobs), and its lint passes.
Together with the previous content, site, Python and generator checks, this
completes the verification of the Bernstein merge. The 393-pattern candidate
and witness certificate modules are now running; the latest fully checked
numerical bound remains 386–1,082.

Three new Wip modules implement the next part of the local-path argument.
`MetricBanachEmbedding.lean` embeds any metric space into bounded continuous
real-valued functions by x ↦ (z ↦ d(x,z) − d(o,z)). The triangle inequality
bounds these functions. Evaluation at one endpoint gives the reverse bound
on distances, proving isometry. Completeness of the original space makes its
image closed. No separability assumption is needed.

`ConnectedPolygon.lean` represents polygonal paths by finite binary
concatenation trees. Each leaf carries a connected open set containing its
endpoints. The realized path stays in any convex set containing all the
labelled sets' images. Concatenation preserves pointwise uniform error bounds.

`ConnectedPolygonRefinement.lean` turns the small connected chains into
polygons with arbitrarily small labels. A polygon whose labels have diameter
at most δ can be refined to any positive target diameter while preserving
all ambient-set containments and moving the path pointwise by at most 2δ.
Every point on a δ-small polygon is within δ of an embedded original-space
vertex in the specified ambient set. These modules build without warnings,
and the isometry, closed embedding, convex containment, refinement and
near-vertex results pass standard-axiom audits.

The remaining step is to choose successive refinements with diameters
(1/2)^n. Their continuous-map distances should be bounded by 2(1/2)^n, giving
a Cauchy sequence in the Banach space of continuous interval maps. The
near-vertex estimate should place its limit in the closed embedded space
and in the closure of the initial connected neighbourhood. Choosing that
closure inside the requested open set should finish local path connectedness.
These limiting and neighbourhood conclusions are still unproved, and no
canonical implication or new candidate refutation is counted. Main remains
unchanged at 161c648.

## Complete local path-connectedness proof

`Wip/ConnectedPolygonLimit.lean` now recursively refines polygons with label
diameters (1/2)^n. The continuous interval maps are Cauchy because successive
uniform distances are at most 2(1/2)^n. Their limit keeps the endpoints.
The near-vertex estimate puts every limit value in the closure of the
embedded original open set.

`Wip/CompleteLocallyConnected.lean` transfers the path through the closed
isometric embedding back into the original complete metric space. Given a
neighbourhood O of x, regularity supplies a closed neighbourhood inside O;
local connectedness supplies a connected open V inside that neighbourhood.
Paths from x to points of V lie in its closure, hence in O. Thus the path
component in O is a neighbourhood, proving local path connectedness.
The topological wrapper chooses a compatible complete metric for an arbitrary
completely metrizable space. All new limit, recovery and local-path theorems
build with `--wfail` and pass standard-axiom audits.

The implication is prepared under `staging/theory/complete-locally-connected/`.
Its exposition has been checked separately against the construction, including
the empty-space case, summable uniform bounds and closure containment.
The Fremlin citation is catalogued as checked provenance. Canonical promotion
and a refreshed inventory are next; the five expected candidate refutations
are not yet counted. All three modules of the 393-pattern certificate bundle
now pass, including the combined classifier and standard-axiom assertions.
The fully checked bound is 393–1,082. Main remains at 161c648.

## Local path-connectedness integration

The six proof modules now live under `Theorems/`, and the implication is canonical.
The refreshed inventory has 393 verified patterns among 1,077 candidates, with
126 canonical minimal unresolved triples and 115 source-assisted ones. Thus the
implication removes five candidate rows and two minimal triples. The clean Lean
build with `--wfail`, lint, content check, both generator checks and strict site
build pass. Python tests report 708 passed and one skipped (the optional upstream
π-Base clone check). The checked certificate remains 393–1,082 while the refreshed
393–1,077 bundle is compiled. Main remains at 161c648.

The next witness under investigation collapses a countably infinite closed
discrete subset containing the point of the complete Erdős dispersion space.
Existing quotient theorems provide perfect normality and non-first-countability
once their hypotheses are supplied. The new Wip lemma proves that every
noncompact Lindelöf T₁ space has a countably infinite closed discrete subset
containing any prescribed point. It compiles without warnings. The proposed
quotient and its study properties are not yet proved or counted.

## Collapsed Erdős dispersion space: core construction

The refreshed local-path certificate now passes all three Lean modules, including
the combined classifier and its standard-axiom assertions. The fully checked
numerical bound is **393–1,077**.

Three Wip modules provide the next witness. `ClosedDiscreteSubset` obtains a
countably infinite closed discrete subset containing a prescribed point of any
noncompact Lindelöf T₁ space, and proves that discrete subsets of perfect spaces
have empty interior. `CollapseDispersion` proves that the quotient map restricted
to the complement of a closed collapsed set is an open embedding. Its range is
the complement of the collapsed point. Consequently, collapsing a closed set
containing a dispersion point preserves the dispersion property.

`CollapsedErdosInfinity` applies these lemmas to the complete Erdős dispersion
space. It proves connectedness, perfect normality, paracompactness, separability,
the Baire property and the existence of a dispersion point. The closed discrete
collapse theorem proves failure of first countability, hence nonmetrizability.
All three modules build with `--wfail`. This witness is not yet canonical or
counted: remaining grid properties, exposition and integration are outstanding.
Main remains unchanged at 161c648.

## Collapsed Erdős space: all properties prepared

The quotient is now proved non-σ-compact and of cardinality continuum. If the
quotient were σ-compact, perfect normality would make its puncture a countable
union of closed σ-compact sets. The open embedding identifies this with the
complement of the countable collapsed set, forcing the original space to be
σ-compact. Cardinality follows because removing countably many points from a
continuum-sized set preserves its size and the quotient is injective there.
The updated module builds with `--wfail`; all construction and obstruction
lemmas pass standard-axiom audits.

The space and its proofs are staged under `collapsed-erdos-dispersion-space`.
All 57 main properties are settled by the asserted values and existing theory.
The staging check reports ready to promote. The prose has been checked in a
separate pass against the formal declarations and their hypotheses. The scratch
content generator correctly rejects Wip module references; moving the three
modules to their permanent locations precedes the generated Lean check.
The space remains uncounted until canonical integration. Main is still 161c648.

## Collapsed Erdős inventory and the next metric triple

The canonical inventory after promotion has 394 verified patterns among 1,077
candidates (108 named patterns); source-assisted coverage is also 394, with 109
named patterns. The one-level construction search is uncapped, evaluates 61,006
constructions and retains 7,961 witnesses. Canonical minimal unresolved triples
fall from 126 to 124; source-assisted triples fall from 115 to 113. The two
settled triples are functional Hausdorffness with biconnectedness and
nonmetrizability, and functional Hausdorffness with a dispersion point and
nonmetrizability. Integration checks are in progress; the new certificate bundle
has not yet been checked.

A remaining metric triple asks for a completely metrizable, totally disconnected
space that is not totally separated. Engelking's
[*Dimension Theory* (1978)](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/engelking.pdf),
Example 1.4.7 and Problem 1.4.B(b), provides a concrete lead. His terminology
uses “hereditarily disconnected” for our totally disconnected and “totally
disconnected” for our totally separated. Example 1.4.7 adjoins a point to a planar
embedding of an Erdős-type space; Problem 1.4.B(b) describes a completely
metrizable modification. These passages were checked, but this construction is
not yet formalized or counted. Problem 1.4.D offers another route from failure
of zero-dimensionality. A compatible construction from the existing dyadic
Erdős infrastructure remains to be worked out.

## Collapsed Erdős integration verification

All integration gates pass: clean `lake build --wfail`, `lake lint`, content
validation, both generator freshness checks, strict site build and the full
Python suite (708 passed, one skipped for the optional upstream π-Base clone).
The three modules and space pages are canonical. The generated content check
verifies the asserted values and complete derived row. The refreshed 394-pattern
numerical certificate is still running, so the checked numerical bound remains
393–1,077 until all three certificate modules finish. Main is still 161c648.

## Norm-graph infrastructure for the next metric witness

`Wip/HilbertNormGraph.lean` proves that coordinatewise convergence in real
ℓ², together with convergence of norms, implies convergence in the Hilbert
metric. Finite-coordinate truncations first establish convergence of the inner
product with the proposed limit; the norm-square identity then gives strong
convergence. Consequently the map taking a vector to its coordinate sequence
and norm is a topological embedding into the product of the coordinate space
and the real line. The module builds with `--wfail` and its key declarations
pass standard-axiom audits.

`Wip/FiniteFibreDisconnected.lean` proves that a continuous map with finite
fibres from a T₁ space into a totally disconnected space forces the domain to
be totally disconnected. The planned application adjoins one point to the
norm graph of dyadic Erdős space. The graph embedding is established, but the
adjoined-point construction, its failure of total separation and complete
metrizability are not yet formalized or counted. One route to the last step is
to prove that a completely metrizable embedded subspace of a metric space is
a G-delta set, then use stability under adjoining a singleton. No such converse
to Mathlib's G-delta completeness theorem was found in the pinned library.

The 394-pattern candidate and witness certificates now pass. The combined
classifier is running; the previous checked bound remains 393–1,077 meanwhile.

## Refreshed certificate and reused completeness theorem

The combined classifier for the collapsed Erdős bundle now passes, including
its standard-axiom assertions. The fully checked numerical bound is 394–1,077.
The completeness theorem needed for the next norm-graph extension already
exists in the project as `Theorems/CompletelyMetrizableUnion.lean`, including
`isGδ_range_of_isEmbedding`. The earlier search only checked Mathlib; no new
proof of that converse is needed. Main remains at 161c648.

## Completely metrizable disconnected norm-graph extension

`Wip/ErdosNormExtension.lean` now constructs the dyadic Erdős norm graph
inside `(ℕ → ℝ) × ℝ`, with the point having zero coordinates and height one
adjoined. It proves second countability, complete metrizability, total
disconnectedness, failure of total separation and cardinality continuum.
The module builds with `--wfail`; the key declarations and the complete-metric
and total-disconnectedness instances pass the separate audit.

Complete metrizability follows from the established graph embedding and the
existing theorem that a completely metrizable embedded subspace is G-delta.
Adjoining a singleton preserves the G-delta property. Coordinate projection
lands in a product of countable dyadic subspaces of the real line and has finite
fibres, so the finite-fibre lemma gives total disconnectedness.

For nonseparation, a clopen set containing the added point has an ambient open
extension. A clopen coordinate neighbourhood of zero has its height-one section
inside this extension. Its original graph points of norm below one that avoid
the clopen set form a bounded clopen subset of dyadic Erdős space. If the
original zero point were omitted, that subset would contain zero, contradicting
the proved bounded-clopen obstruction. Thus the original zero and the added
point cannot be separated by a clopen set.

This is a proved witness for the remaining completely-metrizable / totally-
disconnected / not-totally-separated triple, but its pages and full-grid
integration are not prepared yet and it remains outside the inventory.
Main is unchanged at 161c648.

## Norm-graph extension prepared for integration

The pages for `erdos-norm-extension` are staged. Five asserted values—complete
metrizability, second countability, total disconnectedness, failure of total
separation and cardinality continuum—settle all 57 main properties through the
existing theory. A separate prose review checked the definition, graph-embedding
argument, G-delta completeness proof, finite-fibre argument and bounded-clopen
contradiction against their formal declarations. The checked Engelking source
is catalogued, with the difference from its planar presentation explicit.
Canonical promotion and refreshed inventory remain next. Main remains 161c648.

## Norm-graph extension integrated

The three proof modules and the space pages are canonical. All integration gates
pass: clean `lake build --wfail`, lint, content check, both generator freshness
checks, strict site build and the full Python suite (708 passed, one skipped for
the optional upstream π-Base clone). The inventory has 395 verified patterns
among 1,077 candidates, with 123 canonical and 112 source-assisted minimal
unresolved triples. Named-pattern counts are 109 canonical and 110 source-assisted.
The uncapped one-level search evaluates 61,612 constructions and retains 7,964
witnesses. The metric total-disconnectedness/nonseparation triple is settled.
The refreshed 395-pattern certificate is being checked; the previous checked
numerical bound remains 394–1,077. Main remains at 161c648.

## Dense-open refinements for the next dispersion example

`Wip/DenseOpenRefinement.lean` proves that adjoining a dense set as an open set
creates no new clopen subsets and preserves connectedness. A refined open
neighbourhood contains the trace on the dense set of an original open
neighbourhood. Applying this at points in complementary refined clopen sets,
density prevents the original neighbourhoods from intersecting. Thus those
clopen sets were already open in the original topology. The module builds with
`--wfail` and both main theorems pass standard-axiom audits.

The planned next application makes the complement of a convergent sequence
open in the complete Erdős dispersion space. Connectedness would follow from
this lemma; away from the sequence's limit, the topology should be unchanged.
Together with the existing open-refinement metacompactness theorem, this is a
promising route to a functionally Hausdorff dispersion-point space that is not
regular. The sequence, nonregularity and preservation of the punctured topology
are still unproved for that construction; it is not counted.

## Dense-open refinement obstruction verified

The generic refinement module now also gives exact neighbourhood formulas and
proves nonregularity whenever the adjoined dense open set contains an old
boundary point. Every original open neighbourhood lies in the refined closure
of its trace on the dense set. A refined closed neighbourhood contained in the
new open set would therefore contain an original neighbourhood, contradicting
the boundary condition. The targeted warning-free build and separate standard-
axiom audits pass. The particular convergent sequence and dispersion-space
application remain to be constructed.

## Novak integration and refreshed numerical certificate

Main through `88beb94b` is merged, including the Novak construction and its
explicitly conditional CH nonnormality theorem. Merge conflicts in imports,
module documentation and bibliography were resolved by retaining both sets of
additions; generated checks were regenerated from the combined content.
The merged incremental warning-free build and content check pass.

The refreshed norm-graph certificate has passed candidate coverage, all witness
rows and the combined classification theorem in Lean. The checked numerical
bound is now **395–1,077**. Re-enumeration after Novak leaves these counts
unchanged, with 123 canonical and 112 source-assisted minimal unresolved triples.
The uncapped depth-one construction search evaluates 62,221 constructions and
retains 8,010 witnesses. The CH theorem is not used as an unconditional ZFC fact.

## Convergent refinement set verified

`Wip/RefinementSequence.lean` proves that in a first-countable perfect Hausdorff
Baire space, each point is approached by a countable set omitting that point,
with dense complement and closed union with the limit point. Sequential closure
supplies the sequence; compactness of a convergent sequence gives closedness;
the Baire theorem applied to the complements of its singleton terms gives
density. The targeted warning-free build and separate standard-axiom audit pass.
This supplies the proposed refinement set; the actual refined dispersion-space
type and its full property profile remain to be verified.

## Paused handoff and nonregular refinement checkpoint

The owner requested wrapping up the current work, committing a plan and merging
into main. The handoff is `plans/connectedness-separation-study.md`.
`Wip/RefinedErdosInfinity.lean` now constructs the refinement and proves functional
Hausdorffness, connectedness, second countability, existence of a dispersion
point, metacompactness, cardinality continuum, nonregularity and failure of sigma
compactness. The generic refinement module now also proves equality of the
induced topology on the adjoined set and the metacompactness transfer.
Targeted builds are warning-free and a separate audit checks the key declarations
and instances. These proofs remain outside the canonical content and inventory.
Baire and the remaining full-grid values, prose and promotion are left in the plan.
The Novak integration's Python suite finished with 708 passed and one optional
upstream-clone check skipped; build, lint, content and strict site checks passed.
The final merge checkpoint passes a fresh clean `lake build --wfail`, explicit
Wip builds and proof audit, `lake lint`, content validation, both generator
freshness checks, strict site build and pytest (708 passed, one optional clone
check skipped). Main through its paused book-space handoff is included.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
