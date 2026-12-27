# Pending candidate replay and proof obligations

The 11 December goal fixes the cohort at 660 distinct finite posets, using the local state at
`b1c16cdf`. The snapshot includes the reducer pool, the sampler pool and previously unresolved
sampler replay entries, and the two undecided neighbourhood examples and their reductions. It
recovers missing sampler records from the earlier adoption input. Every entry has a poset.
The snapshot, SHA-256 input manifest, replay script and journals are under
`work/finite-poset-study/goal/`. The journals retain the established coordinates and evidence
even for incomplete rows. A timeout counts as a pending evaluation.

The replay asks for a complete row without pruning by incumbent witness size. It uses a
separate, fixed copy of the witness table and core index. A later lineage pass can retain
weak-homotopy-invariant facts when it verifies a contraction or a deletion from a parent
whose full row is available. In that case the journal retains the parent, move and coordinates
used by the transfer. Independently re-evaluated computational improvements go into the
local reducer table through `adopt`.

The active queues are empty after deferring the one remaining candidate. The exact
[93-point space](../../content/spaces/finite-presentation-22851dff/index.md) is recorded with
partial results and links to four open problems. Simple connectedness and abelianness share
one entry because either answer settles both. The reducer excludes canonical digest
`22851dff2978daceba395f053e6679a22ad99dd6` from active search. The original
queue files are archived under `work/finite-poset-study/goal/queues-before-reconciliation/`,
and `resolution-summary.json` records the full computed rows and the remaining coordinates.
The completed rows added 435 beat cores and 340 weak cores to the reducer's index.
The new entries agree with all existing index facts for the same cores.

At the recorded checkpoint, 659 distinct candidates have complete computed rows. The
remaining candidate, `22851dff`, is a connected acyclic 93-point space. Its
two-generator, two-relator presentation has trivial abelianization, and the group
remains undetermined. `FiniteT0ReductionGroupPerfectCandidate` checks the trivial
abelianization on the recipe using the original relators and generator commutators,
and `Spaces.FinitePresentation22851dff` checks that the recipe presents
the exact space's fundamental group and that the space is integrally acyclic.
An independently checked row can still have proof obligations
in Lean.

The candidate still fits five allowed rows. The current witnesses for those rows have
149, 145, 70, 98 and 10 points. Three of the five would improve on existing witnesses.
The coset enumeration and representation searches have produced neither a completed
enumeration over the trivial subgroup nor a nontrivial image. Multiple ACE schedules
reached 120 million coset allocations. In 48 trials on twelve two-generator subgroups,
32 found index one and the rest exhausted the allocation or time budget. A permutation
search propagated both relators for every conjugacy type of the first generator in degrees
8 through 15 and found no noncommuting images. A search restricted to transitive actions
also found none in degrees 16 through 18. The group's triviality, commutativity,
finiteness, and torsion-freeness remain undetermined, along with the space's asphericity.
The literal relators and the published enumerations of short balanced presentations of perfect
groups were checked for an identification. The shorter census stops at total relator length 17.
The later paper reports enumeration through length 24 and gives selected presentations. No
classification of this exact length-21 presentation was found.
[Short balanced presentations of perfect groups](https://staff.itee.uq.edu.au/havas/sbppg.pdf)
and [Nice efficient presentations for all small simple groups and their covers](https://doi.org/10.1112/S1461157000001121).

## Examples resolved in this round

- The alternative 27-point candidate `749cf4fa210b` collapses to a two-dimensional
  simplicial complex with a small-cancellation presentation. Asphericity completes row
  `00000011000001000000100100100101`. The candidate has 101 comparable pairs, compared
  with 103 for the previous 27-point witness. For the exact order,
  `PresentationModel.Case749cf4fa.aspherical` checks this coordinate by deleting four
  comparisons. The inclusion has contractible lower fibres. The smaller order
  has 97 comparable pairs and 70 triangles, so its Euler characteristic is zero.
  The two relators say that one generator commutes with each of the other two.
  They satisfy C(4) and T(4), and `Case749cf4fa.product` identifies the original
  fundamental group with the direct product of the integers and a free group of rank two.
  In fact `Case749cf4fa.row` and `row_aux` prove the same 32 coordinates for both
  orders. Principal ideal and filter sizes, followed by comparisons with the points
  already distinguished, force every automorphism to be the identity. Both orders
  admit the same fixed-point-free map onto a four-point crown. Each relator has
  zero exponent sums, so the presentation calculation gives free integral homology
  of ranks three and two in degrees one and two. Higher homology vanishes.
- A second 27-point candidate `2e5e1768c625` also collapses to dimension two. Its
  simplified presentation has relators `abAB` and `AbaBcBC`, with uppercase letters
  denoting inverses. After attaching the first relation, the second attaching loop is
  homotopic to `cBC`. Elimination gives a free group of rank two and leaves a sphere
  summand in the presentation complex. This proves torsion-freeness and disproves
  asphericity. Lean independently checks the rank-two free fundamental group of the
  exact 27-point code and uses its Euler number to rule out asphericity.
  [Hatcher, Algebraic Topology, Proposition 0.18][hatcher]
- The 65-point sample `4aba8e28` has fundamental group `ℤ² ⋊ ℤ`, with the generator of
  the infinite cyclic factor acting by an automorphism of order six. The resulting
  rank-three free abelian subgroup obstructs asphericity in dimension two. Lean checks
  the exact poset, group presentation, torsion-freeness and obstruction.
- The 52-point sample `2f2da69a` has a presentation obtained by attaching a circle to a
  Klein-bottle complex along an infinite cyclic subgroup. A Nielsen change exposes the
  two injective attaching maps. The replay resolves asphericity and torsion-freeness.
  Lean checks the presentation's isomorphism with the amalgam and its torsion-freeness.
  `PresentationHomology.Examples.pending2f2da69a_aspherical` also checks asphericity
  on the exact poset. Its 52 vertices, 212 edges and 160 triangles give the required
  Euler characteristic zero.
- The 69-point sample `2137f244` has a fundamental group that is the direct product of
  the binary icosahedral group and a cyclic group of order eighteen. Lean checks the
  changes of generators, order 2160, and the resulting failure of asphericity on the
  exact space.
- All fifteen candidates built from the Higman model have complete computed rows. Checked
  beat deletions give seven distinct cores. Computed Tietze certificates identify each
  core's fundamental group with Higman's group. All seven have Euler characteristic three,
  and Lean proves that a finite aspherical model for that group must have Euler
  characteristic one. `FiniteT0ReductionHigmanCore816a` and `FiniteT0ReductionHigmanCore02d`
  check the group and Euler obstruction on two exact 296-point cores. SAT establishes
  the fixed-point property on these cores. Failed-image propagation also refutes a
  fixed-point-free map on core `02d4159672`. A dependency slice reduced the trace from
  5,066 to 4,815 probes. `FiniteT0ReductionPendingFPPWtw02d` checks the compressed
  trace in Lean and proves the fixed-point property on the same exact code.
  A common proof now covers all forty choices of a contracted edge on the four
  crowns in the first wing. It proves the [fixed-point property](../deferred-proofs/higman-fixed.md),
  computes the [fundamental group](../deferred-proofs/higman-groups.md) and gives the
  [Euler obstruction](../deferred-proofs/higman-obstruction.md) for each resulting order.
  The tables for `816a326bc5` and `02d4159672` are isomorphic to contractions 11 and 28.
  The other five historical codes have yet to be identified with particular contractions.
  The five other fixed-point certificates and five other Tietze certificates still need
  Lean replay, unless those codes are identified with members of this family.
- The 65-point sample `e2fa22ca` has nonabelian fundamental group of order 203.
  The 77-point sample `3742e6af` has infinite nonabelian fundamental group, witnessed
  by a nonzero period in the integral weights of its sixteen-point action. Lean checks
  both conclusions on the exact sample codes.
- The 93-point sample `96396463` has infinite nonabelian fundamental group with torsion.
  An integral period in a 24-point action proves infinitude, while a relator derivation
  proves that a generator moved by the action has a trivial fortieth power. Lean
  checks these coordinates, including non-asphericity, on the exact 93-point code.
- Coset enumeration on the exact recipe presentations of `2a661c50` and `7208ded4`
  completed with one element. These candidates are connected and acyclic, so the
  trivial fundamental group gives asphericity by the Hurewicz theorem. Lean checks
  both results on the exact codes, including the edge presentations and integral
  acyclicity certificates.
- Six presentations shared by 34 candidates have two factors meeting on a cyclic
  subgroup. A shared generator has finite order on both sides. Relator derivations
  prove its finite power is trivial, and aligned copies of the finite regular actions
  show the generator is nontrivial in the whole group.
- The reducer independently re-evaluated and accepted 17 further shorter witnesses.
  Examples include reductions from 182 to 116 points, 354 to 316 points, and 114 to 91 points.

For a higher-dimensional candidate, an aspherical presentation model for its fundamental group
can still disprove asphericity by a different Euler characteristic or by nonvanishing homology
above degree two. Torsion in integral degree two also gives nonzero degree-three homology
over a prime field. The Lean comparison works over either coefficient ring once the
aspherical model and fundamental-group identification have been supplied.

The Hopf surjection bounds second group homology even if the two-dimensional presentation
complex has unknown asphericity. For a presentation with `g` generators and `r` relators,
its second integral homology is free of rank `r - g + b₁`. Its fundamental group's second
homology is a quotient of that group. If the tested space has second homology requiring
more generators, it cannot be aspherical. The bound is particularly effective at rank zero.
[Davis and Kirk, Lecture Notes in Algebraic Topology, Theorem F.1.4][hopf]

## Lean coverage at this checkpoint

| Rule or certificate | Checked scope |
| --- | --- |
| Inference from the complete list of allowed rows | `FiniteT0ReductionRowInference` proves that filtering by established literals retains the realised row, and that agreement of all filtered rows certifies a coordinate. |
| Fixed-point-free maps | `FiniteT0ReductionFixedPointSAT` proves that the one-image, incomparable-image and cover constraints are satisfiable exactly when the poset fails the fixed-point property. This is the constraint system before SAT auxiliary variables. Individual solver answers still need certificates. |
| Relator product | `FiniteT0ReductionRelatorProduct` checks equality of normal closures under multiplication by a conjugate of another relator or its inverse. The homotopy of presentation complexes and the sphere-summand inference remain proof obligations. |
| Dropped relations | `Theorems.PresentationConsequences` proves the Euler inequality for any finite presentation of the group of an aspherical finite T₀ space of dimension at most two. A redundant relator at matching Euler characteristic rules out asphericity. When the Fox boundary is injective, higher group homology vanishes above degree two and the Euler equality characterises asphericity in this dimension. This also handles free groups and a trivial single relator. |
| Homology and Euler obstructions | `FiniteT0ReductionAsphericalHomology` compares regular universal covers via group homology. It proves the homology obstruction and equality of Euler numbers for finite T₀ aspherical models with the same fundamental group. Individual comparisons still need the fundamental-group isomorphism and the known model's properties. |
| Aspherical gluing | `FiniteT0ReductionAsphericalGluing` combines the union and wedge criteria with the formalized Hurewicz theorem. It also proves that a directed open cover by aspherical spaces gives an aspherical space. |
| HNN torsion-freeness | `FiniteT0ReductionHNNTorsion` proves by cyclic reduction and Britton's lemma that an HNN extension of a torsion-free group is torsion-free. Its application to a concrete presentation needs the HNN identification. |
| Infinitude from finite-cover data | `FiniteT0ReductionGroupCover` verifies permutation actions with integral weights for eight historical presentation-level decisions. The witness generator can be justified by checking its output. |
| Historical Baumslag–Gersten case | `FiniteT0ReductionGroupGersten` proves two generators fail to commute and one has infinite order on the historical presentation. `PresentationHomology.Examples.gersten_torsionFree` proves torsion-freeness of that group. `gersten_aspherical` applies to a connected finite T₀ space of dimension at most two with that group and Euler characteristic zero. The original poset code is still needed to check these hypotheses on the sample. |
| Virtual cyclicity | `FiniteT0ReductionGroupVirtuallyCyclic` proves the structural torsion criterion. `FiniteT0ReductionCyclicCosetTable` checks the finite-index premise, computes the exact index when supplied with a matching transitive action, and relates the index and generator order to the group order. `FiniteT0ReductionPendingDihedral` checks index two, infinitude, torsion, and failure of asphericity on the exact 37-point historical sample `6d1493be`. `FiniteT0ReductionPendingCyclicIndex` and `FiniteT0ReductionPendingCyclicIndex128` check the index and torsion argument for the historical presentations `c1dac3dc` and `5be7b4b2`. Their companion `Space` modules check the identifications with the exact 65- and 73-point posets and deduce failure of asphericity. |
| Simplicial collapses | `FiniteT0ReductionCollapse` proves homotopy equivalence for a finite collapse sequence. The graph endpoint and the two examples from the earlier pilot are checked in `FiniteT0ReductionCollapseGraph` and `FiniteT0ReductionCollapseExamples`. |
| Free abelian subgroup obstruction | `FiniteT0ReductionTorusObstruction` rules out asphericity when the specialization dimension is below the rank of a free abelian subgroup. `FiniteT0ReductionGroupHexagonalSpace` applies it to the exact 65-point sample. |
| Fixed-point decisions on specific posets | `FiniteT0ReductionPendingFPP` proves three positive cases by propagation and two negative cases by explicit fixed-point-free maps. `FiniteT0ReductionPendingFPPPruned84` and `FiniteT0ReductionPendingFPPPruned93` prove the property on exact historical samples `917c0b5b` and `96396463`, using 393 and 416 failed-image probes respectively. `FiniteT0ReductionPendingFPPPruned138` and `FiniteT0ReductionPendingFPPPruned142` prove it on `c8361925` and `65f118e6`, using 2,814 and 897 probes respectively. |
| Sequential SAT counter | `FiniteT0ReductionPendingFPPSeqCounter` proves the auxiliary clauses are satisfiable exactly when one image is selected. |
| Refutations for fixed-point searches | `FiniteT0ReductionFixedPointLRAT` proves that any fixed-point-free monotone map induces an assignment satisfying the sequential CNF. `FiniteT0ReductionRup` checks selected input clauses and consecutive ranges of reverse-unit-propagation steps. The large 296-point trace for `02d4159672` still contains 149,066 derivations after dependency trimming and uses RAT steps. The alternative failed-image certificate proves the result without a SAT trace. |
| Pruning the fixed-point search domains | `FiniteT0ReductionFixedPointPruning` proves that arc propagation and exclusion of an image whose forced assignment produces an empty domain both preserve all fixed-point-free monotone maps. It deduces the fixed-point property when any resulting domain is empty. |
| Cover contractions | `FiniteT0ReductionQuillen` and `FiniteT0ReductionQuillenCertificates` prove the fibre criterion for lower ideals or upper filters, with a checked 29-to-28-point contraction in `FiniteT0ReductionQuillenExample`. |
| Triviality from rewriting | `FiniteT0ReductionPendingTrivial` replays normal-closure derivations for six historically pending recipe presentations. |
| Second group homology | `Theorems.PresentationHomology` constructs the first two maps of a free resolution directly from a presentation. After taking coinvariants the exponent matrix has cokernel H₁ and its kernel surjects onto H₂. The resulting asphericity obstructions for finite T₀ spaces include the Betti bound over fields and the generator bound over ℤ, including torsion. |
| Fox derivatives | `Theorems.PresentationAsphericity` proves stable finiteness of the integral group ring by an integer trace argument. Injectivity of the Fox boundary implies torsion-freeness. For a path-connected finite T₀ space of dimension at most two with the given fundamental group and Euler characteristic equal to that of the presentation, `Presents.aspherical` deduces asphericity by comparison with the universal cover. |
| One-relator presentations | `Theorems.OneRelator` proves the Freiheitssatz, the order of a root, and injectivity of the Fox boundary for a nonpower relator. For a nontrivial relator the finite proper-power test decides torsion-freeness. It also decides asphericity for a connected finite T₀ space of dimension at most two with that group and the matching Euler characteristic. The exact word `BBAABabaa` and seven other single-word tests are checked. The example applies to any matching space, as the test supplies no poset code. |
| Weight test | `Theorems.PresentationIdentities` turns an identity among relators into a closed spherical diagram and cancels opposite faces, so the Fox boundary is injective when there is no nonempty reduced diagram. `Theorems.PresentationWeights` deduces injectivity from the corner-weight test, with finite certificates by potentials or two-colourings, and checks the four-relator comparison presentation. The corner-weight Euler inequality is in `FiniteT0ReductionWeightCurvature`. |
| Small cancellation | `Theorems.SmallCancellation` proves injectivity of the Fox boundary for nonempty cyclically reduced relators satisfying C(p) and T(q) with 2p + 2q ≤ pq. Pieces are compared at indexed positions, so proper powers and relators repeated up to cyclic permutation and inversion fail C(2). It applies to the two commutators used for `749cf4fa210b`. Asphericity of a given finite space of dimension at most two still needs its fundamental group and Euler number. |
| Two-relator presentations | `Theorems.PresentationPeaks` gives a test by shifted leading occurrences for injectivity of the Fox boundary and applies it to six presentations. `Theorems.PresentationModel` computes the fundamental group and Euler characteristic of a finite model of any finite presentation with nonempty words. It identifies the exact 84-point sample `917c0b5b` with such a model and proves it aspherical. |
| Automorphisms | `FiniteT0ReductionPendingAutomorphisms` checks noncommutation, nonrigidity and the fixed-point coordinates for four exact codes. A uniquely determined degree profile certifies positive fixed-point decisions. |
| Torsion in amalgam presentations | `FiniteT0ReductionPendingAmalgamTorsion` checks a power derivation and a permutation action for each of six presentations. |

The next proof work includes geometric presentation changes and the links
from replay evidence to specific Lean declarations.
Computationally resolved rows remain distinct from kernel-checked row certificates.

[hatcher]: https://pi.math.cornell.edu/~hatcher/AT/ATchapters.html
[hopf]: https://people.math.osu.edu/davis.12/davisbook.pdf

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
