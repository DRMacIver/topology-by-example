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

For a higher-dimensional candidate, an aspherical presentation model for its fundamental group
can still disprove asphericity by a different Euler characteristic or by nonvanishing homology
above degree two. The Lean comparison below proves this obstruction once the aspherical
model and fundamental-group identification have been supplied.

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

The next proof work includes small-cancellation and one-relator asphericity, geometric
presentation changes, and the links from replay evidence to specific Lean declarations.
Computationally resolved rows remain distinct from kernel-checked row certificates.

[hatcher]: https://pi.math.cornell.edu/~hatcher/AT/ATchapters.html

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
