---
name: A circle retract gives nontrivial first homology
kind: implication
hypotheses: [t2, normal, nondegenerate, connected, locally-path-connected, dim-at-most-one, ~has-cut-point]
conclusion: ~trivial-first-homology
status: lean
lean: TopologyByExample.PolishSpaces.not_trivial_first_homology_of_no_cutPoint
---
## Statement

A nondegenerate connected locally path connected normal Hausdorff space of
[covering dimension at most one](../properties/dim-at-most-one.md) without
a [cut point](../properties/has-cut-point.md) has nontrivial first integral
homology.

## Proof

The [circle retraction](no-cut-point-circle-retract.md) induces a surjection
from the fundamental group onto $\mathbb Z$. This factors through the
abelianisation, which for a path connected space is the first integral
homology group. $\blacksquare$
