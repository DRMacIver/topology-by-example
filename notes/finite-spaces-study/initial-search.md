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
Lean proofs are still pending. The SAT and Python outputs are research
evidence, separate from the verified catalogue.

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
SAT projection has 7,779 candidates. Of these, 219 have a computed witness
and 7,560 have no witness through nine points. There are 373 minimal partial
gaps through width four, with 2 singletons, 23 pairs, 37 triples, and 311
quadruples. These gaps can contain larger examples or require more exclusion
theorems.

The singleton gaps are torsion in the fundamental group and torsion in integral
homology. A face poset of a triangulation of the real projective plane supplies
both. Barmak's finite models with the fixed-point property address several
two-coordinate gaps, including the fixed-point property with vanishing Euler
characteristic, using a model of the circle. [Barmak](https://arxiv.org/abs/1307.1722)

A separate computation outside the exhaustive bound found a new complete
profile on ten points. The disjoint union of two copies of the five-element
pentagon lattice is normal and fails complete normality. Its homeomorphism
group is abelian, and interchanging the two copies gives a fixed-point-free
homeomorphism.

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
