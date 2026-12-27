# Remaining book spaces: integration record

Historical execution record. Current scope, ownership and scheduling are in the
[unified plan](../../plans/unified-completion.md); earlier pause/worktree restrictions and counts below
belong to their recorded checkpoints. Promoted staging/Wip copies have been removed;
use canonical implementations and the [integration review](../unified-integration/review.md).

Status: active, 1 December 2026. The owner requested importing and integrating
all remaining missing spaces from the second edition of *Counterexamples in
Topology*. The broader π-Base-only queue is outside this goal.

## Baseline and requirements

The starting checkpoint is `10c1e89`, with 231 canonical spaces and all 57
canonical chart properties representing the book’s 61 columns. Fresh content
validation reports 13,160 verified cells and seven documented open cells.
The missing named book examples are 109, 112, 124, 130, 131, 133, 142 and 143.
Book Example 32 additionally requires its collection members to be accounted
for individually; the construction audits remain part of the completion check.

Each space requires its actual source construction, complete chart coverage,
Lean proofs, independently checked mathematical exposition, source comparison,
generated checks, and the repository’s full build, lint, Python and site checks.
Known results awaiting formalisation must not be relabelled open mathematics.
The current worktree starts detached; retain checkpoint commits here and reconcile
with main before publishing, without overwriting another checkout’s work.

## Tangora, Example 133

The preserved handoff records a completed independent source, Lean and prose
review. The integration pass separately read all three modules and all staged
pages, and compared the definition with the second-edition text, pp. 150–151.
The dyadic, nondyadic rational and irrational classes match that example.
The connectedness argument and the two closed totally disconnected complements
match the statements exposed by the Lean declarations.

The modules have moved from Wip to Spaces; the content row, library imports,
module index and space group are integrated, and the generated checks regenerated.
Missing public theorem documentation was supplied. Content validation passes:
232 spaces, 13,224 cells, 13,217 verified, seven documented open, and the same
76 pinned source differences. Checkpoint validation passed: the own-library
build from an initially empty build directory (19,243 jobs), environment lint,
both generator checks, content validation, 664 Python tests (one optional
local π-Base clone check skipped), and the strict 1,554-page site build.
An overlapping lint-triggered build caused an output-file race in the unchanged
S5 study; the subsequent build and lint both passed. Run build and lint serially
at future checkpoints. Checkpoint `90ddbd9` was pushed to main; Checks
46673142503 and Pages 46673142579 both passed.

## Bing and Michael, Examples 142–143

Both exact source constructions are integrated locally. The initial five modules
were reviewed independently of the new work, including the bounded finite
specification induction, complete normality, countable paracompactness, and
Michael’s point-finite refinement. The integration adds exact cardinalities,
first-countability obstructions, closed discrete continuum subsets, failures of
the countable chain condition and full T4, and two parity colours witnessing
failure of extremal disconnectedness. The closed Michael subspace supplies the
full space’s weak local compactness obstruction.

The mathematical exposition was written and then checked in a separate pass
against the declarations and definitions. Finite-coordinate compatibility has a
general theorem page and a result page for the assigned cylinders. Redundant
T1 assertions and Michael’s derived failure of paracompactness were removed.
The real generator was run on a scratch content copy, using a temporary import
module outside Wip. Its compiled check exposed a missing scattered-subspace
instance; this was supplied, and the complete generated check passed. Temporary
check modules were removed before integration.

Two source differences were checked against the printed charts on pp. 202–203:
Michael’s space is perfectly normal and has cardinality exactly two to the
continuum. For perfect normality, the principal set and each bounded finite
support stratum are closed discrete, giving every subset as an F-sigma and hence
a G-delta. The pinned pi-Base negative assertion cites the printed chart.
Source assertions remain unchanged; errata and two difference records were added.

The audit also found that the canonical perfect-normality property pointed to
the book’s uncharted perfectly-T4 definition. It now compares with the charted
T1 conjunction. The two crosswalks express that same conjunction explicitly;
this changes no mathematical definition or source assertion. Content validation
reports no additional disagreements on earlier rows.

Current content: 234 spaces, 786 theorems, 13,338 main cells: 6,467 true, 6,797
false, 67 independent, and seven explained open. All 114 new cells are verified
by their direct proofs or derivations. There are 78 pinned source differences.
The own-library build from an initially empty build directory passed with
warnings treated as errors (19,261 jobs), followed serially by environment lint.
Both generator checks, content validation, pi-Base validation and the strict
1,566-page site build passed. The crosswalk check exposed two proof-term
adaptations needed for the explicit T1 conjunction; both were repaired in the
YAML and regenerated. The Python crosswalk validator also required the mapping
relation to be labelled `conjunction`; its targeted regression passed. The full
Python rerun passed: 664 tests, with only the optional local pi-Base clone
check skipped. Checkpoint `0f7e9a0` is pushed to main. Pages run 46680491876
passed; Checks run 46680492610 also passed.

## Example 32: fourteen-set theorem and finite sums

The independent review read the five modules in full, checked the reachable-word
induction and the membership patterns, and compared all seven identification
statements with their exact homeomorphisms. A prose pass removed irrelevant
interval cases from three proofs; a separate mathematical pass checked the
revised text. All four endpoint modules compiled with warnings treated as errors.
The general word theorem is now under Theorems and the four example-specific
modules under Spaces. Imports in the remaining Wip modules were updated.

Four spaces and the fourteen-set theorem are integrated locally, together with
seven result pages. Content validation reports 238 spaces, 787 theorems,
13,566 cells, 13,559 verified and the same seven explained open; source pins
remain at 78. Checkpoint validation passed: clean 19,271-job build with
warnings treated as errors, serial environment lint, both generator checks,
content validation, 664 Python tests (one optional clone check skipped), and
the strict 1,576-page site build. Both unfinished modules affected by import
changes also compile with warnings treated as errors. The itemised audit lists
the remaining embedded subsets, and does not claim Example 32 complete.
Checkpoint `4038406` is pushed; Checks 46682518879 and Pages 46682518988 both passed.

## Example 32: three closed-ray sums

The three exact closed-ray identifications were reviewed against their set
formulas and inverse maps. A new property module proves metrizability,
sigma-local compactness, failure of compactness and connectedness, local arc
connectedness, existence of a nonconstant path, and continuum cardinality of
the basic mixed sum. The other two spaces are sums with a closed interval or
a point; all their properties follow from the existing sum theorems. A redundant
second-countability assertion was removed.

The prose was written and checked separately against the declarations, including
the isolated point at 3 and the ordering of the final two summands. All three
rows passed the real content generator on a scratch copy, and the complete
scratch Lean check compiled with warnings treated as errors. The temporary
module was removed. The three spaces and two modules are integrated locally;
checkpoint validation passed: clean 19,275-job build with warnings treated as
errors, serial environment lint, both generator checks, content validation,
664 Python tests (one optional clone check skipped), and the strict 1,581-page
site build. Checkpoint `5450ddb` is pushed; Checks 46684491929 and Pages
46684492038 both passed.

## Example 32: the closure and its complement

The compact closure has passed independent review of its definition, clopen
harmonic-sequence decomposition, and six property proofs. Its staged row was
checked with the real generator on a scratch content copy; the complete Lean
check compiled with warnings treated as errors. The temporary check module was
removed and the space integrated.

The complement of the closure is now explicitly homeomorphic to the existing
real-line-times-naturals space. The proof enumerates the reciprocal gaps and six
outer intervals, proves exact coverage and pairwise disjointness, identifies
each component with the real line, and combines the component maps into a
homeomorphism. A separate review checked the least-index gap argument, all six
outer endpoints, the disjointness inequalities, the discrete sum/product map,
and the final coordinate swap. Its prose was written and then checked against
each declaration. The module compiled with warnings treated as errors before
integration; its result page is attached to the existing space, which now also
carries book cross-ID 32.

The local inventory is 242 spaces, 13,794 cells, 13,787 verified, and the same
seven explained open. No new source disagreements arise. Checkpoint validation
passed: clean 19,279-job build with warnings treated as errors, serial environment
lint, both generator checks, content validation, 664 Python tests (one optional
clone check skipped), and the strict 1,584-page site build. Only the original A
and its complement remain to be integrated among the fourteen embedded subsets.
Checkpoint `5bcb8c4` is pushed; Pages 46687651861 passed. Checks 46687652193
passed its Python job but failed downloading a Mathlib cache artifact (HTTP 502
and retry timeout), before our Lean build. The retry passed.

## Next parcel: original subset and complement

The two final members of the fourteen-set collection now have complete staged
rows: `fourteen-set-original` and `fourteen-set-complement`. Their staging checks
pass on all 57 properties. `Wip/ClosureComplementOriginal.lean` embeds the open
rational interval (7,8) into the original subset and proves it is not Baire and
not locally connected. The point 9/2 is isolated, giving second category despite
failure of the Baire property. The earlier `ClosureComplementChart` supplies
sigma-compactness, the interval paths, disconnectedness and cardinalities.

The complement is not sigma-compact: otherwise its compact real subsets would
make A a G-delta, hence completely metrizable and Baire, a contradiction. The new
`Wip/ClosureComplementComplement.lean` proves its failure of local connectedness
at zero. Midpoints of reciprocal gaps converge to zero, but a connected subset
containing zero and any positive point would contain a missing reciprocal.
Both new modules compile with warnings treated as errors (endpoint 4,776 jobs).
Independent mathematical/prose review passed. The complete scratch generated
check compiled with warnings treated as errors (19,242 jobs). The three modules
are now under `Spaces/`, and both rows are integrated locally. Full checkpoint
validation passed: clean 19,285-job Lean build with warnings treated as errors,
serial lint, 664 Python tests (one optional clone check skipped), both generator
checks, content validation and the strict 1,589-page site build. The inventory is
244 spaces, 13,908 cells, 13,901 verified and seven explained open. Checkpoint
`4757139` is pushed; Pages 46691067508 and Checks 46691067759 both passed.

## Countable box product: construction and first properties

`Wip/BoxRealPower.lean` defines a separate carrier for real sequences with the
box topology and proves that arbitrary products of open real sets form a basis.
It proves continuous coordinate projections and coordinate lines, disconnectedness
via the clopen set of bounded sequences, continuum cardinality, submetrizability,
failure of pseudocompactness, and a nonconstant path. The sequences x_r(n)=nr
form a closed discrete continuum-sized subset; their radius-one boxes are pairwise
disjoint, proving failure of the countable chain condition. The module compiled
with warnings treated as errors (4,378 jobs).

Seven staged facts settle 35 of 57 main properties. Independent mathematical and
prose review checked the exact box basis, both sides of the bounded-sequence
separation, the growth-rate inequality and the closed discrete witness. No row
has been published yet. The main remaining proof packages are complete regularity,
the sequential/first-countability obstruction, local connectedness and local
compactness obstructions, and the Baire property. Normality and the various
covering properties require a careful source/conditional/open-question audit;
the source predictions alone are not proofs. The scratch generated check passed
with warnings treated as errors (19,244 jobs), checking all seven declared facts
and the nonemptiness witness. Its temporary modules were removed.

## Box product: separation and local obstructions

`Wip/BoxRealGroup.lean` transports coordinatewise addition to the wrapped carrier,
proves addition and negation continuous, and obtains complete regularity from
the compatible topological-group uniformity. `Wip/BoxRealObstructions.lean`
proves failure of first countability by a coordinatewise diagonal box, failure
of local connectedness by rescaling a point in a proposed open component to an
unbounded sequence, and failure of weak local compactness. The last uses the
new general theorem in `Wip/LocallyCompactCompression.lean`: a weakly locally
compact space continuously injecting into a first-countable Hausdorff space
is first countable. Its compact neighbourhoods inherit the image topology,
so their countable neighbourhood bases give ambient countable bases.

The endpoint compiled with warnings treated as errors (4,388 jobs). Independent
review checked the group operations, the local-basis diagonal, the rescaled
clopen separation, and the compact-neighbourhood argument. Four new staged
facts bring coverage to 47 of 57 main properties, without source disagreements.
The general theorem has its own staged page, linked from the local-compactness
proof. The real generator on a scratch copy checked all eleven facts and the
general theorem; its check compiled warning-free (19,250 jobs). Temporary check
modules were removed.

The ten remaining properties are completely normal, perfectly normal,
second category, normal, paracompact, fully normal, fully T4, metacompact,
countably paracompact, and countably metacompact. The Baire proof should supply
second category; complete normality needs the actual source obstruction.
Normality and covering properties still need the conditional/open-question audit.

## Box product: Baire property

`Wip/BoxRealBaire.lean` proves the Baire property by nested closed boxes. Every
nonempty box-open set contains a product of nondegenerate bounded closed intervals
with nonempty open part. Given dense open sets G_n, the next closed box lies in
G_n and the preceding open box. In the ordinary product topology these closed
boxes are nested nonempty compact sets, so their intersection supplies the
required point. No claim of compactness in the box topology is used.

The module compiled with warnings treated as errors (4,390 jobs). Independent
review checked the two topologies separately, the closed-box refinement, and
the recursion's index shift. The Baire fact is staged and gives second category,
bringing the main-property coverage to 48 of 57, without source disagreements.
The expanded scratch generated check passed with warnings treated as errors
(19,252 jobs); its temporary modules were removed.

`Wip/BoxRealSplit.lean` also proves an explicit homeomorphism from the box
product to the ordinary product of its first real coordinate and its remaining
box-product tail. The preimages of basic boxes are computed exactly in both
directions. The module compiled warning-free (4,392 jobs), and independent
review checked the coordinate indexing and both inverse identities. This is
preparatory work for the nonnormal-subspace argument, not that argument itself.

For complete normality, the second edition's Appendix note 109, pp. 224–225,
was checked directly (including the page image). It identifies the nonnormal
subspace as the irrationals times the countable box power of the convergent
reciprocal sequence with its limit, and cites van Douwen's 1975 paper. The
publisher landing page confirms DOI 10.4064/fm-88-2-127-132, but its download
returned an access error. The nonnormality proof has not yet been read there or
formalized, and is not treated as an open mathematical question merely because
it remains unformalized. Normality of the full real box product and the covering
properties remain a separate conditional/open-question audit.

## Box product: the complete-normality obstruction

The original van Douwen paper was successfully downloaded from the public archive
with the local client, and Section 2, pp. 128–129, was read directly from the page
images. Its shorter corollary uses Katětov's theorem after a finite-prefix
argument showing that the all-nonzero points of the convergent-sequence box
product are not F-sigma. This avoids needing the separate nonnormal-product
example for the hereditary-normality conclusion.

`Wip/BoxRealPerfectNormal.lean` adapts that finite-prefix argument directly to
strictly positive real sequences. The diagonal state contains a finite-prefix
point with a zero tail inside an open block. Each step makes one more coordinate
positive and takes a smaller closed block avoiding the next closed set in a
proposed countable cover. The blocks are nested and compact in the ordinary
product topology. A common point is positive in every coordinate but lies in
none of the covering closed sets. The stronger block-refinement lemma was added
to `Wip/BoxRealBaire.lean`, preserving its Baire proof.

Consequently the box product is not perfectly normal. Splitting off one real
coordinate and applying the existing Katětov theorem to the reciprocal sequence
in the real factor proves failure of complete normality. The endpoint compiled
with warnings treated as errors (4,552 jobs). The complete-normality fact and
two supporting results are staged. The main row now resolves 50 of 57 properties,
with no source disagreements. The seven remaining properties are normal,
paracompact, fully normal, fully T4, metacompact, countably paracompact and
countably metacompact; their conditional and open status still needs auditing.

The checked paper is now in the bibliography. Source and data-integrity tests
passed (27 tests). Independent review checked the diagonal state invariant,
the compactness topology, the index shift, the open-set obstruction to perfect
normality, and the coordinate swap before Katětov. The expanded generated
scratch check passed warning-free (19,256 jobs); temporary check modules were
removed.

## The specific nonnormal subspace

The separate example cited in Appendix note 109 is now
[proved directly](../deferred-proofs/box-normality.md). The embedding
uses the whole subspace of irrationals in the first coordinate and the
prescribed reciprocal sequence with its limit in each of the remaining
coordinates. The closed projection argument gives further restrictions
on products with completely metrizable spaces.

## Box product: eventual-equality quotient

`Wip/BoxRealNabla.lean` defines eventual equality of real sequences and the
quotient of the box topology by this equivalence relation. It proves each
equivalence class closed, hence the quotient T1. A diagonal open box proves
that countable intersections of finite-change-invariant open sets are open:
coordinate n imposes the restrictions from the first n+1 neighbourhoods, and
membership in each original neighbourhood follows after changing a finite
prefix. Consequently countable intersections of open sets in the quotient are
open, and every enumerated subset is closed.

The endpoint build passed with warnings treated as errors. A separate review
checked the prefix cutoff, the direction of finite-change invariance, the
closed-class neighbourhood and the quotient topology. These are preliminary
lemmas; neither paracompactness under CH nor another chart entry is claimed.
Coverage remains 50 of 57 properties.

The research route is motivated by the checked discussion in Judith Roitman
and Scott Williams, *Paracompactness, normality, and related properties of
topologies on infinite products* (2015), DOI 10.1016/j.topol.2015.09.031,
Sections 1.3–1.4. It states the CH theorem for locally compact sigma-compact
metric factors and describes a quotient-based proof for compact metric factors.
Transferring an appropriate refinement back to the real box product, including
the locally compact rather than compact factors, remains to be proved. The
survey's 2015 open-status statements do not by themselves establish present-day
status for all seven outstanding properties.

## Box product: clopen quotient refinements under CH

`Wip/BoxRealEventualBoxes.lean` defines coordinate membership from some index
onwards. Such sets are invariant under finite changes; open coordinate sets
give open eventual boxes, and closed coordinate sets give closed eventual
boxes. The latter proof uses an open box preserving every coordinate at which
the given point misses the closed set, so infinitely many failures persist.
Closed interval boxes inside a saturated open neighbourhood then prove the
nabla quotient regular. Nested closed neighbourhoods, together with the earlier
countable-intersection lemma, give a clopen neighbourhood basis.

`Wip/BoxRealNablaCH.lean` now proves that under CH every open cover of the actual
real-sequence quotient has a pairwise disjoint clopen refinement, and hence
that the quotient is paracompact. Its cardinality bound follows from the
surjective quotient map and the previously proved continuum cardinality of
the real box product. Choose a clopen cover indexed by omega one and subtract
all earlier members at each index. Initial segments are countable, their
unions are clopen, and the least original cover member containing a point
ensures that the resulting disjoint family still covers. This construction
does not need a transfinite choice recursion.

The endpoint build passed with warnings treated as errors (4,666 jobs).
Separate mathematical review checked eventual-box saturation, the nonempty-box
hypothesis, the closed-neighbourhood refinement, both inclusions in the nested
intersection identity, the cardinality inequality, least-index coverage, and
local finiteness of the disjoint open cover. The proofs remain in Wip and no
canonical result is added. In particular, paracompactness of this quotient is
not yet paracompactness of the real box product: the transfer of refinements
back to the original space remains the next substantive proof obligation.
The real box-product row remains at 50 of 57 properties.

## Box product: the CH theorem for the original space

The quotient transfer is now proved. `Wip/BoxRealFibres.lean` proves finite-prefix
replacement jointly continuous and identifies each fibre as a countable union
of continuous images of finite-dimensional real spaces. Thus each fibre is
Lindelof in the box topology. `Wip/BoxRealClosedMap.lean` proves the quotient map
closed. For an open set containing a fibre, compact finite-prefix boxes give
tail tubes. A diagonal box imposes the first n+1 tube restrictions at coordinate
n and bounds the coordinate displacement by one. Every eventual member of this
box lies in one of the tubes: choose a prefix long enough to contain all exceptional
coordinates and large enough to bound their displacements.

`Wip/CountableShrinkingRefinement.lean` supplies two general refinement lemmas.
On a clopen piece, a countable open cover A_n with closures inside prescribed
open sets B_n gives a locally finite refinement by removing earlier closures
from B_n. Refinements supported on disjoint open pieces combine into a locally
finite family. `Wip/BoxRealParacompact.lean` uses these with the closed map and
Lindelof fibres to prove `paracompact_of_ch` for the actual real box-product
carrier. The hypothesis is precisely continuum = aleph one, not an assumed
covering principle or an axiom naming the desired conclusion.

The endpoint and aggregate module build passed with warnings treated as errors
(4,680 jobs). Separate mathematical review checked the finite-prefix topology,
compact tubes, the diagonal bound including its exceptional prefix, saturation
in the closed-map argument, the countable cover of each nonempty fibre, the
least-closure-index coverage, and local finiteness across the disjoint pieces.
The result has a staged page with its CH hypothesis and proof; the countable
shrinking lemma has a staged general theorem page. Their prose was checked
against the declarations in a separate pass. The aggregate module keeps the
previous negative results available alongside the new conditional theorem.

Williams's 1984 survey, *Paracompactness in box products*, Corollary 2.4 and the
following discussion on printed pp. 319–320, was consulted through the public
DML text extraction. It confirms the closed-map and Lindelof-fibre route for
locally compact sigma-compact factors; its image capture failed, so it is not
added as a newly checked bibliographical citation here. The formal proof above
specializes the construction directly to real coordinates.

The unconditional row still resolves 50 of 57 properties, without source
disagreements. The known CH theorem is no longer an unformalized obstacle;
the outstanding work is the honest ZFC status audit of the seven remaining
normality and covering entries, followed by canonical integration and the full
checkpoint checks.

The real content generator on a scratch content tree checked all staged facts,
the supporting results, both general theorem pages, and the new result under
its explicit CH hypothesis. The generated check compiled warning-free
(19,272 jobs). Its temporary import and generated modules were removed after
success; no canonical result or source layer was changed.

## Remaining parcels

- 109 is integrated, with 50 unconditional values and seven explained
  questions, plus the CH paracompactness result. All local checkpoint checks
  passed; checkpoint `4621621` is published with passing Checks and Pages.
- 112: Novak space is integrated locally with 56 unconditional properties and
  a CH nonnormality theorem. The remaining ZFC normality question records the
  search limits explicitly; all local checkpoint checks passed. Checkpoint `88beb94b` is published;
  Checks and Pages passed.
- 124: Bernstein’s connected set is integrated locally with all 57 properties
  for an explicitly specified first-category representative of the source
  recursion. All local checkpoint checks passed; see the integration
  section below and the Bernstein research record.
- 130: pseudo-arc; an actual construction and its required properties remain.
- 131: Miller’s biconnected set; verify the original construction and hypotheses.
- Example 32: all fourteen subsets are now accounted for; finish the remaining
  exact source identifications and ambient illustrations in the itemised audit.

## Box-product status audit and local integration

The search covered the 2015 Roitman–Williams survey, the 1984 Williams survey,
the introduction and results summary of Barriga-Acosta and Gartside's 2021
preprint on D-spaces, and targeted searches for countable paracompactness and
metacompactness of real box products. No ZFC answer to the seven entries was
found. The D-space results do not supply the missing covering properties, and
results about uniform or quasi-uniform box products do not apply to this topology.
No negative consistent case was found or asserted.

Two problem records preserve the distinction: normality and paracompactness
are the literature's box-product problem; full normality, full T4, metacompactness,
countable paracompactness and countable metacompactness are recorded as questions
met here, with an explicit search limitation rather than a claim that all are
established open problems. The CH proof gives positive conditional results for
all seven. The 2015 survey is now in the bibliography, with its historical
open-status date stated explicitly.

All thirteen BoxReal modules are under `Spaces/`; the compression and countable
shrinking modules are under `Theorems/`. The space, its results, two general
theorem pages and two question pages are in canonical content. Root imports,
the module index and the space group are updated, and both content checks are
regenerated. The staging checker cannot load problem records, so canonical
validation was used for their bidirectional links. It passes: 245 spaces,
789 theorems, 13,965 cells, 13,951 Lean-verified and 14 explained open, with
78 source differences unchanged. The clean own-library build passed with warnings
treated as errors (19,315 jobs), followed by a successful serial environment lint.
Both generator checks and content validation passed, as did all 664 Python tests
(one optional local pi-Base clone check skipped) and the strict 1,609-page site
build. Checkpoint `4621621` is pushed to main. Checks 46703518362 and Pages
46703518301 both passed. Subsequent Bernstein proof work remains in Wip and
is recorded in `staging/theory/bernstein-connected/research.md`.

## Novak: recursion started

The source construction on printed pp. 134–135 has been checked against page
images. The first Wip module proves selection avoiding an involution for any
infinite cardinal, with no regularity hypothesis. Its endpoint build passes
with warnings treated as errors. The adjacent-integer involution and the full cardinality of infinite closed
subsets of beta N are now proved as well (6,634-job endpoint build). The
countable-removal step, bijective family enumeration and actual carrier are
now constructed too, with countable compactness and the square obstruction
verified (6,676-job endpoint build). The full property row and integration
remain. Compact subsets are now proved finite, and separability, extremal
disconnectedness and the main compactness obstructions compile in the
6,838-job endpoint build. The staged row now resolves 56 of 57 main
properties; only normality remains.
The normality-to-extension reduction, countable butterfly extension step,
omega-one recursion and CH neighbourhood enumeration are now proved. The
resulting two-valued function cannot extend from the selected part, so
`NovakNormalCH.not_normalSpace_of_ch` proves nonnormality of the actual carrier
under CH. Two general theorem pages and the conditional result are staged.
Independent mathematical/prose review passed; the endpoint passed with
warnings treated as errors (6,960 jobs), as did the real generated scratch
content check (19,328 jobs). The ZFC normality status audit and canonical
integration remain; no unconditional value or independence claim is made.
See `staging/theory/novak-space/research.md`.

## Bernstein: canonical integration

The explicitly specified first-category representative has all 57 main properties
verified. Nine modules have moved from Wip into Spaces/Theorems, with root imports
and the module index updated. The space, ten supporting results and five general
theorems are now in canonical content, and the generated checks are regenerated.
The definition records its additional choice rule inside the meagre plane set;
`pairs_source_spec` verifies all original fresh-pair requirements. No assertion
of choice-independent category is made.

Canonical validation passes: 246 spaces, 794 theorems and 14,022 main cells,
14,008 Lean-verified and the same fourteen explained open cells. The 78 source
differences are unchanged. Full checkpoint verification passed: a clean
own-library build with warnings treated as errors (19,333 jobs), followed
serially by environment lint; both generator checks; content validation;
664 Python tests (one optional local clone check skipped); and the strict
1,624-page site build. Checkpoint `161c648` is published. Checks 46719069926 and Pages
46719069950 both passed.

## Novak: status audit and canonical integration

The audit read the indexed original text of Section 3, printed p. 512, of
van Douwen's 1993 paper. It states the CH nonnormality argument for intermediate
Novak subspaces of beta N and uses the same extension obstruction now proved
here. The paper's normal examples use a different compactification, so they
do not settle the status of the actual involution carrier. Targeted searches
for Novak normality in ZFC and for related dense-subspace extension results
found no unconditional answer for this carrier. The 1989 dense C-star-embedded
subspace paper was identified bibliographically, not treated as a normality
result for Novak's space. Direct PDF retrieval of the 1993 article failed;
the checked Section 3 text and that access limit are recorded in its new
bibliographical entry.

The normality cell is now an explicitly recorded question arising here,
with the bounded search statement and the proved CH negative result. It is
not labelled independent or claimed to be an established literature problem.
All eighteen supporting modules have moved into Spaces or Theorems, and the
space, six results, two general theorems and question page are canonical.
The source construction, all value and result prose, and the new question
were reviewed separately against their definitions and declarations. Root
imports, the module index, the ultrafilter group and generated checks are
updated. The pi-Base cross-ID remains absent because its partition construction
has not been identified with this involution construction.

Canonical content validation passes: 247 spaces, 796 theorems, 14,079 main
cells, 14,064 verified and fifteen explained open cells. The 78 pinned source
differences are unchanged. Both generator checks pass. The clean own-library
build passed with warnings treated as errors (19,369 jobs), followed serially
by environment lint. All 664 Python tests passed (one optional local clone
check skipped), and the strict site build produced 1,646 pages. Checkpoint `88beb94b` is published
on main. Checks run 46733577311 and Pages run 46733577203 both passed.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
