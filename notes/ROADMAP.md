# Roadmap: current state and outstanding work

Updated 31 December 2026. Read this after [`AGENTS.md`](../AGENTS.md). For monograph-series
strategy and future volume prospectuses, see
[the monograph series roadmap](monograph-series-roadmap.md).

## Forcing

The [retrospective](forcing/retrospective.md) follows the question of how nice or nasty topology
can be from the first comparisons through the 101 profiles to the nine extremal examples.

The [forcing library](../lean/TopologyByExample/Forcing/README.md) realises all 101 assignments to the thirteen exact
[properties of a universe](#properties-of-universes), and contains Cichoń's maximum without large cardinals. The
[construction guide](forcing/topological-models/handoff.md) links the proofs for the further properties,
the current gaps and the commands for checking the model claims.

### Boolean completions

The [guide](forcing/boolean/README.md) describes the Boolean completions of the library, and
[another note](forcing/boolean/rodrigues.md) the arguments adapted from Vinicius de Oliveira Rodrigues.
Lean checks the density estimate, the capture theorems and the coverage of the model search.

1. **The density of a finite-support iteration.** [Theorem 16.4.12](forcing/boolean/rodrigues.md#how-large-a-dense-presentation-is-needed)
   is proved in [`FSFrame.dense_bound_of_size`](../lean/TopologyByExample/Forcing/Iteration/FiniteSupport/Density.lean).
   If the infinite ground cardinal $\kappa$ bounds the density of each iterand in every evaluation,
   the ground has a dense set of size at most $\max(\kappa,|\gamma|)$ at stage $\gamma$.
   The proof transfers check pairs back to finite functions and selects the earlier dense sets in the ground.
2. **Capturing families in the bookkeeping.** Once the generic is fixed, the [finite-support
   iteration](../lean/TopologyByExample/Forcing/Iteration/FiniteSupport/Families.lean) meets a whole small family
   of dense sets at arbitrarily late stages. The [countable-support
   argument](../lean/TopologyByExample/Forcing/ProperIteration/Families.lean) passes a family to the next suitable
   iterand on the same run. A [bound on supporting conditions](../lean/TopologyByExample/Forcing/Iteration/BoundedFamilies.lean)
   works uniformly over generics even at countable cofinality. For Cichoń's maximum,
   [each sufficiently late rectangle](../lean/TopologyByExample/Forcing/Cichon/Preparation/FamilySlot.lean)
   has a slot for the family of names, chosen before the generic assignment.
3. **Searching for forcing models.** The [constructor search](forcing/boolean/search.md) records ground
   hypotheses, witnesses, preservation, limit arguments and available density and symmetry results.
   [Coverage](../lean/TopologyByExample/Forcing/UniverseSpectrum/Search/Coverage.lean) proves that the search
   from GCH and a binary Souslin tree finds every matching profile among the 101. With the usual
   Cohen constructor hidden, Lean checks a
   [four-step reconstruction](../lean/TopologyByExample/Forcing/UniverseSpectrum/Search/Random.lean).
   The [test for names](../lean/TopologyByExample/Forcing/UniverseSpectrum/Search/Named.lean) uses dense
   homogeneity to restrict the profiles and a joint Boolean meet to keep the requests on one run.

### Shared forcing arguments

The [library guide](forcing/library-follow-ups.md) records the follow-ups to the overhaul.
It links the common tree measure and finite-support arguments, the uniform forcing formula
and selector, the shared limit argument for labelled fusion, and the countable-closure
and model constructions. It also lists where to find the shared definitions and lemmas.

## Algebraic topology, 27 December

The [survey](algebraic-topology/README.md) connects the library and
example spaces with the [catalogue questions](algebraic-topology/questions.md).
The [homogeneous curve theorem](../content/theorems/homogeneous-contractible-dimension-one-line-characterisation.md)
excludes eight assignments from the Polish study. See the
[inventory guide](algebraic-topology/verification.md) for coverage and reproduction.

### Compact connected CW-complexes, 29 December

The [compact connected CW study](../content/slices/compact-connected-cw-complexes.md)
now has 390 witnessed assignments among 391 candidates. Of the 22 gaps
in version 0.11.0, 21 required homogeneity, zero Euler characteristic
and fixed points for every homeomorphism. [TBE-OP-11643](../data/open-problems/solutions/TBE-OP-11643.yaml)
has a negative answer. A [compact homogeneous CW-complex of Euler
characteristic zero admits a fixed-point-free homeomorphism](../content/theorems/cw-compact-homogeneous-euler-zero-no-homeomorphism-fixed-point-property.md).
The [Euler criterion for isotopies](../content/theorems/cw-topological-manifold-euler-isotopy.md)
now covers all dimensions. In dimension three, [finite triangulation](../content/theorems/closed-three-manifold-triangulation.md)
and a [pairing of faces](../content/theorems/simplicial-three-manifold-matching.md)
give [arbitrarily small motions](../content/theorems/closed-three-manifold-motion.md).
See the [PL guide](algebraic-topology/pl-topology.md) for the proof and
the [source and licences](../lean/Moise/README.md) for the triangulation
library. The separate local question of cancelling a prescribed
[source and sink](../content/theorems/three-dimensional-prepared-removal.md)
is unnecessary for this argument.

The last [assignment](cw-complexes/remaining-profiles.md) asks for a
homogeneous homotopy torus admitting no compatible topological group law.
The [H-space theorem](../content/theorems/cw-compact-connected-h-space-euler-zero-no-fixed-point-property.md)
settles TBE-OP-11640. The [guide to the examples](algebraic-topology/examples.md)
and [work-in-progress monograph](../monographs/wip/compact-connected-cw-complexes/)
give the constructions, counts and remaining questions.

## Verified state on 21 December

The project has evolved from its initial counterexample catalogue into a Lean 4-verified library,
interactive query toolset, monograph series, standalone journal, open-problems desk, and internal
Tier-2 textbook lemma pool.

| Component | Current verified scale |
| --- | --- |
| Canonical spaces | **2,771** individual spaces and **38** parameterised families |
| Canonical properties | **313**, of which **273** are counted in the bounds (the others, K-analytic and the 39 dropped in December 2026, are marked `counted: false`) |
| Canonical theorems | **10,043** |
| Operators / axioms / consistency regimes | **106** operators / **27** set-theoretic axioms / **17** recorded joint-consistency regimes |
| Monographs & Journal | **15** monographs (5 numbered volumes, 10 WIP monographs) + **104** papers in `journal/`, including the [December series](journal-december/README.md) and [papers 95–104](compact-tests-and-actions/README.md) |
| Interactive query engine | Browser/WASM & CLI first-order engine (`rust/tbe-query-core/`, `find.html`) over the verified library |
| Open problems desk | **11,517** entries. The ledger has **6,579** solved, **230** merged, **493** with one side settled and **4,215** open without a partial award. |
| Lean 4 library (`TopologyByExample`) | **5,311** files outside `Wip/`, about **2.95M** lines |
| Experimental Tier-2 textbook formalisations (`lean/Textbooks/`) | **Engelking** Ch. 1–8 (88 files, ~159k lines, 8,636 decls; 0/29 bridges proved) + **Halbeisen** (68 files, ~96k lines, 3,318 decls; 1,113 of 1,898 items, unbridged), 0 `sorry`/axioms, not independently statement-audited |

The [theorem pipeline](../docs/theory-pipeline.md) checks potential implications
and named-space facts, recomputes the study and catalogue consequences and
emits Lean proofs. The [theory guide](../docs/theory-pipeline.md)
describes the commands. See the [measurements](theory-pipeline.md#closing-the-theory-and-testing-conjectures)
for counterexample screening and verification inputs. The [partial reasoning audit](theory-pipeline.md#how-far-partial-understanding-gets-us)
tracks exact and one-way deductions on the original 3,903 opaque questions.

### Monograph series status

1. **Volume 1 — *Separation, Connectedness, and Covering*** (`monographs/01-separation-connectedness-covering/`, `v0.5.0`, slice `connectedness-separation-covering`):
   - **Complete** classification of 30 central properties over arbitrary topological spaces.
   - 104 exclusion theorems leave **1,467** candidate profiles: **1,456** realised in ZFC and **11** conditionally realised under $\mathsf{CH}$ or a normal binary Souslin tree.
   - Supersedes the earlier 28-property incomplete seventh study and gives both metrizable biconnected profiles without dispersion points in ZFC (`Spaces/CantorTreeBiconnected`).
2. **Volume 2 — *Compact Hausdorff Spaces*** (`monographs/02-compact-hausdorff/`, `v0.26.0`, slice `compact-hausdorff`, `ambient: [compact, t2]`):
   - Classifies 28 cardinal, convergence, hereditary, Banach-space (Corson, Eberlein, Rosenthal, Valdivia), Stone-duality ($F$-space, extremally disconnected), and structural properties.
   - Of **598** candidates, **192** have unconditional witnesses (188 in the study and ten in `CompactExtraProfiles`, with six in both). Of the **270** other witnessed profiles, **217** have opposing exclusions in certified models, including nine additional cases via the [two-column principle](../content/axioms/cohen-two-columns.md) in the Cohen model. Products with the slalom compactum replace three Suslin-tree constructions. MA(ℵ₁) gives separability for radial ccc compacta and excludes three further profiles. This leaves **53** without a certified exclusion. Models of Dow and of Dow and Tall give **32** further exclusions, including eleven via radiality of completely normal compacta (`CompactRadiality`). This leaves **21** conditional witnesses without exclusions. Model certificates concern the hypotheses, with topological implications proved separately.
   - The separable continuum of `CompactOscillation` admits no nontrivial convergent sequence. Three pointed cones using it give unconditional connected profiles containing a copy of $\beta\mathbb{N}$.
   - All **136** candidates without certified witnesses have conditional exclusions. Of these, 130 use ordinary forcing models. The remaining six non-ccc completely normal Efimov profiles use Model 12 relative to a supercompact cardinal. The joint hypotheses of Model 12 also give sequentiality of countably tight compacta.
   - Reserving one terminal child at each split in the Fedorchuk system yields a large hereditarily separable sequentially compact space under diamond. The opposite implication uses MA(ℵ₁). LargeSequentialProfiles checks TBE-OP-4844 (former triple 7) and all twenty-four large, countably tight, sequentially compact profiles of weight at most the continuum, including the connected completely normal ones via the interval construction.
   - Triples 1 and 5 (TBE-OP-4522 and TBE-OP-4836) are independent, with a certified witness in the Cohen model. Dow's random-real model gives another, external one. The topological reductions in `SmallTightProfiles` and `SmallEfimov` cover fourteen complete profiles. Including published models gives **263** two-sided, **21** witness-only and **122** exclusion-only cases. Four triples still lack witnesses.
   - See [the v0.9.0 frontier audit](compact-hausdorff-study/frontier-audit-v0.9.0.md) and [the v0.3.0 handoff note](compact-hausdorff-study/handoff-v0.3.0.md) for historical progression.
3. **Volume 3 — [*Finite T0 Spaces*](../monographs/03-finite-t0-spaces/)** covers the classification of 32 properties of finite spaces.
4. **Volume 4 — [*Cardinal Functions of Topological Spaces*](../monographs/04-cardinal-functions/)** (v1.0.0)
   - All 15 functions appear on individual spaces and family members with proof links, bounds and unknowns. The 15 December audit found 10,315 exact values. All applicable values are known for 543 entries, including every family member. The [finite classification](https://topologybyexample.com/cardinals/index.html#finite) includes values without a countable minimum for all 26 finite examples and a realisability test.
   - The [web companion](https://topologybyexample.com/cardinals/classic-six.html) and the book use the same checked list of 2,854 orders. Exactly 304 occur under GCH. We have unconditional examples for 303. The simultaneous counts of 2,822, 2,850 and 2,854 have distinct hypotheses. See [the model arguments](cardinal-functions/spectrum/) for the two relative results.
   - TBE-OP-11191 asks for the remaining unconditional construction. TBE-OP-11192 covers the formalisation of the common ground model for the 32 high-power cases. TBE-OP-11193 through TBE-OP-11199 cover specific space calculations and model questions. See [the calculations](cardinal-functions/examples/).
5. **Volume 5 — [*Set-Theoretic Universes for Topology*](../monographs/05-set-theoretic-universes-for-topology/)** (`v1.1.0`, subsuming and replacing *Set Theory by Example*):
   - Backed by `lean/TopologyByExample/Forcing/` (over 7,100 files) and `lean/TopologyByExample/Axioms/`.
   - Leads with concrete topology and ZFC implications before developing forcing: proves exact translations for thirteen laws and reduces them to 101 admissible profiles; classifies both Pareto frontiers for sixteen laws (scores 1 and 10 at $2^{\aleph_0}=2^{\aleph_1}=\aleph_2$ without large cardinals); develops CTM forcing, Boolean completions, finite-support and countable-support proper iterations, supercompact cardinals, and Cichoń's maximum with its 512-model cube without large cardinals; realises all 101 profiles (including the eight guided-capture models) as the spectrum of a single Boolean forcing; settles 1,010 of 1,414 profile–law cells with 24 complete 27-law models; and synthesises forcing-driven resolutions across compact Hausdorff spaces, topological groups, Moore spaces and Dowker filters, selection principles and $C_p(X)$, and $\beta\mathbb{N}\setminus\mathbb{N}$ (see `Forcing/Certificates/Basic.lean` for the exact scope of the Lean 4 certificates).
6. **Work-in-progress monographs (`monographs/wip/`):**
   - ***Non-Hausdorff Topology and Domain Theory*** (`non-hausdorff-domain-theory`, `ambient: [t0]`) is [complete for all 27 properties](../content/slices/non-hausdorff-domain-theory.md). **There are 1,969 profiles with ZFC witnesses and four independent of ZFC.** The [quasi-Polish extension](non-hausdorff-domain-study/quasi-polish.md) distinguishes the four independent cases by compactness and coherence. The study includes formalisations of Hofmann–Mislove, Hofmann–Lawson, Xi–Lawson, Erné's ABC, Day–Kelly, Nachbin–Hochster patch duality and Kleene's fixed-point theorem. A [coherent core-compact Scott dcpo is sober](../content/theorems/coherent-core-compact-scott-d-space-implies-sober.md). Every [first-countable locally compact Scott dcpo is sober](../content/theorems/first-countable-locally-compact-scott-d-space-implies-sober.md) as well. This answers He's [Problem 4.6](https://arxiv.org/abs/2612.04077v1) affirmatively and excludes TBE-OP-6120, 6121, 6126 and 6127. See the [sequence argument and proof guide](non-hausdorff-domain-study/first-countable-scott-sobriety.md).
     The [Scott game notes](non-hausdorff-domain-study/scott-games/README.md) give, in ZFC, a
     bisequential locally compact Scott dcpo that is not sober. They show that sobriety of every
     locally compact Scott dcpo that is a W-space is independent relative to ZFC and equivalent to
     the universal convergent strong Choquet question. The extended profile
     counts there are separate trials.
   - ***Polish Spaces*** (`polish-spaces`, `v0.29.0`, `ambient: [completely-metrizable, separable]`): 31 properties, **2,317** candidates, **1,177** ZFC witnesses across all 6 dimension strata (closing discrete, scattered, zero-dimensional, linearly orderable and real-embeddable strata), formalising Herrlich, Brouwer, Alexandroff–Urysohn, Hurewicz–Tumarkin, Whyburn, Ungar/Effros, [countable dispersion and dimension in locally connected contractible spaces](../content/theorems/polish-locally-connected-contractible-dispersion-dimension.md), [countable dispersion under the fixed-point property](../journal/00081-polish-trees/article.md), clopen separators in CDH spaces and rigid attachments over bases with cut points, [open endpoint maps in path connected Polish groups](../content/theorems/polish-group-path-connected-implies-locally-path-connected.md), [recognition of the line at a cut point](../content/theorems/homogeneous-polish-cut-point-characterisation.md), [recognition of the line in dimension one](../content/theorems/homogeneous-contractible-dimension-one-line-characterisation.md), [strong 2-homogeneity for connected CDH spaces](../content/theorems/connected-polish-cdh-implies-strongly-2-homogeneous.md), [point swaps in homogeneous CDH spaces](../content/theorems/homogeneous-polish-cdh-implies-bihomogeneous.md), [arcs](../content/theorems/locally-compact-group-arc.md) and [Hilbert cubes](../content/theorems/locally-compact-group-hilbert-cube.md) in locally compact groups, Milnor's hairy ball, Keller's Hilbert cube homogeneity, Bing's pseudo-arc homogeneity, the [arcless frame](../content/spaces/arcless-frame/index.md), [doubles away from dispersion points](../content/operators/dispersion-double.md), [marked railway trees](../content/operators/marked-railway.md), [dispersion cycles](../content/operators/dispersion-cycle.md), [rigid trees of pseudo-arcs](../content/operators/arcless-attachment.md), [frame attachments](../content/operators/frame-attachment.md) and their [nowhere locally compact variants](../content/operators/pruned-frame-attachment.md), [compatible groups under countable dispersion](../content/theorems/homogeneous-polish-dispersion-admits-group.md), the [complete rationally branching tree](../content/spaces/complete-q-branching-tree/index.md), [repeated dense attachments](../content/operators/dense-attachment.md), Rubin–Schori–Walsh, Pol’s compactum, its [arcless resolution](../content/spaces/arcless-pol-compactum/index.md) and [Peano extension](../content/spaces/peano-pol-compactum/index.md), and [weak infinite dimension in products](../content/theorems/product-weakly-infinite-dimensional-countable-dimensional.md).
   - ***Biconnected Polish Spaces*** (`biconnected-polish-spaces`, `v0.2.0`). The [study](../content/slices/biconnected-polish-spaces.md) has **12 / 125** witnesses, including three profiles obtained with triple copies of rigid spaces.
   - ***Homeomorphism Groups*** (`homeomorphism-groups`, `v0.32.0`, `ambient: [t0]`): 23 properties of $\mathrm{Homeo}(X)$, **2,938** candidates, **2,300** ZFC witnesses and **638** unresolved candidates, formalising Arens's compact-open group theorems, Ford's strong local homogeneity, strong 2-homogeneity of connected compact metrizable CDH spaces, orbit and stabiliser obstructions, van Mill’s translation subgroup theorem and the structure of homeomorphisms crossing clopen partitions. The [85 minimal questions](homeomorphism-groups-study/obstructions.md) cover every remaining candidate, with examples for all 468 single-condition deletions. The spaces behind the solved questions are in the main library with their own pages. Next: prove the [43 proposed answers](homeomorphism-groups-study/informal-answers.md) to these questions. All 34 rigid profiles are realised. Both [van Mill’s group](../content/spaces/van-mill-boolean-group/index.md) and its [rigid puncture](../content/spaces/punctured-van-mill-group/index.md) have all 23 study properties settled.
   - ***[Weak Separation and Compact Subsets](../monographs/wip/weak-separation/)*** (`weak-separation`, `v0.2.0`) covers all 249 candidate profiles of 15 properties under diamond. There are 218 ZFC constructions and 10 opposite outcomes under diamond versus PFA with $\mathfrak t=\mathfrak c$ (relative to a supercompact on the latter side). The 21 remaining conditional profiles [reduce to four by finite sums](weak-separation-overnight.md).
   - ***Compact Connected CW-Complexes*** (`compact-connected-cw-complexes`, `v0.12.0`) studies 19 properties. There are **391** candidates and **390** ZFC witnesses. The one remaining profile asks for a homogeneous homotopy torus without a compatible group law. The fixed-point chapters cover H-spaces, isotopies of closed manifolds and aspherical examples distinguishing the two fixed-point properties.
   - ***Other Properties*** (`other-properties`, `v0.11.0`): 26-property merge of the six earlier smaller studies (**4,074** ZFC, **101** independent and **216** conditional out of **5,220** candidates).
   - ***Local Homotopy and Paths*** (`local-homotopy`, `v0.1.0`): 20 properties, **6,384** candidates, all with unconditional examples ([notes](local-homotopy-study/research.md)).
   - ***Homology and Networks*** (`homology-and-networks`, `v0.1.0`): 20 properties, **9,408** candidates, all with unconditional examples ([notes](homology-and-networks/research.md)).
   - ***Covers and Domains*** (`covers-and-domains`, `v0.1.0`): 20 properties, **3,336** candidates, all with unconditional examples ([notes](covers-and-domains/research.md)).
   - ***Sequences and Compact Covers*** (`sequences-and-k-covers`, `v0.2.0`): 20 properties, **20,736** candidates, all with unconditional examples. A second projection, with cardinality at most $\mathfrak c$ in place of strong zero-dimensionality, has between 20,464 and 20,592 combinations, exactly 20,464 if $2^{\aleph_1}>\mathfrak c$ and at least 20,512 if $2^{\aleph_1}=\mathfrak c$ ([notes](sequences-and-k-covers/research.md)). A third projection (`sign-separation-and-cardinality`) is settled for all **15,744** candidates, with **15,648** ZFC examples and **96** that occur exactly when $2^{\aleph_1}=\mathfrak c$.
   - ***[Local networks and π-bases](../content/slices/local-networks.md)*** (`local-networks`, no monograph): 10 properties, **72** candidates, all with unconditional examples ([notes](local-bases-and-stars/research.md)).
   - ***[Star covers and closed points](../content/slices/star-covers.md)*** (`star-covers`, no monograph): 10 properties, **162** candidates, all with unconditional examples ([notes](local-bases-and-stars/research.md)).
   - ***[Isolated points, clopen sets and real images](../content/slices/isolated-points-and-real-images.md)*** (`isolated-points-and-real-images`, no monograph): 16 properties, **22,260** candidates, all with unconditional examples ([notes](local-bases-and-stars/research.md)).
   - ***Compactness and Selection Games*** (`compactness-selection-games`, `ambient: [t0]`, no monograph yet): a draft study of 25 properties with **4,311** ZFC witnesses and **1,457** conditional ones among **8,272** candidates. The strategically $k$-Menger $k_1$-spaces failing $k$-Rothberger are classified for these properties. It is `in_progress` until it has a monograph draft, so neither the published site nor the bounds snapshots include it. See the [working note](compactness-selection-games-study/README.md) for the projections and the ranked obligations.

### Properties of universes

[Where would a topologist want to live?](forcing/topological-extremes.md) combines the original ten
questions and the thirteen exact translations. Among the sixteen laws there are seven maximal sets
of affirmative answers and two minimal ones. The [classification](../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/Extremes.lean)
gives joint hypotheses for each and the sharp scores of 1 and 10 at the same two powers.

[Combinations of 27 topological statements](forcing/universe-properties.md#combinations-of-all-the-properties)
which are independent of ZFC. All 101 assignments to the thirteen exact properties have
[models in Lean](forcing/universe-combinations.md). For the other
fourteen, the [matrix](forcing/topological-models/matrix.md) settles 1,010 of the 1,414 questions.
Of these, 599 follow from the rules and 411 have models of both signs. The
positive witness for A with large tower number and a Souslin tree uses a supercompact
cardinal. The other 1,009 answers need none. Including drafts checked by a second reader gives 1,012.
Run `uv run python -m topology_by_example.universes matrix --summary` for the counts by property.
For the [182 directed implications](forcing/topological-models/pairs.md) among the fourteen
topological properties the rules give F ⇒ J and F ⇒ Hp, and nineteen models refute 175 others.
The [terminal path model](forcing/topological-models/terminal-paths.md) gives A with ¬N under GCH.
The [larger continuum version](forcing/topological-models/higher-paths.md) gives K with ¬N.
The [conditional implications](forcing/topological-models/conditional.md) include $T ⇒ J$
when $𝔟=ℵ₁$, $Hp ⇒ J$ with a Souslin tree and $A ⇒ B$ when $𝔱>ℵ₁$.
Under GCH five properties remain
variable. Of their twenty implications, two follow and eighteen have countermodels.
The same answers hold under CH. Of the [forty signed pairs](forcing/topological-models/conditional.md#joint-values-under-gch)
under either assumption, two are impossible and thirty-five have witnesses.
A model of GCH with $N,A,B,Hp$ leaves just $F$ with each of $N,A,B$ to decide.
[Countable spread](forcing/topological-models/conditional.md#separability-and-countable-spread)
gives $K ∧ L ⇒ B$ when $2^{\aleph_1}>\mathfrak c$.
The [signed implication audit](forcing/universe-implications.md) gives 85 implications and 1,276
refutations from the Lean results, leaving 43 gaps up to contraposition.
Of these, 37 remain even with the drafts. The [triple audit](forcing/universe-implications.md#which-triples-are-missing)
leaves 809 unwitnessed, allowed triples with every pair witnessed, including drafts.
The [joint constructions](forcing/universe-principles/signed-triples.md) now have Lean
witnesses, including the coherent tree model with $L,V,F$ and the NSV tower model with $C,V,¬J$.
The [three covered-node iterations](../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/Nodes.lean)
give $¬L,¬Hp,O$ with $C$ or with either value of $D$ under $¬C$.
[Finite selections from a small nonmeagre set](forcing/universe-principles/clopen-cones.md)
give $Hp ∧ ¬M ⇒ E$. [First-countable separation](forcing/topological-models/first-countable.md)
gives $F ⇒ Hp$. Of 47,360 allowed assignments, 9,918 require splitting number above $\aleph_2$.
Twenty-four assignments have a single model witnessing all 27 signs.
[Weighted hits](forcing/topological-models/research.md#weighted-hits-in-2bq-and-6bq)
give countably compact dense systems with Borel's conjecture and an uncountable $Q$-set.
[Weak separation](forcing/topological-models/handoff.md#weak-separation-in-5q) gives the missing
negative witnesses for J in both Hechler $Q$-set profiles. Refined splitting
in the same extensions shows that B and J can both fail.
[Guided prediction](forcing/topological-models/handoff.md#prediction-in-the-absence-of-closed-partitions)
gives counterexamples to B in both models without closed partitions that retain a Souslin tree.
[One iteration for four principles](forcing/topological-models/handoff.md#four-principles-in-one-iteration)
settles 27 further questions across the profiles without uncountable $Q$-sets or Souslin trees.
A [separate iteration](forcing/topological-models/handoff.md#large-tower-number-without-martins-axiom)
gives A and B with large tower number, no Souslin tree and failure of Martin's axiom.
In both [large tower family models](forcing/topological-models/handoff.md#chains-and-colourings)
a chain meeting dense families gives T. The filling axiom yields Hp.
The [free set argument](forcing/topological-models/handoff.md#free-sets-with-a-small-bounding-number)
gives L for both powers of the first uncountable cardinal in 9S and 9XS.
[Ranked splitting](forcing/topological-models/handoff.md#splitting-with-countably-supported-codes)
gives counterexamples to B in six profiles using just $\aleph_1$ random reals.
[Martin's axiom with compact points](forcing/topological-models/handoff.md#martins-axiom-and-compact-points)
gives A without a supercompact cardinal.
[The ideal iteration](forcing/topological-models/handoff.md#ch-without-souslin-trees)
gives a complete assignment with CH and no Souslin trees, including a counterexample to B.
[A permutation tower with Q-set coding](forcing/topological-models/handoff.md#an-automorphism-in-5q)
gives the other sign of Tr for the Hechler profile with a Q-set and a Souslin tree.
[Induced automorphisms in a random extension](forcing/topological-models/handoff.md#tr-without-b)
give complete assignments with Tr, F and ¬B for both powers of the first uncountable cardinal.
[Labelled crossing with an NSV tower](forcing/topological-models/handoff.md#b-without-j)
gives B with ¬J under Martin's axiom.
A [moving list of reals](forcing/topological-models/orbit.md) gives $L$ with $¬A$ in
`realised_tower_qset_noTree`, with an uncountable $Q$-set and $𝔱=ℵ₁<𝔰=𝔠=ℵ₂$.
[Labelled towers](forcing/topological-models/labelled-towers.md) give $¬J$ in both
tower profiles with an uncountable $Q$-set and large splitting number. The model
with no Souslin trees also gives $L$.
A [permutation tower](forcing/topological-models/orbit.md#permuting-the-promises)
gives $¬Tr$ for both choices of the Souslin hypothesis in those profiles.
[Four more permutation towers](forcing/topological-models/handoff.md#permutation-towers-without-q-sets)
give $¬Tr$ without uncountable $Q$-sets or Souslin trees. Three of them also give
$L$ and $2^{ℵ₁}>𝔠$.
A [pruned forest](forcing/topological-models/handoff.md#small-splitting-and-large-bounding-in-the-power-gap)
gives $¬Tr$ with small splitting and large bounding in the power gap.
A [diagonal automorphism](forcing/topological-models/orbit.md#a-diagonal-automorphism)
gives $¬Tr$ with a small nonmeagre set, an uncountable $Q$-set and a Souslin tree.
A [forest with countable traces](forcing/topological-models/handoff.md#countable-traces-in-the-power-gap)
gives $¬Tr$ with a small nonmeagre set, no Souslin trees and $𝔠=ℵ₂<2^{ℵ₁}$.
[Covered nodes and refined splitting](forcing/topological-models/covered-forests.md)
give $¬L$ in four profiles and $¬B$ in two with the same power gap and no Souslin trees.
[Compact L-spaces with ladder uniformisation](forcing/topological-models/handoff.md#compact-l-spaces-with-ladder-uniformisation)
give $¬Hp$ and $¬L$ together in the plain S and power S profiles of 11 and 11P.
This settles $Hp$ in four more profiles. For 259 of the remaining questions one sign
is witnessed. For 145 neither sign is known.
Consult the matrix before using the [historical list of unfinished models](forcing/universe-unfinished.md).

### Artinian spaces

The [Artinian classification](artinian/README.md) covers all 312
properties, including the secondary ones. The 146,618,411 starting
candidates reduce to 3,909,554 by 98 named implications. The
constructions give 1,113,395 profiles in ZFC, 2,335,916 with
opposite outcomes in recorded consistency contexts and 460,243
equivalent to existence of a measurable cardinal. This includes
22,682 finite profiles, all realised in ZFC. Use
`python3 notes/artinian/classify.py` to check a key or to count
completions of a partial assignment.

### Partition topologies

The [partition classification](partitions/README.md) covers all 312
properties. Six implications exclude 627 of 1,327 starting candidates.
The 700 survivors comprise 212 ZFC examples, 381 independent profiles
using recorded consistency results and 107 requiring a measurable
cardinal, of which 13 also require failure of CH. Use
`uv run python -m notes.partitions.classify` with optional signed
property identifiers to look up completions and their cardinal conditions.

### The Baire property

[85 candidate theorems](baire/README.md) of the form "these two or three
properties imply Baire" are resolved: 79 are false in ZFC, 4 are true and 2 depend
on the axioms of set theory. Most combinations of main properties that do not yet
decide the Baire property are still open. The next step is to score further candidates
against these, starting with what the new spaces leave open.

### Finite spaces study

The new [finite $T_0$ study](finite-spaces-study/initial-search.md) has 32 coordinates.
A first mechanical search through nine points found 219 complete profiles across
202,681 posets. The current SAT theory leaves 3,992 candidate profiles without a
witness at that depth. Nine targeted constructions raise the witnessed total to
228 and cover the singleton gaps and every minimal gap through width four
involving only point-set, symmetry, and fixed-point conditions. The [exclusion
audit](finite-spaces-study/exclusion-audit.md) reduced the 3,983 unwitnessed
candidates to 2,092 with sixteen unconditional Lean rules, including the
double-overlap cover theorem, the bouquet and torus homology comparisons, and the
fixed-point-free symmetry rule.

The 23 projected properties (those not about the fundamental group or homology)
are settled in Lean. The theory allows 230 complete projections, all 230 are
witnessed (see [z3-search](finite-spaces-study/z3-search.md) and the
[gap diagnosis](finite-spaces-study/gap-diagnosis.md)), and every witness has a
Lean certificate (`lean/TopologyByExample/Slices/FiniteT0/Witnesses.lean`).
Fifty-two clauses proved valid for all finite T₀ spaces bound the count, so
exactly 230 projections are realised
(`TopologyByExample.FinitePoset.UpperBound.ncard_realisedProjections`). The
supporting Lean, all in `Slices/FiniteT0/`, includes the following:

- beat points and Stong's theorem;
- the Euler characteristic as an alternating chain count;
- deciders for seventeen coordinates on poset codes;
- search-tree certificates for fixed points and automorphisms;
- the Lefschetz fixed-point theorem for finite posets;
- the identification of rational singular homology with order-complex homology.

The last two prove that rationally acyclic finite T₀ spaces have the fixed-point
property. That rule and the 52 clauses are now in the exclusion export.

Over all 32 properties the same theory allows 2,320 profiles, of which 939 were
witnessed at the last count. That work continues in the
[full-property extension](finite-spaces-study/full-property-extension.md); those
witnesses are computed and have no Lean certificates.

### Open problems desk & literature infrastructure

- **Open Problems desk & Journal**. The catalogue includes 4,835 literature entries, 81 with both literature and classification provenance, 6,289 mined from classification gaps and 312 classification questions. See [the survey](open-problems-survey/), [the solution records](../data/open-problems/solutions/) and [the journal](../journal/).
- **Experimental Tier-2 Textbooks (`lean/Textbooks/`):** Consolidated bulk AI formalisations of Engelking (*General Topology*, Chapters 1–8; 0/29 bridges proved) and Halbeisen (*Combinatorial Set Theory*, 1,113 of 1,898 items; unbridged), built with `--wfail` in `.github/workflows/textbooks.yml` and indexed by `tools/lean_index.py` (not independently statement-audited).
- **Reference indexes:** The 2,828-entry textbook index (`notes/literature-index/README.md`) and wider 39,435-entry reference index across 47 sources (`notes/reference-index/README.md`; query via `uv run tools/reference_index.py find --text 'TERMS'`).

## Active priorities & next milestones

1. **Public visibility & site parity:** Keep the published site, `README.md`, monograph landing pages, Lean library browser, and space groupings aligned with the verified theory (including web pages for *Set-Theoretic Universes for Topology* and *Cardinal Functions*, interactive axiom/model tables, and direct links from `axioms/` to formal forcing certificates).
2. **Maturing WIP monographs toward numbered volumes:**
   - **Volume 2 (*Compact Hausdorff Spaces*):** Certify the external Dow and Dow–Tall models for the remaining conditional exclusions and resolve the 21 witness-only and 122 exclusion-only cases (including the four remaining triples without witnesses) in `v0.23.0`. See the [per-profile bounty index](compact-hausdorff-study/obstructions.md) and TBE-OP-11589 for the joint model behind fourteen published examples.
   - **Proposed volume (*Continua*, `ambient: [compact, connected, t2]`):** Build directly on Volume 2's compact Hausdorff machinery (see [monograph-series-roadmap.md](monograph-series-roadmap.md#3-volume-3-prospectus-continua-metric-and-non-metric)).
   - For *Polish Spaces* and *Homeomorphism Groups*, pursue the remaining cases using operator transfers, textbook theorems (`tools/lean_index.py harvest`) and targeted ZFC or conditional constructions. Promote *Non-Hausdorff & Domain Theory* when ready.
3. **Open Problems desk & forcing extensions:** Continue accepting and producing kernel-verified solutions in `lean/TopologyByExample/OpenProblems/Resolved/` + `data/open-problems/solutions/`, expanding `TopologyByExample/Forcing/` to fill remaining open cells in the 27-law matrix and frontier of *Set-Theoretic Universes for Topology* and support Type C independence proofs.
4. **Tier-2 textbook bridges:** Prove `Bridge.lean` equivalences in `lean/Textbooks/Engelking/` and `Halbeisen/` on demand whenever harvesting a theorem resolves a study candidate or open problem.
5. **Lipham spaces under V = L (owner, 2026-12-18; first pass done, paused):** groundwork for a
   complete theory of nondegenerate T1 biconnected spaces without a dispersion point, using ZFC
   and the formalised consequences of V = L. Every free unit literal is settled except
   `uniquely-homogeneous` (TBE-OP-11259) and the four properties the owner excluded; about 13,100
   pairs remain open, clustered on compactness and countability hubs. State, obstructions and
   next steps: [the programme note](lipham-spaces-study/vl-programme.md). Next: pick an owner-chosen
   pair subset; countable Hausdorff examples; lemma KL (TBE-OP-5173).
6. **Partial-profile policy:** Continue prioritising study-relevant coordinates for new spaces without forcing full-grid settlement; leave missing facts honestly as "currently unknown" and distinguish researched open problems from unformalised gaps.

### Later plans

- **Full cubes (paused 2026-12-22).** The largest set of properties on which every true/false assignment has
  a ZFC example has size between 34 and 42. The [frontier note](full-cubes/frontier.md) says where the
  search stopped and what is missing.
- **_Group Theory by Example_ companion (owner, 2026-12-11; not started).** An example-driven,
  Lean-verified companion on finitely presented groups: properties (finite, abelian,
  torsion-free, residually finite, Hopfian, one-relator, hyperbolic, amenable, linear, …), example
  groups with their own pages, and theorems relating the properties. The two projects share
  examples: every finitely presented group is π₁ of a finite space (via its presentation complex),
  so each group page can link its smallest known finite model and vice versa. Unlike the
  finite-space study, most of these properties are undecidable from a presentation (Adian–Rabin),
  so the aim is examples and theorems, not an algorithm. Begin after the finite-space study; seed it
  from the group examples the finite-space automation turns up
  ([problem backlog](finite-spaces-study/problem-backlog.md)), the existing Lean
  (`Wip/GroupTheory*.lean`: Baumslag–Solitar, Higman, amalgams; free-product torsion) and the
  automation's group rules (`tools/finite_t0_rules_*.py`). Position it against existing resources
  (e.g. the Groupprops wiki) after a literature check.

## Verification cadence

One full finishing gate covers each substantial integrated batch: `uv run pytest` (which includes canonical content validation, generated-Lean freshness, monograph generated-file freshness, and strict/draft site builds), `lake build --wfail`, and, when Lean inputs change, `lake lint -- --no-build` on the changed modules. Use `uv run pytest -m 'not integration'` for fast development checks. After local verification and a push, open a PR with auto-merge and continue unrelated work while monitoring CI asynchronously.

## Reference and historical records

- [Publication audit](publication-audit.md) records standalone paper candidates and citation findings.

- [Monograph series roadmap](monograph-series-roadmap.md): focused-category strategy and the *Continua* prospectus.
- [Unified completion plan](../plans/unified-completion.md) and [programme history](../plans/unified-completion-history.md): historical execution plan for the 28-property automation programme (batches 1–7, superseded by Volume 1's complete 30-property classification).
- [Study automation batch records](study-automation/): batches 1–7, dependency-bound proof reuse, connected long-plank pilot, and Miller support parcels.
- [Countable separator splitting](biconnected-polish-spaces-study/countable-separators.md) gives a ZFC counterexample to splitting a countable set into two parts whose deletions both leave a Polish space connected. The related notes on [descriptive complexity](biconnected-polish-spaces-study/descriptive-complexity.md) and [moving separators](biconnected-polish-spaces-study/moving-separators.md) treat restricted forms of TBE-OP-0169, which remains open in ZFC.
- [Biconnected CDH Polish spaces and dimension](connectedness-separation-study/cdh-dimension/README.md) records the library lemmas and the unresolved finite-stage question.
- [Conjecture 5 formalisation](connectedness-separation-study/conjecture-5-formalization.md) and [publication pass](connectedness-separation-study/publication/plan.md).
- [Literature requirements and credits](literature-integration/scope.json), [book item audit](grid-completion/book-construction-coverage.md), and [Example 32 details](grid-completion/book-32-coverage.md).
- [Earlier backlog](backlog.md), [project design](../docs/agents/design.md), and [historical phase inventory](../docs/agents/state.md).

---

This note was written by Claude (Anthropic's AI model) and updated by Codex (OpenAI's AI model)
and Gemini (Google's AI model), working under the direction of David R. MacIver.

The Homeomorphism Groups v0.23.0 update was written by Codex (OpenAI’s AI model) under the direction of Deklan Webster.

The updates on compact tests, marked spaces, composition laws and Scott sobriety were written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

The algebraic topology update was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.

The forcing update was written by Codex (OpenAI's AI model) working under the direction of Vinicius de Oliveira Rodrigues.
