# Roadmap: state and outstanding work

Status: **maintained**. Unlike the other files under `notes/`, this one is kept current: update it whenever a batch
is integrated or a plan changes. Read it after [`AGENTS.md`](../AGENTS.md). Written 2026-11-30, after batch 3 of
grid completion was pushed. Every count below was checked against the repository at commit `e22e64b`.

Book-space integration is paused at the owner's request on 2026-12-01.
The wrap-up and remaining scope are in
[`plans/remaining-book-spaces.md`](../plans/remaining-book-spaces.md). See
[`book-space-integration.md`](grid-completion/book-space-integration.md) for the active scope and
[`session-handoff.md`](grid-completion/session-handoff.md) for the preserved work.

Previous migration checkpoint: see
[`session-handoff.md`](grid-completion/session-handoff.md) for the preserved
parcels, verification status, and remaining proof gaps.

## 1. State

Full-inventory work in progress: 247 spaces, now including an explicitly chosen
first-category Bernstein connected set and the countable real box product,
all fourteen closure–complement subsets, the compact closure, four finite interval sums
and three closed-ray sums from Example 32, Bing’s Example G, Michael’s subspace,
Tangora’s connected space, the special Luzin set
and three further real-line subsets from the book;
57 main and 21 secondary properties. All 61 book chart columns are represented
and analysed on the current spaces, with fifteen documented open cells. The box product
has a verified CH paracompactness theorem; seven ZFC normality and covering questions
are recorded explicitly, distinguishing the literature problem from the weaker questions
whose answers were not found in the search. Missing source
spaces remain to be integrated. Novak's involution construction is integrated
locally with 56 unconditional properties and a proved CH nonnormality theorem.
Its remaining ZFC normality cell is an explicit question with the limits of
the literature search recorded; no independence claim is made. The clean build, lint, all 664 Python tests, generator checks, content validation
and strict site build passed. Checkpoint `88beb94b` is published, with passing
Checks and Pages workflows (see
`notes/grid-completion/book-space-integration.md`). The historical checkpoint below predates this work.
Current execution details are in `notes/grid-completion/full-inventory.md`.
Pseudo-arc chain infrastructure is now in Wip, with a passing endpoint build
and lint; its actual crooked-refinement construction remains. Source audits
are recorded in `staging/theory/pseudo-arc/research.md` and
`staging/theory/miller-biconnected/research.md`.

The authoritative counts come from the tools, not from this file:

- `uv run python -m topology_by_example.content check`: properties, spaces, operators, theorems, axioms, slices,
  the grid's cells by value and status, each study's rows, and the pinned source differences.
- `uv run python -m topology_by_example.remaining --all`: per-space progress, the staged spaces, and every source
  space not yet imported.
- `docs/agents/state.md`: what each study, phase and batch built (spaces, theory, Lean files).

At commit `e22e64b` (2026-11-30, "Batch 3: finishing pass", pushed to `main`; the Checks and Pages workflows passed):

| | |
|---|---|
| grid | 183 rows × 44 main properties = 8,052 cells: 8,047 Lean-verified (six of them independent of ZFC, each case in Lean) and 5 open, each asked by a recorded open problem |
| pages | 168: 156 spaces with a page each, and 12 families whose 27 member rows share their family's page; 22 space groups |
| properties | 44 main, 22 secondary |
| theorems | 629, all Lean-verified: 209 implications, 274 transfers, 145 general, 1 characterisation |
| operators | 6: sum, product, countable power, one-point compactification, closed extension, open extension |
| studies | 6, all published (`content/slices/`) |
| axioms beyond ZFC | 2: CH and 𝔱 = ℵ₁ |
| open problems | 4: Nyikos's Problem 1 and Vaughan's question (from the literature); the complete normality of the Franklin–Rajagopalan space and the normality of its countable power (our own) |
| pinned source differences | 26 (21 grid cells, 5 differences of a study from π-Base's projected theory) |
| source spaces not imported | 57 by `remaining --all`: 46 π-Base spaces, and 11 generic book examples (#5, 12, 16, 32, 33, 34, 39, 110, 134, 137, 138) that are constructions or collections and need no page |
| staged | 1: the wheel without its hub (§3.2) |

## 2. Current phase: complete the grid

**Literature goal handoff (2026-12-01):** paused by the owner, who requested a local merge into main. The [remaining-work plan](../plans/literature-integration-remaining.md) preserves the full shortlist and records overlaps with main’s independent ordinary Erdős and Novák work. Historical checkpoint text below remains unchanged.

**Expanded-literature integration: historical checkpoint record (2026-12-01), superseded by the paused handoff above.** The full [execution ledger](literature-integration/README.md) covers all 34 shortlisted space/family entries and 27 theorem packages. P-space foundations, permanence and Lindelöf results now have 25 theorem pages in the task worktree; realcompactness and compact-factor pseudocompactness have also been integrated. The MAD Ψ-space now has full proofs, all 57 main properties settled, and three accompanying theorem pages in that worktree; checkpoint details are in the execution ledger. The Stone–Čech remainder has also been added to that worktree with all 57 main properties settled and four result pages; its clean build, lint, full tests and site checks have passed. The Stone–Čech structure package now also has the general theorem that every infinite closed subset of βℕ contains βℕ, with full checkpoint results in the execution ledger. Misra’s E₀ and its closed Urysohn subspace are now integrated in that worktree with all 57 main properties settled, including their CH-dependent cardinality comparisons. Their clean build, lint, full tests and strict site checks passed; S25 is verified, while the connected Eω construction remains in progress. The [attachment audit](literature-integration/misra-omega-plan.md) records a formal obstruction to the printed induction step and an explicitly different all-pairs alternative. The alternative now has a proved nontrivial connected Hausdorff P-space limit of cardinality aleph one, with an explicitly distinguished staged definition. The all-pairs alternative is now integrated in the worktree with all 57 main properties settled, six result pages and two supporting theorems. Its clean build, lint, content/generator checks, all 658 tests and strict site build passed; the database has 221 spaces and 815 theorem records. The printed sparse-pattern recursion now also has a complete standalone Lean obstruction: a nonconstant continuous Boolean function on its limit. Its source-correspondence audit and public theorem are now integrated; clean build, lint, content/generator checks, all 658 tests and the strict site build passed (221 spaces, 816 theorems). S04 remains in progress for a full space/family database analysis of the original sparse limit; the all-pairs alternative remains distinct. A further standalone sparse-profile checkpoint proves Hausdorffness, closed stage embeddings, cardinality aleph one and the Urysohn, countable-paracompactness, countable-compactness and ccc obstructions; both new modules build without warnings and pass environment lint. Further standalone proofs now give metacompactness and closed nowhere dense stages, hence meagreness, with warning-free builds and environment lint. A further standalone construction gives an unbounded continuous real function for every injective parameter and rules out pseudocompactness; its build, lint and axiom checks pass. An endpoint-orientation mismatch in the sparse recursion has been corrected and checked against the source: successor pairs retain their order and enumeration pairs reverse. Four explicit endpoint lemmas now pin those formulas. The clean library build, full and staged lint, content/generator checks, all 658 tests and strict site build pass after the correction. The concrete enumeration e(α)=ω·(1+α) now has a staged strict-monotonicity, exact-range and inverse-index proof, with the nonzero-limit convention explicit, and a concrete sparse limit type. Failure of local connectedness is now proved for every sparse parameter, with warning-free standalone builds, lint and axiom checks. Semiregularity is now proved by clipped regular-open extensions, with standalone build, lint and axiom checks passing. Total disconnectedness is now proved using global Boolean separators of fresh points from preceding stages, with standalone build, lint and axiom checks passing. The fresh deduction calculation settles all 57 main properties from proved seeds and existing cardinality theory in both CH cases. The complete sparse profile is now integrated with 14 direct value records and seven result pages, following a separate exposition review. Both CH-case signatures differ from every existing space. Clean build, full lint, content/generator checks, all 658 tests and the strict site build pass (222 spaces, 816 theorem records, 1,572 site pages); rendered links and source notes are checked. S04 is verified in the worktree, with the sparse and all-pairs constructions explicitly distinct. Gillman–Jerison’s Λ is integrated in the task worktree with all 57 main properties settled from 12 direct values, 13 result pages and four supporting theorem pages. Its signature differs from all 222 preceding spaces under CH and under its negation. Twenty Lean modules were promoted. The separate exposition audit passed. The clean warning-free Lean build, full lint, content validation, both generator checks, all 658 Python tests and strict site build passed. The site has 1,597 pages; all 515 local links across the new space and four theorem pages resolve, including 30 Lean proof links. The database has 223 spaces and 820 theorem records, with the same seven open cells and 72 pinned source differences. No merge, push or deployment was performed. S03 is verified in the worktree. S01 (complete Erdős space) now has standalone proofs of completeness, total disconnectedness and separability for the reciprocal-coordinate ℓ² model; build, environment lint and axiom checks pass. The source-closure identification and absence of isolated points are now also proved, with standalone build, lint and axiom checks passing. The homeomorphism with its square is now also proved by coordinate splitting and norm bounds, with standalone build, lint and axiom checks passing. The monotone-convergence and least-denominator coordinate lemmas for the dimension argument now also pass standalone build, lint and axiom checks. The recursive boundary contradiction now proves failure of zero-dimensionality, with warning-free build, lint and axiom checks passing. The upper-bound parcel now proves small inductive dimension exactly one via zero-dimensional spheres and ball frontiers; both new modules pass build, lint and axiom checks. The complete standalone profile now settles all 57 main properties from six direct facts, with a new signature in both CH cases; build, lint, exact profile assertions and axiom checks pass. The space is now staged with six direct values, seven results and five supporting theorem pages; the separate exposition audit, source-link check and actual generated Lean assertions pass. Complete Erdős space is now integrated and verified: clean build, full lint, all 658 tests, content/generator checks, strict site build and all 561 rendered local links pass. The database has 224 spaces and 825 theorem records; the site has 1,613 pages. S01 is verified, while T14 remains in progress for ordinary Erdős space; see the [construction plan](literature-integration/erdos-plan.md). The remaining scope is preserved in the handoff plan. These historical checkpoints were developed and verified in the task worktree; reference copies remain in the main repository.

**Study paused for handoff:** the owner requested a wrap-up and merge into main.
The remaining work and resumption instructions are in
[`plans/connectedness-separation-study.md`](../plans/connectedness-separation-study.md).
The refined Erdős dispersion construction is proved in `Wip/` but is not yet
promoted or counted in the study inventory.

**Parallel study authorised 2026-12-01:** the owner requested the 28-property
connectedness/separation/covering study in a separate worktree while grid completion
continues on `main`. This is an explicit exception to the sequencing rule below.
Scope, initial results and integration checkpoints are in
`notes/connectedness-separation-study/research.md`. The latest study checkpoint
formalizes the Hausdorff path-to-arc implications and the zero-dimensionality
and complete metrizability of scattered metrizable spaces. Its inventory has
395 verified full patterns among 1,077 canonical candidates, with 123 minimal
unresolved triples, after adding the complete dyadic Erdős space, the
cocountable fibre attachment, the complete Erdős dispersion space and the
continuum real power, followed by the Bernstein connected set from main and
the collapsed Erdős dispersion space and the Erdős norm-graph extension. Canonical and
source-assisted candidate covers agree. The checked numerical certificate proves
395–1,077. Main through the Novak-space integration at `88beb94b` is merged;
its ZFC results do not change the study counts. The norm-graph
extension has all 57 main properties settled, and its clean build, lint, content
validation, generator checks, strict site build and Python tests (708 passed,
one skipped) pass. The collapsed
Erdős space has all 57 main properties settled; its clean build, lint, content
validation, generator checks, strict site build and Python tests (708 passed,
one skipped) pass. The complete
metrizable locally connected ⇒ locally path connected theorem is now integrated,
removing five candidates. Its clean build, lint, content validation, strict site
build and Python tests (708 passed, one skipped) pass. The historical progression
below records earlier checkpoints. The study worktree now includes
the eventually-zero real sequence space (222 spaces there), settling three more
study patterns and bringing verified coverage to 304. Registering the already-proved global
arc cardinality obstruction raises this to 317. Main through `0f7e9a0` is
integrated. Six further construction recipes and the open-extension biconnectedness
reflection theorem brought verified coverage to 342; the latest main integration
raises it to 345. Re-evaluated full and heuristic construction searches raise
it to 353. Recipe validation now checks transitive axiom requirements and
operator arities before counting witnesses. The refreshed frontier has no
unresolved pairs, 210 canonical unresolved triples and 181 when the searched
source evidence is included. A Lean-checked sparse candidate-cover framework
is in place, and its concrete encoded-theory certificate passes the kernel.
The latest main integration raises verified coverage to 367 patterns. The generated
certificate now proves coverage for actual topological spaces in Lean. The refreshed full
row certificates prove between 370 and 1,206 realised patterns in `Type 0`, with
standard-axiom audits. A sound sparse classifier is in place; further classification
and the publication interface remain in progress. A further certified product
witness raises coverage to 368. The point attachment to the Knaster–Kuratowski
fan now has its full grid proved and is integrated. Together with its product
with the indiscrete naturals it raises coverage to 370 patterns and settles
22 triples, leaving 188 canonical and 159 source-supported
minimal unresolved triples. Main through `4757139` is integrated; the additional
spaces leave full-pattern and frontier counts unchanged (102 named patterns).
The Hausdorff path-to-arc theorem and its local consequence are now integrated,
reducing canonical candidates to 1,087 and the minimal triple frontier to 178.
The source-supported frontier remains 159. The study remains incomplete.

**Scope expanded by the owner on 2026-11-30:** complete all 61 book chart columns
on the union of the existing spaces, Steen–Seebach examples and the pinned π-Base
spaces. The former 44-property first pass below is historical scope, not the
completion target. Include the nine deferred topological properties and all four
cardinality predicates; bundled separation columns may be explicit conjunctions.
Additional π-Base properties are outside this goal. The owner reaffirmed on
2026-12-01 that these wait until the book properties are in place and fully
analysed; a later phase may select a large subset rather than all of them. See
`notes/grid-completion/full-inventory.md` for the current execution record.


**No new study until the grid is complete.** The current phase imports every space of π-Base and of the book that we
lack and settles every cell, basics first rather than exotic witnesses; cells that cannot be resolved become recorded
open questions. Spaces matter more than properties: the first pass covers all spaces against the book's chart
properties. The plan and its sizing are in `notes/grid-completion/plan.md` (with `spaces.csv`, `spaces-hand.csv`,
`cells-*.csv`); each batch has its own directory `notes/grid-completion/batch-N/` (research note, parcel briefs,
hand-back summary). Batches 1–3 and the property phase are integrated (status lines in `plan.md` §5).

Governing decisions (details in `docs/agents/design.md`):

- **The property set of this pass** covers all 61 book chart columns, including the cardinality
  predicates and the nine previously deferred topological properties. Bundled separation columns
  may be explicit conjunctions. The original 44-property scope in plan §1 is superseded.
- **Families**: one page per family, one grid row per member; only enough of the parameter range to populate each
  distinct row (a sufficient hypothesis per member, not a classification of the parameters).
- **Homeomorphic spaces share one row and page**, even when the homeomorphism is unproved; a notable special case of
  a family may have its own page when it has substantial material of its own.
- **Open cells are acceptable** when each is asked by a recorded open problem; a result known in the literature but
  not yet formalised gets a serious Lean attempt instead.
- **Obvious or folklore results still get proper pages**, never presented as new.
- The phase runs without sign-off on each batch: announce the batch's contents and proceed; the owner gives
  feedback from the published site.

## 3. Next: smaller follow-ups, then batch 4

The owner confirmed on 2026-11-30 that the smaller follow-ups in §4 take priority, to keep
the project in good working order before batch 4. The identification and minimality of the
minimal Hausdorff topology have now been formalised (`notes/minimal-hausdorff/research.md`).
The remaining follow-ups are listed in §4. Batch 4 remains the next grid-completion batch.

### 3.1 The 46 source spaces

Classified in `notes/grid-completion/batch-3/research.md` §7 (with the plan's §5.2 table for batches 4 and 5); about
46 rows, so the import ends at about 230 rows, with about 12 rows likely to keep open cells or need conditional
cases. The groups (π-Base ids; book numbers where the book has the space):

| group | spaces | what it needs |
|---|---|---|
| powers of size 𝔠 and products with them | [0, 1]^𝔠 (S103, #105), ω^𝔠 (S101, #103), ω^(2^𝔠) (S222), ω₁ × [0, 1]^𝔠 (S104, #106), long ray × [0, 1]^𝔠 (S173), the Helly space (S105, #107) | a proposed unary operator `continuum-power` (research §3.2: transfers copied from `countable-power` where they hold for any index set, plus separability by Hewitt–Marczewski–Pondiczery and the failure of first countability); A. H. Stone's non-normality of ω^ω₁; [0, 1]^𝔠 not completely normal, not sequentially compact |
| corkscrews | Tychonoff corkscrew (S88, #90), deleted Tychonoff corkscrew (S89, #91), Thomas corkscrew (S92, #94), Hewitt's condensed corkscrew (S90, #92) | the plank-gluing construction; the sources disagree on S88's compactness cells; S90 has 12 cells neither source settles |
| countable connected spaces | Gustin's sequence space (S122, #125), Roy's lattice space and subspace (S123, S124; #126, #127) | the machinery of batch 3's Golomb and Kirch spaces, with heavier combinatorics |
| spaces built under CH | the two Luzin sets (S147, S148), Miller's biconnected set (S128, #131) | rows with `requires: [ch]`, using the existing `ch` axiom |
| box product | the countable box product of ℝ (S107, #109) | normality and paracompactness are open in ZFC (true under CH, and under 𝔡 = 𝔠): open cells asked by an open problem, with a conditional case under CH |
| a join on ω₁ + 1 | the join of the cofinite and a modified closed-ray topology on ω₁ + 1 (S211) | five cells neither source settles; path connectedness may depend on whether ℵ₁ < 𝔠 |
| Bernstein-type sets | Bernstein's connected set (S121, #124), Brian's stack of Bernstein sets (S171) | transfinite constructions of length 𝔠; S121 has 12 cells neither source settles |
| hard ZFC classics | weak topology on ℓ² (S21), Erdős space (S142), pseudo-arc (S127, #130), Tangora's space (S130, #133), Duncan's space (S132, #136), Bing's Example G and Michael's subspace (S136, S137; #142, #143), Novak space (S109, #112), Rudin's Dowker space and its Hewitt realcompactification (S138, S208), Rudin's nonmetrizable manifold (S197), Pol's space (S174) | research-level constructions or hard theorems |
| recent and obscure | Gao's space (S100), van Douwen's space (S161), Misra's space and subspace (S177, S178), σ(ω₁+1)^ω (S181), KP Hart's space (S183), Kannan–Rajagopalan–Hart (S172), the Peng–Wu group (S179), Solomon's space (S180), Cohen's modification (S207), lexicographic [0, 1]^ω and ℤ^ω₁ (S212, S214), the Mysior plane (S215; not our Mysior's space), the Ellentuck topology (S223) | papers to read; several have many cells neither source settles |

Suggested opening (research §7): the Mysior plane, Erdős space, Duncan's space, the two lexicographic orders, the
Ellentuck topology and Cohen's modification (one or two parcels), and the CH rows. Start the batch as batches 2 and 3
started: `remaining --all --format json`, a research note choosing the batch and marking claims verified or
expected, parcel briefs (`docs/agents/working-method.md`).

### 3.2 The wheel without its hub

Book #132 / π-Base S000129 is now integrated, with its actual generated topology
and all 45 current main properties settled. The complete metric model, local path
connectedness and closed discrete circles are proved in `Spaces/WheelWithoutHub.lean`.
Independent mathematical review passed. Additional book-column proofs are being
prepared separately; integration of the current main row does not complete the
expanded 61-column target.

## 4. Smaller follow-ups from batch 3

Each was checked against the repository on 2026-11-30.

- **Completed: Python performance maintenance.** After the minimal-Hausdorff follow-up,
  the owner requested faster development checks. Constructed-expression caching, early
  completion of derivation selection, compiled frontier candidate screening, shared draft
  builds, cheaper Lean highlighting and batched identifier matching reduced the observed
  full-suite runtime from 529.51 to 170.65 seconds. All 639 tests pass, with ten added
  regression cases and no removed coverage. Benchmark conditions and remaining costs are
  recorded in `notes/python-performance.md`.

- **`nonempty` conditions.** 18 older rows (none from batch 3) have no established `nonempty` condition, so theorems
  that need it do not apply to them or to constructions over them: `appert-space`, `double-arrow`, the four
  Franklin–Rajagopalan rows (`franklin-rajagopalan-space`, `-plus-compactification`, `-power`,
  `-power-plus-compactification`), `free-ultrafilter-topology`, `indiscrete-pair-closed-extension`,
  `indiscrete-pair-open-extension`, `k-topology`, `omega-one-closed-extension`, `omega-one-power-closed-extension`,
  `prime-ideal-topology`, `rational-sequence-compactification`, `rational-sequence-topology`,
  `rationals-open-extension`, `single-ultrafilter`, `stone-cech-naturals` (found with `established_conditions`;
  `empty-space` rightly lacks it). The closed and open extensions are always nonempty (they add a point), but no
  transfer passes `nonempty` through them: a small general fix, then `lean: instance` or a witness for the rest.
- **Completed: the alias "minimal Hausdorff topology"** on `non-urysohn-space` (book #100,
  π-Base S000098) is now backed by two formal results. `MinimalHausdorff.homeomorph`
  identifies the independently defined ordered-column presentation with `NonUrysohn`;
  `NonUrysohn.minimal_hausdorff` proves that every coarser Hausdorff topology equals its
  topology. Both have result pages. The alias and cross-ids are retained.
- **Candidate general theorem pages** the parcels suggested (optional; add those that cost little and that a page
  already uses): almost discrete spaces are paracompact; Fort spaces are Fréchet–Urysohn; the fortissimo space on an
  uncountable set is not weakly locally compact; `SubmetrizableSpace.of_continuous_injective`; a continuous open image
  of a nonempty Baire space is of second category; continuous maps to Urysohn spaces identify points whose
  neighbourhoods have meeting closures; the collapse lemmas for T₁, normal, perfectly normal and paracompact;
  `scatteredSpace_of_continuous_of_finite_preimage` and `WithOrigins.seqCompactSpace`; the localized Baire lemma
  (plane topologies); the closed-projection-along-a-compact-set lemma (plane continua).
- **References left out** because they were not checked or the source is not in the bibliography
  (`data/sources/index.yaml`): Gillman–Jerison 6Q (Katětov's subspace; not in the bibliography), Math.SE threads (the
  finer topologies on ℝ), Engelking 4.3.24 (the small non-Hausdorff spaces; Engelking is in the bibliography, but the
  citation was not checked), Bing for the √3 construction of the irrational slope topology (unverified). Add any of
  them only after checking it, with the source in the bibliography.
- **Internal wording on the errata page.** The notes of the five pinned slice differences of the connectedness
  study (theorems about zero-dimensional spaces that π-Base lacks; `data/crosswalks/content--sources/differences.yaml`) end with "an upstream
  report is the owner's decision": internal wording that the site's errata page shows. Reword them as plain facts.
  (Recollection was "two older notes"; the repository has five entries with the clause.)
- **An awkward sentence in the long circle's proofs** was noticed in batch 3's checks and not fixed. Not identified
  here with certainty; candidates are the cross-page phrasings "As on the page proving that M* is not sequential"
  (`content/spaces/long-circle/locally-path-connected.md`) and "the map f shown continuous on the page proving that
  M* is path connected" (`results/closed-long-ray-quotient.md`). Fix in a prose pass, front matter untouched.
- **Lemmas that could be rehomed** (left where they are at integration): `totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl`
  in `Spaces/KnasterKuratowskiFan.lean` (to `Theorems/Disconnectedness.lean`; it uses a fan lemma), `t25Space_of_exists_closure`
  in `Spaces/ArensPlane.lean`, the general `AlexandroffDuplicate` in `Spaces/ConcentricCircles.lean` (or a
  `Theorems/AlexandroffDuplicate.lean`, then update the `lean:` fields of the two concentric-circles results), and
  the `DoubleArrow` lemmas in `Spaces/StrongParallelLine.lean` (to `Spaces/DoubleArrow.lean`).
- **The Alexandroff square's definition** explains in prose why its generating sets give the book's neighbourhoods;
  no Lean result backs that equivalence (the batch-3 summary flagged the paragraph for the content check). Confirm it
  is accurate, or prove the equivalence as a result.
- **The Lean stub written by `tools/new_space.py`** names Claude in its AI-disclosure paragraph; an agent of another
  system must correct it in the files it writes (or the generator could take the system's name as an option).

## 5. π-Base: what we have that it lacks

`notes/pi-base-gaps/` holds an analysis against the pinned snapshot, made before batch 3 was integrated (the 57 batch-3
rows counted as staged; they are all published now): **53 values** π-Base has no value for (34 traits on 20 π-Base
spaces would let its own theorems deduce all of them), **6 implications** of ours its theorems do not give (a seventh,
Baire ⇒ second category, fails only at the empty space), and **one correction**: the integer broom is not completely
normal (π-Base S000118 asserts it is; pinned, and recorded in the crosswalk's `upstream_corrections`). Regenerate it
before use (`notes/pi-base-gaps/README.md`). Any contribution upstream is made by the owner, never by an agent, and
none is planned.

## 6. Later, not scheduled

- **Expanded-reference mining (2026-12-01).** [Research shortlist](literature-mining/README.md): 34 space/family entries and 27 theorem packages from the expanded collection. Fifteen source-supported partial signatures were absent from the observed 208-space grid; these are research candidates, not proved additions. Includes direct constructions, conditional examples, existing-queue overlaps, and survey-only leads. Execution is now active under the expanded-literature goal above; recheck each candidate against the current grid before implementation.

- **Additional π-Base properties**, after the book columns are fully analysed: select from the roughly 175 π-Base
  properties outside the book's charts (selection games, homotopy and manifold properties, k-spaces and networks,
  the fixed point property, functional-analytic compacta, the fine structure of convergence, non-Hausdorff order
  theory). The grid rule applies to each: a new main property is settled on every space.
- **Cardinal invariants** (the aim's second half): each invariant a gives the property "a is countable", each pair
  a, b the properties a < b, a = b, a > b.
- **Modernised definitions**: the project uses the sources' definitions for now, calling out every difference from
  modern usage; adopting modern definitions may need new spaces, and contested definitions are the owner's to decide.
- **A proof of Anderson's theorem** (ℓ² ≅ ℝ^ω): welcome, not required.
- **Family pages for ordinals**: ω₁, [0, ω₁] (`omega-one-plus-one`) and the left ray topology on ω₁ have pages of
  their own outside the families (batch 1's reversible decision D2, `notes/grid-completion/batch-1/research.md` §5);
  the right-order family page already explains why none of its members covers the left ray on ω₁. Folding them into
  family pages was discussed; under the special-case rule they may keep their pages if they have material enough.
- **New studies and merges** come after the grid is complete, chosen with the minimal-unresolved-combinations tool
  (`python -m topology_by_example.frontier`, `docs/agents/tools.md`; run it per study or property group). Known
  candidates: merging the separation study with the countability and compactness studies (its sizing,
  `notes/separation-study/research.md`, found many combinations depending on ◇, 𝔭 > ℵ₁, SH, MA or PFA; a merge only up
  to complete regularity is smaller); a merge of the connectedness study with properties that products do not
  preserve (Lindelöf, countably compact, normal), which will need witnesses combined otherwise than by products.
- **Operators for connectedness merges**: *bridged sums* (a disjoint sum whose pieces are then joined by copies of
  [0, 1], or by identifying points), and *path-connectifying* constructions: a hedgehog-like space over X (X × [0, 1]
  with X × {1} collapsed, X × {0} carrying the topology of X, distinct spines otherwise separated; neighbourhoods of
  base points should be uniform, U × [0, ε), to keep first countability and metrizability) and the ordinary cone,
  which are expected to preserve complementary sets of properties (unverified analysis). The non-Hausdorff,
  cardinality-preserving variant is the existing closed extension. The connectedness study's research
  (`notes/connectedness-study/research.md`) checked that bridged sums work for its properties.
- **Nyikos's Problem 1**: two earlier attempts by agents produced nothing usable; leave it unless the owner asks to
  revisit.
- **Tooling at scale**: `notes/grid-completion/plan.md` §4(e) lists what may not scale as the grid grows (the
  `frontier` enumeration, the single generated `ContentCheck.lean`, which could be split per space or batch).
- **Contributions by others**: the eventual aim is an open resource to which others add spaces, properties and
  theorems or settle open problems; contributions are not invited yet. Design every change so that such an addition
  is self-contained and checkable; the open problems and any open cells are the natural entry points.

## 7. Decisions only the owner makes

- Contested definitions (routine ones are made by the agent and reported).
- Any upstream contribution (Mathlib, π-Base), and when to talk to those communities.
- When to invite contributions, and the contributions policy.
- Rows whose independence has no clean consistency result in the literature, when one arises.
- Any change to the Mathlib pin, and any move to branches or pull requests.

Public authorship wording was delegated to the contributing agent on 2026-11-30, with the
requirement to acknowledge both Claude's original work and Codex's contributions. The README,
`lean/README.md` and About page now do so; existing file disclosures remain intact.
The owner also clarified that delegation to sub-agents is optional, rather than a required
part of the earlier Claude workflow; the agent guides now reflect this.

This note was written by Claude (Anthropic's AI model) and updated by Codex (OpenAI's AI model),
working under the direction of David R. MacIver, who reviews it and is responsible for it.
