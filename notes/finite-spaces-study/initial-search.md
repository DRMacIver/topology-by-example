# Finite spaces: initial search

The ambient assumptions are finiteness and $T_0$. Use the specialization order
$x le y$ when $x in overline{{y}}$, so open sets are upper sets. The
classification has 32 coordinates, including the empty space, singleton,
discrete, and indiscrete. The latter is the union of the first two size cases
and is retained as a canonical condition. (T_1) is the same coordinate as
discrete. Nonempty, nonempty discrete, and contractible are derived conditions,
the last by Stong's H-space criterion.

## Reproduce the search

```sh
mkdir -p work/finite-poset-study
uv run tools/finite_poset_search.py --max-points 9 -o work/finite-poset-study/search-9.json
uv run tools/finite_poset_frontier.py work/finite-poset-study/search-9.json \
  --frontier-width 4 -o work/finite-poset-study/frontier-9.json
```

The first command adjoins a maximal point over each lower set and removes
isomorphic duplicates. Every nonempty finite poset is reached by reversing the
deletion of one of its maximal points. The JSON contains one smallest example
per computed signature and gives its cover relations in the order from smaller
to larger elements. The evaluator uses order tests, permutation and monotone
map search, beat-point deletion, and exact integer calculations on the order
complex. Its group-presentation simplifier can return null when it cannot
decide an invariant. McCord's theorem and Stong's H-space criterion underlie
the algebraic evaluation. [McCord](https://www.maths.ed.ac.uk/~v1ranick/papers/mccord1.pdf)
[May, Theorem 11.4.1](https://math.uchicago.edu/~may/PAPERS/FINITE.pdf#page=127)

The second command projects the unconditional Lean-backed catalogue theory
and the explicitly recorded finite-space rules onto the 32 coordinates. It
reports full candidate bit strings in property order, and minimal partial
assignments lacking a computed witness through the selected width. The added
finite-space rules include mathematical deductions and cited results whose
Lean proofs are still pending. For example, the torsion-free fundamental
group rule for aspherical spaces uses the finite order complex and Hatcher's
finite-dimensional obstruction. The SAT and Python outputs are research
evidence, separate from the verified catalogue.
[Hatcher, Proposition 2.45](https://www.williamstein.org/people/hatcher/AT.pdf#page=156)

## Through nine points

| Points | Posets up to isomorphism | New complete profiles |
|---:|---:|---:|
| 0 | 1 | 1 |
| 1 | 1 | 1 |
| 2 | 2 | 2 |
| 3 | 5 | 5 |
| 4 | 16 | 15 |
| 5 | 63 | 26 |
| 6 | 318 | 37 |
| 7 | 2,045 | 38 |
| 8 | 16,999 | 57 |
| 9 | 183,231 | 37 |
| **Total** | **202,681** | **219** |

All 32 coordinates were decided for every poset at this depth. The complete
SAT projection uses 896 catalogue implications and 102 added finite clauses
and has 4,211 candidates. Of these, 219 have a computed witness
and 3,992 have no witness through nine points. There are 353 minimal partial
gaps through width four, with 2 singletons, 23 pairs, 32 triples, and 296
quadruples. These gaps can contain larger examples or require more exclusion
theorems.

The singleton gaps are torsion in the fundamental group and torsion in integral
homology. A face poset of a triangulation of the real projective plane supplies
both. Barmak's finite models with the fixed-point property address several
two-coordinate gaps, including the fixed-point property with vanishing Euler
characteristic, using a model of the circle. [Barmak](https://arxiv.org/abs/1307.1722)

## Targeted search beyond nine points

Eight of the width-four gaps involved only point-set, symmetry, and fixed-point
conditions. Seven larger posets cover all eight and give seven new complete
profiles. Two further face-poset examples cover the torsion gaps and a
semiregularity gap. With all nine examples, 228 full candidates have a computed
witness and 3,983 remain. The updated minimal partial frontier has 416 gaps
through width four, with 44 pairs, 103 triples, and 269 quadruples. There are
no singleton gaps. Resolving the two singleton gaps exposes longer minimal
combinations involving torsion. Every remaining minimal gap through width four
involves a homotopy or homology coordinate.

For the first five constructions, choose the first connected witness with the
specified properties in the bounded search output. Duplicate a poset by
forming its disjoint union with an isomorphic copy. Evaluate each constructed
order by the same point-set and algebraic tests used for the bounded sweep.

| Bounded witness or construction | Operation | Points |
|---|---|---:|
| Rigid, semiregular, covering dimension above one | Add an isolated point | 10 |
| Rigid, semiregular, covering dimension above one | Duplicate | 18 |
| Rigid, extremally disconnected, covering dimension above one | Duplicate | 12 |
| Normal and semiregular, failing complete normality | Duplicate | 12 |
| Normal, failing complete normality and extremal disconnectedness | Duplicate | 10 |
| Five-element pentagon lattice | Duplicate | 10 |
| Cone on the tree with three arms of lengths 1, 2 and 3 | Take its reverse face poset | 27 |
| Six-vertex triangulation of the real projective plane | Take its face poset | 31 |
| Boundary of a tetrahedron | Take its reverse face poset | 14 |

The duplicate pentagon is normal with an abelian homeomorphism group. It fails
complete normality, and interchanging its components gives a fixed-point-free
homeomorphism. The cone construction is rigid and semiregular, has covering
dimension above one, and has the fixed-point property. The triangulation of
the projective plane is the one in the search regression test. For the two
remaining constructions, automorphisms are exactly the vertex permutations
preserving the facets. The projective plane has the fixed-point property by
finite-poset Lefschetz since its order complex is rationally acyclic.
[Barmak, §10.1](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/barmak2.pdf#page=150)

## Lean foundations

The Lean modules define the same coordinate propositions and establish
order-theoretic criteria for the specialization topology, covering dimension,
separation, connectedness, and the fixed-point and symmetry coordinates.
For instance, the covering-dimension criterion counts minimal elements below
each point, and the fixed-point criterion quantifies over monotone self-maps.
The 219 computed profiles still need individual Lean certificates. The search
results remain outside the published classification.

---

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
