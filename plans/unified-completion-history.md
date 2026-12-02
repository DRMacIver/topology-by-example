> Historical programme record, archived on 2 December 2026.
> Execution priorities, standing lane assignments and goal instructions below are
> superseded by [the current unified plan](unified-completion.md).
> Preserve this record for exact obligations, completed batches and reusable work;
> read only the relevant section when a current study task needs it.

# Unified completion programme

Status: mathematics deferred after owner stocktake, 2 December 2026. The owner
ended the previous app goal and authorized a separate construction-tooling goal;
that change preserves the mathematical scope and handbacks below. See the
[consolidation checkpoint](../notes/unified-execution/stocktake-2026-12-02.md)
for current progress and proposed sequencing changes; the scope below is unchanged.
This is the single execution plan
for the union of the three previous goals. The integration/review is complete;
the owner has now authorized continuous execution through all three contracts.
The [first batch](../notes/unified-execution/batch-1/research.md) dispatches A1, B1
and F1 with exclusive ownership. Remaining mathematics is not yet complete.
Use one coordinating goal session with up to three substantial parallel worker
parcels. Historical handoffs preserve requirements and evidence, not separate
active queues or instructions to start other sessions.

## Scope and completion contract

**Forcing boundary (owner clarification, 2 December):** follow
[the recorded design decision](../docs/agents/design.md): “we do no forcing of
our own.” Forcing constructions and relative-consistency proofs are literature
obligations, not Lean implementation deliverables. Standard additional axioms
may be explicit Lean hypotheses, with cited consistency provenance. T17–T20
need an audit separating conditional topological implications from excluded
forcing machinery; their presence here does not authorize building a forcing
framework. Literature-only conclusions must not be labelled Lean-proved.
Earlier references below to “forcing packages” were misleading and are
superseded by this boundary. The owner additionally authorizes precise Lean statements of established
non-topological external theorems as trusted inputs, with proofs deferred.
T23 (p=t) uses this policy: its deliverable is the exact statement over the
actual cardinal definitions, checked source correspondence, explicit external
provenance and integration of its consequences, not a cofinality-spectrum proof.
The external theorem is not an independent axiom with a consistent negative case.
Publication must distinguish checked deductions using it from a formal proof
of the external theorem itself. The first external-theorem integration must
include a public “Deferred formalisation” index: statement, Lean declaration,
explicit unproved-here status, proof citation and dependent results. Before the
first interface is implemented, do not claim any proposed theorem is already
formally stated. Audit other eligible prerequisites similarly;
do not silently replace the project's topological proof obligations.


There are three completion obligations, served by one mathematical library:

1. **Book coverage:** finish the actual pseudo-arc and Miller constructions, every
   remaining illustration in Examples 32 and 134, the generic accounts of 39 and
   110, and the final source-coverage reconciliation. The full requirements are
   preserved in [the book handoff](remaining-book-spaces.md), the
   [construction audit](../notes/grid-completion/book-construction-coverage.md)
   and [Example 32 audit](../notes/grid-completion/book-32-coverage.md).
2. **Literature:** discharge every requirement of S01–S34 and T01–T27 in
   [the source scope ledger](../notes/literature-integration/scope.json). The
   [literature handoff](literature-integration-remaining.md) retains exact source
   locators and qualifications. A package is complete only when all its stated
   results are accounted for; a related lemma or matching signature is insufficient.
3. **Study:** retain the exact ordered
   [28 properties](../notes/connectedness-separation-study/study.yaml), and provide
   a checked classification with a usable published interface. Every surviving
   candidate needs a proved witness, a proved obstruction, or an explicitly
   researched unresolved question with any conditional results distinguished.
   The [study handoff](connectedness-separation-study.md) preserves the semantics
   of empty spaces, arcs, source exclusions and certificate reproduction.

All new spaces require the full 57-main-property profile, source identification,
minimal direct facts, result pages and an independent mathematical exposition
check. Keep all sixteen existing open cells accurately described: seven box-product
covering/normality questions, Novák normality, Duncan zero-dimensionality, six
Ellentuck/Franklin–Rajagopalan cells and weak-P-point puncture normality. Known but unformalised results remain proof
obligations. A search that found no answer does not establish independence.

The wider π-Base-only import queue and new main-property columns are outside this
union except where a named literature requirement includes them. Specialised
notions needed by the literature can be secondary predicates. T23 and the other
large cardinal and conditional-topology packages require the boundary above; their scale cannot be hidden by
calling them documentation tasks. Nyikos's separate Problem 1 remains deferred
under the existing owner decision.

## Approved external-theorem inputs for the next scope audit

The owner approved the following policy applications on 2 December 2026.
Beyond p=t, the first is the PCF scale-existence input for S29's
Kojman–Shelah construction: Theorem 1 of their 1998 paper, “A ZFC Dowker space
in aleph_(omega+1): an application of pcf theory to topology.” Import the exact
set-theoretic scale statement, preserving its coordinate set, and formalize
the topological construction and properties. Do not import “the space is Dowker”
as the external input.

Also assess the combinatorial characterization of cov(M) used by the ongoing
selection-theory work, and Bell's characterization of p via sigma-centred
partial orders if a concrete client requires it. These are approved for use under the external-theorem policy, but are not
implemented or fully source-audited interfaces. Retain already proved results;
no speculative catalogue of axioms or replacement of finished proofs is needed.
Once p=t is imported directly, its cofinality-spectrum, generic-ultrapower and
peculiar-cut prerequisites need no separate development unless another client
actually needs them. Earlier prerequisite briefs are superseded on this point.

## Combined baseline and completed work

At the reviewed merge `5ad486d9`, the canonical tree has **263 spaces, 57 main and
23 secondary properties, 885 theorem records, six operators, six axioms and six
published studies**. Of 14,991 main cells, 14,976 are Lean-backed (including 75
independent values) and 15 are documented questions. There are 78 pinned source
differences. These figures were regenerated for this review; older worktree
counts in the handoffs are historical. Validation and cleanup evidence are in
[the integration review](../notes/unified-integration/review.md).

Already integrated literature work: **S01, S02, S03, S04, S06, S25; T01–T05 and
T15**. Do not reconstruct their spaces or theory. S20's ordinary Erdős construction
and full profile also exist; its dimension requirement remains under T14.
The literature ledger retains the source wording separately from current credits.

The refreshed study certificate proves **396–1,077**, with 123 canonical and 112
source-assisted unresolved triples. All three generated certificate modules passed
Lean during this review. The added full pattern over the old 395-pattern handoff is
witnessed by the already integrated Gillman–Jerison Λ. The integration review
records the inventory and verification evidence. The refined dispersion construction
is still Wip and is not a witness until its profile and generated assertions have
been integrated.

Reuse these interfaces before writing more foundations:

| Area | Existing implementation | Actual gap |
| --- | --- | --- |
| Hilbert coordinates and norm | Shared norm-graph API; both dimension-one theorems and the complete square homeomorphism | T14 complete; reuse these proofs |
| Ultrafilter disjoint supports | `Theorems/StoneCechClosedCopies.lean`; Novák retains a compatibility wrapper | Further compactification/product results, not another support-selection proof |
| Novák | Exact space, non-pseudocompact square, Novák–Terasaka pair and source account | S27/T06 complete; reuse the existing construction |
| Continuum foundations | Complete local connectedness, Hahn–Mazurkiewicz, standard dendrites, arc-like onto inverse-limit characterization, planar embedding and S23's arcless hereditarily decomposable continuum | T09/T10/S23/S24 complete; Miller requires its actual specialised construction |
| Powers of discrete spaces | `DiscreteNaturalsPower`, `NaturalsPowerMetacompact`, the two named uncountable powers; shared public cylinder membership | T07 and T12 fully promoted and independently reviewed; older special proofs reuse the generic results |
| Compactifications | General evaluation and zero-set models, Parovičenko characterization, Rudin realcompactification, selective and weak P-point constructions | Exact CH puncture nonnormality promoted; completed compactification and remainder proofs are reused |
| Cardinality | Ultrafilter counts, selectivity/Mathias, Rudin cardinality, full Lindelöf–character upper bound and Čech–Pospíšil lower bound | T22 complete; reuse these proofs for later G packages |
| Pseudo-arc | Canonical plane-chain construction, crooked refinements, prescribed endpoints and full profile | S11/book #130 complete; Miller still requires its different planar construction |

The two Stone–Čech remainder interfaces (nonprincipal and extending the cofinite
filter) are equivalent presentations used by different proofs. Parcel B owns any
needed bridge or factoring; preserve the public interfaces until their clients
are migrated together. No second remainder space is needed.

The reciprocal and dyadic complete Erdős types remain available behind one
reader page after the independently checked Dijkstra identification. Reuse that
completed source audit; a shared property signature alone would not have
justified merging the pages. The ordinary,
dispersion, collapsed, norm-graph and refined constructions retain their actual
definitions and proved distinctions. Misra's sparse and all-pairs limits are
provably different. Bing H/G, the various planks, bucket-handle/fan, and Hewitt
realcompactification/corkscrew must likewise not be conflated.

## Priority and dispatch

The owner's explicit priority order (2 December 2026) is:

1. Complete the set of book spaces, including Miller and final reconciliation.
2. Complete the exact 28-property study.
3. Import the literature-search results, primarily insofar as they help the study.

This supersedes the historical dispatch order below. Preserve and consolidate
existing work, but do not allow finishing a literature parcel to routinely take
priority over a study target. The full ledger remains available; priority is not
permission to mark unfinished obligations complete. When resumed, keep the book
construction lane active and use remaining substantial capacity for study targets
and their directly useful prerequisites. The goal is currently paused.

Use the owner's **homogenising strategy**: identify properties whose positive or
negative cases occupy only a small residue of the unwitnessed candidates; try to
finish that stratum, then focus theory and constructions on the narrower remaining
class. First audit the three metrizable candidates, including the one completely
metrizable candidate. Next consider zero-dimensional (five), totally separated
(fourteen), perfectly normal (nineteen) and totally disconnected (twenty-eight)
positive strata, based on the historical certified inventory. These overlap and
counts need refreshing after gains. A small stratum is not necessarily easy;
record any conditional or genuinely unresolved cases explicitly instead of
blocking all other work indefinitely.

Restore the earlier connectedness-operator work to active study planning:
[backlog](../notes/backlog.md) and the earlier study's
[bridged sums analysis](../notes/connectedness-study/research.md#34-the-owners-bridged-sums-checked).
The decision to defer wedges/bridges belonged to the smaller product-closed
study, not this 28-property merge. Audit and register useful general construction
interfaces and transfer rules: existing closed extension; existing uniform-height
cone; bridged sums/wedges; the separately proposed separated-spine hedgehog with
uniform base neighbourhoods. The uniform-height cone has a product topology away
from its apex and is not automatically the proposed hedgehog. Prove the exact
preservation/reflection claims for each topology before using it in closure.
Prioritize their effects on normality, complete normality, arc/local properties
and countable metacompactness as well as connectedness. General UniformCone
modules already exist but no generic cone record is in content/operators/.

The initial three worker assignments are **A1, B1 and F1** below. This finishes
existing work, resolves the principal cross-session overlap, and removes the
publication bottleneck while mathematical work proceeds. A1 and B1 have now been integrated, discharging S20/S27/T06/T14; their lanes
continue with A2 and B2. The coordinator owns E alongside serial integration,
so F1's lane takes C1 directly after its complete handback. B's lane later
continues with the independent examples in D.
Workers can finish at different times: a slot takes the highest-priority ready
parcel, without waiting for every sibling. C1 should start as soon as a slot is
free after the finite book-audit parcel. A difficult A2 does not block independent
Dowker work or partial publication of verified batches.

| Parcel | Coherent deliverable and owned scope | Dependencies / priority |
| --- | --- | --- |
| **A1: Erdős and refinement completion** | Finish T14's ordinary-space small inductive dimension one on the existing type; audit reciprocal/dyadic identity evidence; finish all 57 properties of `RefinedErdosInfinity`, including the expected Baire argument, and stage its pages. Own `DenseOpenRefinement`, `RefinementSequence` and the refinement type. | Immediate. Reuse the consolidated coordinate/norm theorem. Do not rebuild the completed ordinary or complete models. |
| **A2: Pseudo-arc and continuum foundations** | One source-faithful S11/book #130 construction: connected chain limit, actual arbitrarily fine crooked refinements with prescribed endpoints, chosen sequence, nondegeneracy, chainability, hereditary indecomposability and full profile. Develop T08's general inverse-limit API as a separate reusable part of the same lane. Inspect Miller's primary selection argument early. | Immediate successor to A1; sustained hard proof work. Share compact-limit facts, but do not force the chain construction into an unhelpful inverse-limit abstraction. |
| **A3: Continua and Miller** | T09–T10 and S21–S24 in substantial construction parcels; book #131 once its actual continuum/composant prerequisites and assumptions are checked. | T08 and relevant continuum structure. A pseudo-arc is not automatically the specific continuum Miller needs. Each new continuum still needs its own existence and source proof. |
| **B1: Compactification and product completion** | Finish S27/T06 on existing Novák infrastructure: positive compact×countably-compact transfer, square non-pseudocompactness, exact pair with intersection ℕ and bad product. Complete book #110's general source correspondence. Own remaining βℕ interface reconciliation. | Immediate; resolves duplicated prior effort. Existing non-countably-compact square is a weaker result. |
| **B2: Ordinal square and ultrafilters** | S26's actual deleted square and compactification; T25, S32 and T27 in dependency order, with point existence and full theorem hypotheses. | B1/shared compactification API. Existing cardinality and remainder theory receive explicit credit. |
| **C1: Dowker core** | Both directions of T16 and S09's actual Rudin construction, collectionwise normality and covering obstruction, complete profile and pages. | Start early after the first finite parcel frees a slot; high study value. Use the supplied full proof, not the announcement alone. |
| **C2: Covering, metrization and products** | S05/T11, remaining T07, T12; S28's exact realcompactification of the C1 type. | Reuse C1 where needed, T05 and existing power theory. One owner of Rudin's carrier. |
| **C3: Dowker variants** | S18, S19, S29 with their exact tree/diamond/cardinality hypotheses and primary constructions. | C1/C2 and audited axiom interfaces. Treat each substantive variant as a construction parcel, not a one-lemma checkpoint. |
| **D: Independent and conditional examples** | S10, S12, S33; then L-space/finite-power and conditional compactum groups in the scope tables below. | Take ready examples with high refreshed frontier value. Obtain missing primary sources before dispatching dependent proofs. |
| **E: Finite book-coverage package** | Exact remaining illustrations of #32/#134 and source account of #39 integrated; #110 now also has both identified presentations and the corrected continuity argument. | Complete. Existing spaces and metric constructions reused; itemised source audits record every illustration. |
| **F1: Sparse publication path** | Extend content validation, generation, CLI and site to support a sparse study with explicit witnessed/refuted/unresolved/conditional outcomes; stable proof-module generation and proof-status checks. Small synthetic correctness tests and a realistic large sparse fixture. | Immediate. Existing slice code enumerates all 2^n rows and assumes its old combinator structure; adding a 28-property record directly is unsafe. Keep the existing six studies working. |
| **F2: Study closure and publication** | Apply integrated results, construct high-value witnesses, research remaining combinations, check final certificates and publish the classification. | Continuous consumer of A–E and later theorem packages; F1 is the publication prerequisite. This is not a separate competing space-construction queue. |
| **G: Cardinal, forcing and selection packages** | T17–T24/T26 and the dependent constructions below, with substantial prerequisite plans for the major results. | Source and interface audits can proceed early; proofs follow dependency readiness. T23 now uses the authorized external-theorem interface; its full proof is deferred. |

The coordinator owns shared `content/`, `data/`, root imports, generated files,
site registration, the current scope ledger and commits. Assign exclusive
`staging/theory/<parcel>/`, `staging/spaces/<id>/` and `Wip/<Prefix>*` paths when
dispatching. F1 needs an explicit owned list of Python/templates/test paths from
the coordinator. If two parcels need a lemma, assign it once and publish its
statement/interface to both. Do not dispatch the same missing source or theorem
to multiple workers as independent implementation work. An independent checker
reviews the result after writing instead.

A useful handback contains a complete construction/theorem family or feature,
its exact source obligations and assumptions, all files, declarations and pages,
focused verification evidence, remaining gaps and reusable interfaces. Save
recoverable progress in `work/`; intermediate lemmas do not trigger another full
integration cycle. Difficult packages may continue over multiple goal turns.

## First integrated execution parcel

A1/B1 add the ordinary Erdős dimension theorem, the complete refined dispersion
profile, compact-factor countable compactness, the stronger Novák square and exact
pair, and the general evaluation compactification. The independently checked
Dijkstra identification consolidates the two complete Erdős reader pages while
preserving both Lean carriers and the explicitly dyadic norm result. S20, S27,
T06 and T14 are now discharged; the exhaustive allocation tables and source ledger below record current credit.
See [A1 integration](../notes/unified-execution/batch-1/a1-integration.md) and
[B1 source boundaries](../notes/unified-execution/batch-1/b1-source-audit.md).
F1 is integrated and verified, including strict unresolved-question checks, fresh
compiled-dependency checks and bounded sparse browser/CLI output. Its lane now
executes C1. The library has 263 spaces and 895 theorem records. The large study
certificate remains the previous checked baseline until the next shared refresh.

## Second integrated execution parcel

[Batch 2](../notes/unified-execution/batch-2/research.md) integrates S26's exact
deleted ordinal square, both directions of T16, and T25's complete selective
partition and analytic/coanalytic Mathias package. The finite book parcel E
settles the remaining Examples 32 and 134 illustrations and the generic Example
39 account, with their source audits. The canonical library now has 264 spaces
and 904 theorem records; the existing 15 documented main-property questions
remain. S32/T27, the actual Rudin construction, and the pseudo-arc/continuum
lane continue independently. Completed general lemmas are not recreated there.

## Third verified integration batch

A2, S32 and C1 are committed and pushed at `8438ef1e`, with 267 spaces and 916
theorem records. The pseudo-arc has an actual plane construction, all 57 main
properties, strict small-fiber maps and prescribed endpoints; T08's general
inverse-limit API is separate. S32 proves weak-P-not-P existence in ZFC and the
exact puncture's boundedness distinction, with 56 proved properties and one
researched normality question. C1 proves collectionwise normality and the
covering obstruction on Rudin's original carrier, with 55 unconditional values
and two independent cardinal comparisons. All independent mathematics and
exposition reviews passed. S11, S32, S09 and T08 are discharged; the combined
finishing gate passed after targeted integration repairs, with unchanged Lean
evidence retained; see [verification](../notes/unified-execution/batch-3/review.md).

B2's full T27 Parovičenko characterization has now been promoted and independently
reviewed for batch 4. The checked CH puncture nonnormality theorem remains
unformalized. Example 110 items 4–6 now have their full zero-set-ultrafilter presentation
and inclusion-preserving identification, independently reviewed for batch 4.
The source continuity error is recorded with a counterexample and corrected
closed inverse-image formula. C2's exact realcompactification of Rudin's original space is also promoted and
independently reviewed for batch 4. Its next package is S05/T11, including the
needed Nagata–Smirnov sufficiency proof, followed by T07/T12. T05 remains the
already completed realcompactness infrastructure and is not reopened.
A3's actual bucket-handle and dyadic-solenoid constructions are now promoted for
the fourth batch, together with compact-projection, indecomposability, composant
and proper-subcontinuum arc theory. Both full profiles and the independent
proof/prose/source review pass; all nine canonical modules built and linted.
The fourth-batch clean build, lint and all 727 tests passed; see [verification](../notes/unified-execution/batch-4/review.md). T09's actual Hahn–Mazurkiewicz interval-surjection theorem, full characterization
and exact arc/local-arc specializations are also promoted and independently
reviewed. T10, S23/S24 and Miller retain their full obligations. Miller's original
paper has been checked in full: its actual Cantor-strip continuum, Jordan-curve
selection and CH recursion remain required. The pseudo-arc does not replace it.

## Fifth integration batch

[Batch 5](../notes/unified-execution/batch-5/research.md) integrates 47 handwritten
modules, two new spaces and 29 additional theorem records. The canonical tree
has 272 spaces and 969 theorem records, with all main cells accounted for and
the same sixteen researched questions. Independent mathematical, prose and
source reviews pass. The combined clean-library build, full lint and all 727 Python tests, including
both site modes, passed. The shared certificate also passed; worker proofs
continued during verification.

S05 and T11 are complete: the actual full-function Bing H, all 57 properties,
both Bing metrization criteria, arbitrary-index collectionwise-normal theory
and the needed Nagata–Smirnov construction. T10 is complete: standard dendrites
under non-onto monotone inverse limits, the actual onto interval inverse-limit
characterization and the actual planar embedding of arc-like continua. The
pointed Parovičenko package gives CH P-point homogeneity and closed-subspace
helpers. The full arbitrary-point puncture theorem now has an independently
reviewed handback ready for the next integration.

The uniform-height cone over the canonical Tychonoff corkscrew is now canonical,
with all 57 main properties and independently reviewed covering theory.
Its countably-metacompact compact-factor results are reusable deduction rules.
The shared 28-property inventory was refreshed once for this complete batch.
Its checked certificate proves 418–1,077, with 95 canonical minimal unresolved
triples in the inventory; the separate verification record pins all inputs.
This does not itself register or complete the study. Remaining candidates
still require mathematical work and researched questions, with conditional
results kept distinct.

Two repeated clopen matching proof blocks now have shared implementations,
and Bing's repeated discrete-family reindexing proof is factored once. The
product continuation uses the canonical finite-coordinate cylinder API with
a public membership lemma instead of rebuilding that machinery. Promoted worker
copies are archived with checked hashes after canonical verification. The final
arc-like promotion passed through the combined clean gate directly, avoiding a redundant
separate canonical build and lint immediately beforehand.

The current substantial worker lanes are Miller's actual construction;
C3's remaining S18/S29 Dowker constructions; and G2's complete
T24/T26 extension and selection packages. T21/T22 are now canonical. C3 exclusively owns the
standard diamond and ladder interfaces for later reuse. The full B2 puncture
and C2 arbitrary-index Stone/Heath–Michael product packages are independently
reviewed and promoted in batch 6 together with S23. Perfectness in the latter concerns
G-delta closed sets. Completed prerequisites remain available to all lanes.
The independent, cardinal, forcing and selection packages retain their full
scope, including T23. CI remains asynchronous and never blocks these lanes.


[Batch 6](../notes/unified-execution/batch-6/research.md) integrates 45 new
handwritten modules, three existing-module refactorings, one space and eighteen
theorem records. Its preflight has 273 spaces and 987 theorems, with 15,545
Lean-backed main cells and the same sixteen researched questions. All 3,875
reader records pass structural, prose and relative-link checks. The combined
clean build/lint and all 727 Python/site tests passed. The historical checked
study bound remains 418–1,077; no new certificate is claimed for changed inputs.
The next programme retains the whole D/G construction and forcing scope and
the actual 28-property research/publication obligation.

[Batch 7](../notes/unified-execution/batch-7/research.md) integrates S10, S33,
T21 and T22: 27 handwritten modules, the actual basic ZFC van Douwen space,
the existing Vaughan space's local countability and the full refinement/cardinal
package. The combined clean build, full lint and all 727 Python/site tests pass.
The canonical tree has 274 spaces, 997 theorem records and 15,602 Lean-backed
main cells, with the same sixteen researched questions. No new axiom is added.
Van Douwen's 28-property pattern is already witnessed and the ten new theorem
records add no deduction clauses; no redundant study-certificate compile is run.

[Batch 8](../notes/unified-execution/batch-8/research.md) has integrated S17's
actual strong S-space, its finite-power hereditary properties and arbitrary
real-set refinement. Independent mathematics/source/prose reviews pass;
the combined finishing gate passes. Shared eventual-bound and scale
modules are canonical, and active G2 clients have been remapped. No duplicate
cardinal-characteristic construction is started.
S12's rigidity prerequisites remain coordinated with G2/T24, without a second
independent construction queue.

[Batch 9](../notes/unified-execution/batch-9/review.md) integrates S19 and S24,
plus 46 cardinal/selection/Luzin modules and their exposition. The clean Lean
build and lint pass; all Python tests pass across the full and affected-suite
runs after fixing dotted-namespace source indexing. Exact study projection
remains unchanged. T24/T26 and the full remaining goal are not discharged by
this partial selection handback.

## Exhaustive literature allocation

The original source statements and locators remain in `scope.json`; this table
assigns every S identifier and specifies what has actually been credited.

| ID | Current credit and remaining work | Owner |
| --- | --- | --- |
| S01 | Reciprocal complete Erdős, source closure, square and small inductive dimension one integrated | Complete; A1 audits presentation overlap only |
| S02 | MAD Ψ-space and full profile integrated | Complete |
| S03 | Λ, compactification, extension and full profile integrated | Complete |
| S04 | Printed sparse Misra limit and distinct connected all-pairs alternative integrated; source discrepancy retained | Complete |
| S05 | Actual full-function Bing H, all 57 properties and construction results; independent review passed | Complete; fifth-batch gate passed |
| S06 | Stone–Čech remainder integrated | Complete |
| S07 | Moore's ZFC L-space with actual construction | D; G supplies combinatorics |
| S08 | Peng–Wu L-group and finite-power threshold family, including nonnormal/nonmetacompact next power | D; G supplies required interfaces |
| S09 | Exact original Rudin carrier, collectionwise normality, covering obstruction and full profile | Complete; third-batch gate passed |
| S10 | Actual basic ZFC van Douwen compact T1 hyperconnected Fréchet space, unique sequential limits and complete profile | Complete; seventh-batch gate passed |
| S11 | Actual plane pseudo-arc, full profile, small-fiber maps and prescribed endpoints; source identification reviewed | Complete; third-batch gate passed |
| S12 | Original ZFC regular countably compact real-rigid construction; locate primary source, no added first countability | D with G/T24 audit |
| S13 | Normal Ostaszewski example under diamond, distinct from nonnormal variant | D; G supplies required interfaces |
| S14 | Complete dense Suslin line with explicit existence assumption and endpoint convention | Integrated in study batch 5 from a pure normal binary Souslin tree; source/profile review and conditional witnesses checked |
| S15 | CH Filippov compactum, exact resolved-point construction | D; G supplies required interfaces |
| S16 | Diamond Fedorchuk compact S-space without nontrivial convergent sequences | D; G supplies required interfaces |
| S17 | Strong S-space A[H] from an actual unbounded family of size aleph one, all stated finite-power properties and arbitrary real-set refinement | Integrated; independent reviews pass, eighth-batch gate passed |
| S18 | First-countable locally compact Dowker construction from a Souslin tree | C3; G supplies axioms |
| S19 | Nyikos hereditarily separable locally countable Dowker construction under standard diamond | Integrated; independent review and ninth-batch gate pass |
| S20 | Ordinary Erdős carrier, full profile and dimension one integrated | Complete |
| S21 | Actual inverse limit, compact group, homogeneity, indecomposability and proper-subcontinuum arcs promoted and independently reviewed | Complete; batch 4 gate passed |
| S22 | Actual tent-map inverse limit, indecomposability and proper-subcontinuum arcs promoted and independently reviewed | Complete; batch 4 gate passed |
| S23 | Actual arcless hereditarily decomposable continuum, all 57 properties and independent review | Complete; sixth-batch gate passed |
| S24 | Ważewski universal dendrite, branching, universality, planarity and boundary order | Integrated; independent review and ninth-batch gate pass |
| S25 | Misra E₀ and Urysohn subspace integrated | Complete |
| S26 | Exact deleted ordinal square, full profile and Stone–Čech compactification integrated | Complete |
| S27 | Non-pseudocompact square and exact Novák–Terasaka pair integrated | Complete |
| S28 | Exact original-coordinate Hewitt model, fixing homeomorphism, open partition refinements and full profile promoted and independently reviewed | Complete; batch 4 gate passed |
| S29 | Balogh and Kojman–Shelah Dowker variants with faithful cardinal conclusions | C3 |
| S30 | Todorčević pair: hereditary finite-power properties, discrete product obstruction; no invented regularity | D; G supplies required interfaces |
| S31 | Todorčević finite-power threshold for weakly separated sets, not replacement by discreteness | D; G supplies required interfaces |
| S32 | ZFC weak-P-not-P existence and exact puncture, 56 proved properties and one researched normality question | Complete; conditional CH nonnormality also promoted under T27 |
| S33 | Existing Vaughan space identified with primary construction and enriched with compact countable open neighbourhoods; nonseparability retained | Complete; seventh-batch gate passed |
| S34 | Todorčević compact ccc nonseparable continuum-sized construction | D; G supplies required interfaces |

| ID | Current credit and remaining work | Owner |
| --- | --- | --- |
| T01, T02, T03 | P-space permanence, collapse, separation and Lindelöf results integrated | Complete |
| T04–T05 | Compact-factor pseudocompactness and realcompactness infrastructure integrated | Complete |
| T06 | Compact-factor transfer, stronger square obstruction and exact pair integrated | Complete |
| T07 | Full Stone arbitrary-index theorem, factor consequence and metric-product criteria | Complete; sixth-batch gate passed |
| T08 | General inverse-limit model, projections/cylinders, nonempty compact connected limit and surjective projections integrated | Complete; third-batch gate passed |
| T09 | Full Hahn–Mazurkiewicz characterization and exact arc/open-subset local-arc specializations promoted and independently reviewed | Complete; batch 4 gate passed |
| T10 | Full standard dendrite inverse limits, actual onto arc-like representation and planar embedding | Complete; fifth-batch gate passed |
| T11 | Both Bing metrization criteria and full-T4 implication; actual Nagata–Smirnov metric construction | Complete; fifth-batch gate passed |
| T12 | General finite-initial-product criterion and all finite/countable Sorgenfrey powers have Gδ closed sets | Complete; sixth-batch gate passed |
| T13 | Existing Ellentuck: meagre implies nowhere dense, Baire/Ramsey equivalence, analytic sets completely Ramsey | D; G supplies required interfaces |
| T14 | Both dimension-one results and the complete-model square homeomorphism integrated | Complete |
| T15 | Remainder structure and infinite closed copies of βℕ integrated | Complete |
| T16 | Both directions integrated for normal spaces; compact regular second-countable factor API retained | Complete |
| T17 | PFA/T5 countably compact closures, sequential compactness and arbitrary-product consequences | G |
| T18 | OCA gamma-N obstruction and the precisely scoped MA contrast; identify applications before attaching values | G |
| T19 | PFA regular hereditarily separable implies hereditarily Lindelöf; no prohibition on ZFC L-spaces | G |
| T20 | PFA nonempty compact Hausdorff countable-tightness character result, with source hypotheses | G |
| T21 | Exact order refinement, local-character and closed-relation regularity/zero-dimensionality preservation | Complete; seventh-batch gate passed |
| T22 | Full Hausdorff Lindelöf–character upper bound and nonempty compact T2 Čech–Pospíšil bound for every infinite cardinal | Complete; seventh-batch gate passed |
| T23 | Exact p=t external-theorem interface, source audit and dependent uses; proof deferred under owner policy | G; trusted external theorem, not an independence axiom |
| T24 | Each extension equivalence with distinct CH/b=c/b=s=c hypotheses; preserve extra real-rigidity assumptions | G |
| T25 | Ultrafilter cardinality, finite Ramsey/selectivity equivalence, analytic/coanalytic Mathias theorem and P-point implications integrated | Complete |
| T26 | Selection-principle definitions, implications, critical cardinals and stated finite-power examples; check survey updates | G; secondary predicates |
| T27 | Full CH characterization and exact every-point puncture nonnormality, with closed copies and actual P-set collapse | Complete; sixth-batch gate passed |

## Book details and retained Wip

E has completed the remaining Example 32 items together: (1) accumulation notions and
chosen reciprocal Cauchy/nonconvergence claims; (2) continuous bijection,
irrational cuts and even-reciprocal closure; (3) enumeration versus range
accumulation; (4) exact interval/intersection/interior statements; (5) set
operations, regular openness and closure/intersection comparison; (6) exact
interval/set equalities, regular closedness and interior of a union; (7) displayed
embeddings and nonhomeomorphism; (8) nonextension of the subspace homeomorphism;
(10) reciprocal isometry, topology equality and completeness of each specified
metric. Item 9's fourteen exact subsets are already accounted for. Complete
metrizability alone does not prove completeness of a specified metric.

E also completed #134's metric illustrations, including arbitrary iteration,
and #39's general order-topology account. B1 supplies #110's primary construction
with its zero-set-ultrafilter presentation now completed and independently reviewed in batch 4. Recheck completed generic
#5, #12, #16, #33, #34, #137 and #138 in the final source audit; none needs a fake
single unconditional row. A2/A3 cover #130/#131. Miller requires the original
selection proof, exact CH use and density convention, its actual indecomposable
plane continuum/Cantor strip, composants/separators, and simultaneous point/curve
recursion. Another biconnected set does not discharge it.

Nine unique Wip modules survived the initial cleanup. The A1 refinement trio
is now canonical; the complete A2 construction is promoted for the third batch,
with generic continuum theory separated from its application. A3 owns the
universal dendrite and Miller continuation. The CH puncture, Bing/metrization,
product and Rudin-realcompactification parcels are all promoted; B2 and C2
workers continue as G2 and C3. The four `GenericLuzinSpace`/`LuzinRealSubsets`/`LuzinGeneric`/
`LuzinGenericRecursion` modules are assigned to G/T26 for the initial reuse/source audit of the staged
`generic-luzin-set` and its selection theorem. Retain CH. This is not a request
to recreate the integrated special Luzin set. `CountabilityCoverage`
contains historical named proofs whose canonical facts already use instances;
it is retained for audit/reuse and is not a missing grid row. None counts as a
published result merely because the file exists.

## Mechanical construction-query tool

Implemented as the standalone task authorized during the goal pause:
`python -m topology_by_example.construct`. See the
[command guide](../docs/construction-search.md) for batch queries, explicit
assumptions, recipes, near misses, budgets and persistent search. It uses a
fresh Lean-status-only knowledge view and full property/condition states;
restored saturation is rechecked within the normal budgets. Search evidence
remains distinct from exported Lean certificates. The broader mathematics stays deferred.
The specification below records the design and acceptance requirements.
The [first full-study run](../notes/unified-execution/construction-search-first-study-run.md)
found no new rows in 421,967 transitions, but did not approach closure: generated
states had not reached the pivot queue and about 81% of retained states were
dominated. The dedicated robustness goal replaces equality-only retention and
seed-first scheduling with full-state dominance and fair interleaving. It also
adds inventory input, independent exhaustive-small-calculus checks, interruption-safe
checkpoints and direct Lean witness export. Do not treat a bounded zero yield as
a mathematical limit of the constructions.
The [robustness checkpoint](../notes/unified-execution/construction-search-robustness.md)
records the implementation, independent audit, bounded benchmark and six new
Lean-checked full-row witnesses. This supplies the mechanical query tool for the
next mathematical work; it does not classify the remaining 653 candidates.

The next study tooling parcel should expose a reusable arbitrary signed-property
query, not require agents to manually assemble recipes or rerun whole inventories.
Reuse the canonical evaluator, transfer compiler, recipe validation, SAT theory
and frontier closure. Existing slice decision answers concern registered study
certificates or their designated combining operator; the separate witness search
is heuristic. Neither currently supplies the complete proposed workflow.

Accept partial or complete assignments, explicit set-theoretic assumptions and
an external-theorem trust policy. Return distinct statuses: a concrete recipe
with derivations; a theorem refutation with trace; no derivable recipe after
verified exhaustion of the declared finite abstract rule system; or search
incomplete with its limit and resumable state. Exhaustion of construction rules
is never a nonexistence theorem about topological spaces. Deduction traces must
be distinguished from Lean-kernel-checked exported certificates.

Maintain reusable closure states over all construction-relevant signed properties
and side conditions, plus trust/axiom dependencies; do not merge representatives
merely because their displayed study rows agree. Support multiple queries and
incremental extension after new seeds/rules, with input fingerprints and correct
invalidation. Goal-directed scheduling may accelerate hits but may not justify
an exhaustion claim until all declared rule combinations are accounted for.
Finite information states do not promise a practical exhaustive run: preserve
caps, progress reporting and continuation.

For unsuccessful queries, report compatible partial recipes and missing facts,
separately from recipes that have an explicit conflicting property. Batch-query
all remaining study rows and rank missing transfer facts by distinct-row impact.
Support the homogenising strata workflow and generic connectification operators.
Only final retained recipes need replay/export through the existing proof
pipeline; do not compile Lean for each search node.

Acceptance checks: meaningful synthetic examples where a useful hidden property
separates equal study signatures; multi-step constructions; partial-query and
negative-literal correctness; conditional/trusted dependency isolation; capped
versus saturated results; incremental/fresh equivalence and stale-cache rejection;
comparison with bounded brute-force enumeration on small fixtures. The initial
real-data use should query the three metric rows and reuse closure for the rest
of the study. The command is implemented; this standalone tooling task does not resume the
paused mathematical goal.

## Study acceleration assessment

The owner's paused-goal review identified a dedicated study priority; see
[the measured audit](../notes/unified-execution/study-acceleration-audit.md).
Existing witness propagation is useful but bounded and not exhausted. The next
study parcel should preserve full construction-relevant states, extend search
incrementally, rank missing transfer rules by distinct-row opportunity, and
research high-coverage minimal unresolved combinations. Do not substitute
literature completion counts for study progress or claim unexamined candidates
are satisfiable. This recommendation does not resume the paused goal.

## Study workflow and validation budget

Maintain one inventory for a frozen integrated batch, with spec, canonical input
and recipe provenance. Re-evaluate saved recipes through the canonical evaluator;
keep source-assisted evidence separate. Use the shared frontier to request work
from A–G, and record the requested theorem/construction's single owner here.
Do not let F2 commission duplicates of their spaces. A source claim, candidate
cover, upper bound or unverified JSON manifest is not a witness certificate.

F1 must avoid dense enumeration in validation, generated checks, CLI and site.
Its sparse path needs correctness for all assignments via the candidate cover,
checked witness rows and explicit question records, not merely a filtered list
of known spaces. Conditional witnesses retain their exact assumptions and
consistency provenance. The manifest must distinguish generated from checked
artifacts. Validate the existing six studies as well as synthetic sparse cases.

During development, workers run changed endpoint builds and focused tests only.
The real scratch-content generator is run once for a complete staged parcel.
Include `content_lint.lint_content` on that complete overlaid tree: structural
validation alone does not run prose lint. Before the full finishing gate, run
the cheap all-record prose-lint and missing-content-link preflight, including
consistency metadata.
The coordinator integrates theory, then spaces and constructions, commissions a
separate exposition check, and runs only the invalidated checks at one finishing
gate per coherent batch. [The performance investigation](../notes/python-performance.md#check-cost-and-cadence-follow-up)
records the measured costs and test coverage. Use this change matrix:

| Changed inputs | Development checks | Integration gate |
| --- | --- | --- |
| Plans, research notes, agent instructions only | Review diff and changed links | Reuse existing executable-check evidence; no Python, Lean, site or certificate rerun |
| Isolated Wip proofs | Build changed endpoints together with `lake build --wfail TopologyByExample.Wip.<Endpoint>`; retain caches | One scratch assertion check per completed parcel and endpoint lint; the root build does not import Wip |
| Canonical Lean sources, imports, build options, toolchain or lint configuration | Targeted builds; batch changes to shared foundations | One clean own-library build with `lake build --wfail`, then full `lake lint`; full pytest also checks the changed published Lean pages; include changed Wip endpoints explicitly |
| Python implementation, tests or dependencies | Affected test files/cases; use `uv run pytest -m 'not integration'` when a broad synthetic check is useful | One default full `uv run pytest`; Lean only if its inputs or generated assertions change |
| Canonical records, source data/crosswalks or generators | Relevant focused checks; regenerate outputs when needed | One full pytest; if generated Lean bytes change, also the Lean gate |
| Reader prose, site templates, styles or scripts | Prose lint and affected site tests; separate mathematical review for prose | Full pytest covers real strict and draft builds and links; inspect the changed rendering; Lean only if its inputs change |
| Study theory, facts, assumptions, spec, operators or witness recipes | Focused synthetic tests and small searches | Refresh the shared inventory and check changed candidate/witness/classification certificates once; also the applicable Python/Lean gate |

The default full pytest keeps every test. Its real-data checks cover canonical
validation, prose lint, the grid, every study, pinned differences and exact
freshness of all three generated Lean files. Its site fixtures build the real
publishing site in strict mode and the drafts site, including HTML/link checks.
Before that expensive gate, inspect new or changed Markdown links against the
actual content files. Derived properties have no separate proof page: link to
the existing premise or theorem. This inexpensive preflight catches missing
targets without rendering the site; it does not replace the real site checks.
Record this as the corresponding local content/generator/site gate instead of
immediately rerunning the equivalent standalone commands. Those commands remain
useful for regeneration, diagnosis and CLI changes. Inspect the pytest site's
saved output when possible; build separately if a different preview or deployment
artifact is needed. Python's source/freshness checks do not establish Lean proof
validity: compilation and lint are separate evidence.

The fast selector is an iteration aid, not a publication gate. Do not routinely
run it immediately before the full suite. Workers do not run the complete real
frontier, all-space report or either full site build after each lemma. Run the
default full suite once after a finished executable/content batch, rather than
once per worker handback. Keep both real site modes: they test distinct behaviour.

Preserve `lean/.lake/build` between normal edits. The clean gate deletes only
that own-library output, never the pinned dependency cache. Run `lake exe cache
get` when prebuilt dependencies are missing, not on every iteration. Prior clean
build and lint evidence remains valid for Python/docs-only changes when all Lean
sources, generated assertions, configuration and pinned dependencies are identical.
For endpoint lint after a targeted build, use `lake lint -- --no-build
TopologyByExample.Wip.<Endpoint>`: arguments after `--` reach the Batteries driver;
`lake lint Module` alone does not restrict it. Full lint remains required for
changed canonical Lean or lint configuration.

Standalone sparse certificates are not ordinary Lake targets: reissuing their
Lean commands recompiles their large proof terms. Refresh them for changed
mathematical inputs, not for prose, planning or implementation-equivalent proof
factoring. Reuse requires matching statements, recipes, canonical input digests,
generated source digests and Lean/Mathlib pin, with a recorded successful check.
Keep source-assisted search evidence separate from canonical proof inputs.

At a checkpoint the coordinator announces a canonical-input freeze and waits
for active targeted builds before cleaning our shared library output. A shared
build lock serializes that clean build/lint and worker endpoint builds. Workers
may continue writing owned Wip proofs or research; after the clean gate releases
the lock, focused Wip builds can resume while Python and standalone certificates
finish. They must not mutate the frozen canonical tree. Do not hold the shared
build lock throughout a standalone certificate compile: its outputs are isolated.
A returning parcel after the freeze goes into the next batch.

F1 delivered `tools/study_certificate_bundle.py --verify`. It checks generated
freshness, verifies dependency readiness and compiles the bundle's dependency
modules before classification into a controlled
output directory, rejects stale compiled artifacts, and records checked status
against the generated source digests, canonical input digests and Lean/Mathlib
pin. Its separate `verification.json` records checked status; the source manifest
remains `generated-unchecked`. Reading that manifest alone never establishes
verification.

The coordinator tracks running process handles, log paths and results. Never
start the same slow job again merely because it has not returned. Clean builds
and global lint have one owner; no worker clears shared build output. A failing
check triggers the relevant repair and affected reruns. A passing batch is not
retested without a subsequent change or unresolved concern. Record commands,
relevant input fingerprints (including dirty edits), pin, outcome and logs in
the handback; a matching HEAD alone does not establish unchanged inputs. Run
performance measurements without competing heavy jobs. CI remains an independent
publication check and deliberately builds our Lean library clean; push substantial
verified checkpoints, not individual lemmas. **CI is asynchronous follow-up, never
a barrier to further goal work after local verification.** On pushing, record the
commit and Checks/Pages run links, release the integration freeze and immediately
resume or dispatch the next ready parcel. Check status at natural checkpoints
(worker handbacks, later pushes and final handoff). Do not use a blocking CI watch,
idle polling loop or duplicate local tests to fill the wait. A failure prompts
log inspection and an appropriate repair; pause only work depending on the failed
result while unrelated work continues. Report the last observed status honestly,
including pending at handoff; do not keep the session idle solely for CI. Commit
plan-only follow-ups locally and include them in the next substantial push.
Remove superseded
staged implementations at promotion and retain research/evidence links.

Commit coherent parcels with explicit paths. The former handoffs' one-time
pause/worktree/local-merge restrictions describe their old sessions; the current
repository instructions govern integration and verified publication. Do not
create additional independent chats, branches, upstream submissions or repositories.
Final completion of the combined goal requires all three contracts above, local
publication checks and an honest record of CI status; a pending run is not a
reason to hold up work or handoff. Known failures must be resolved or explicitly
reported. Finishing one workstream or exhausting the easy cases does
not complete the goal.

## Maintaining this plan

This file is the priority and ownership ledger. `scope.json` preserves literature
requirements and per-item evidence; the book item audits preserve exact source
coverage; immutable batch notes retain validation. Update those records once per
integrated batch. The roadmap is a short current-state entry point, not a replay
of every intermediate lemma. New briefs name the exact requirement IDs, current
reusable interfaces, expected versus verified claims, exclusive paths and the
complete deliverable. Start a major package with a prerequisite/effort assessment
and a recoverable proof milestone, then keep its worker on the substantial parcel.

This plan was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
