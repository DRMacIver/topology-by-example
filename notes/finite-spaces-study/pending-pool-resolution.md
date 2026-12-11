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

At the recorded checkpoint, 524 distinct candidates have complete computed rows. The
remaining 136 include three for which the replay had yielded no evaluation before its
time limit. Asphericity is the most frequent missing coordinate. An independently
checked row can still have proof obligations in Lean.

## Examples resolved in this round

- The alternative 27-point candidate `749cf4fa210b` collapses to a two-dimensional
  simplicial complex with a small-cancellation presentation. Asphericity completes row
  `00000011000001000000100100100101`. The candidate has 101 comparable pairs, compared
  with 103 for the previous 27-point witness.
- A second 27-point candidate `2e5e1768c625` also collapses to dimension two. Its
  simplified presentation has relators `abAB` and `AbaBcBC`, with uppercase letters
  denoting inverses. After attaching the first relation, the second attaching loop is
  homotopic to `cBC`. Elimination gives a free group of rank two and leaves a sphere
  summand in the presentation complex. This proves torsion-freeness and disproves
  asphericity. [Hatcher, Algebraic Topology, Proposition 0.18][hatcher]
- The 65-point sample `4aba8e28` has fundamental group `ℤ² ⋊ ℤ`, with the generator of
  the infinite cyclic factor acting by an automorphism of order six. The resulting
  rank-three free abelian subgroup obstructs asphericity in dimension two. Lean checks
  the exact poset, group presentation, torsion-freeness and obstruction.
- The 52-point sample `2f2da69a` has a presentation obtained by attaching a circle to a
  Klein-bottle complex along an infinite cyclic subgroup. A Nielsen change exposes the
  two injective attaching maps. The replay resolves asphericity and torsion-freeness.
  Lean checks the presentation's isomorphism with the amalgam and its torsion-freeness.
- The 69-point sample `2137f244` has a group of order 2160. The computed upper bound comes
  from 4320 representative transitions with derivations, and the lower bound comes from a
  transitive permutation action. The Python certificate checker accepts both. The first
  attempt to check the concrete Lean certificate exceeded available memory.
- All fifteen candidates built from the Higman model have complete computed rows. Checked
  beat deletions give seven distinct cores. Computed Tietze certificates identify each
  core's fundamental group with Higman's group. All seven have Euler characteristic three,
  and Lean proves that a finite aspherical model for that group must have Euler
  characteristic one. SAT establishes the fixed-point property on these cores. The
  concrete Tietze and SAT certificates still need Lean replay.

For a higher-dimensional candidate, an aspherical presentation model for its fundamental group
can still disprove asphericity by a different Euler characteristic or by nonvanishing homology
above degree two. Torsion in integral degree two also gives nonzero degree-three homology
over a prime field. The Lean comparison works over either coefficient ring once the
aspherical model and fundamental-group identification have been supplied.

## Lean coverage at this checkpoint

| Rule or certificate | Checked scope |
| --- | --- |
| Inference from the complete list of allowed rows | `FiniteT0ReductionRowInference` proves that filtering by established literals retains the realised row, and that agreement of all filtered rows certifies a coordinate. |
| Fixed-point-free maps | `FiniteT0ReductionFixedPointSAT` proves that the one-image, incomparable-image and cover constraints are satisfiable exactly when the poset fails the fixed-point property. This is the constraint system before SAT auxiliary variables. Individual solver answers still need certificates. |
| Relator product | `FiniteT0ReductionRelatorProduct` checks equality of normal closures under multiplication by a conjugate of another relator or its inverse. The homotopy of presentation complexes and the sphere-summand inference remain proof obligations. |
| Homology and Euler obstructions | `FiniteT0ReductionAsphericalHomology` compares regular universal covers via group homology. It proves the homology obstruction and equality of Euler numbers for finite T₀ aspherical models with the same fundamental group. Individual comparisons still need the fundamental-group isomorphism and the known model's properties. |
| Infinitude from finite-cover data | `FiniteT0ReductionGroupCover` verifies permutation actions with integral weights for eight historical presentation-level decisions. The witness generator can be justified by checking its output. |
| Historical Baumslag–Gersten case | `FiniteT0ReductionGroupGersten` proves two generators fail to commute and one has infinite order on the exact historical presentation. The general one-relator test and the bridge back to the sampled poset remain obligations. |
| Virtual cyclicity | `FiniteT0ReductionGroupVirtuallyCyclic` proves the structural torsion criterion. The finite-index premise still needs its own certificate where this rule fires. |
| Simplicial collapses | `FiniteT0ReductionCollapse` proves homotopy equivalence for a finite collapse sequence. The graph endpoint and the two examples from the earlier pilot are checked in `FiniteT0ReductionCollapseGraph` and `FiniteT0ReductionCollapseExamples`. |
| Free abelian subgroup obstruction | `FiniteT0ReductionTorusObstruction` rules out asphericity when the specialization dimension is below the rank of a free abelian subgroup. `FiniteT0ReductionGroupHexagonalSpace` applies it to the exact 65-point sample. |
| Fixed-point decisions on specific posets | `FiniteT0ReductionPendingFPP` proves three positive cases by propagation and two negative cases by explicit fixed-point-free maps. |
| Sequential SAT counter | `FiniteT0ReductionPendingFPPSeqCounter` proves the auxiliary clauses are satisfiable exactly when one image is selected. |
| Cover contractions | `FiniteT0ReductionQuillen` and `FiniteT0ReductionQuillenCertificates` prove the fibre criterion for lower ideals or upper filters, with a checked 29-to-28-point contraction in `FiniteT0ReductionQuillenExample`. |
| Triviality from rewriting | `FiniteT0ReductionPendingTrivial` replays normal-closure derivations for six historically pending recipe presentations. |

The next proof work includes small-cancellation and one-relator asphericity, geometric
presentation changes, and the links from replay evidence to specific Lean declarations.
Computationally resolved rows remain distinct from kernel-checked row certificates.

[hatcher]: https://pi.math.cornell.edu/~hatcher/AT/ATchapters.html

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
