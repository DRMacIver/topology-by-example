---
name: "Finite fundamental groups in dimension one have no torsion"
kind: implication
hypotheses: [t2, normal, dim-at-most-one, finite-fundamental-group]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.DendriteCriteria.torsionFree_of_finite
---
## Statement

If the fundamental groups of a normal Hausdorff space of dimension at
most one are finite, then they are torsion-free.

## Proof

The space [contains no circle](dimension-one-finite-pi-no-circle.md).
Each path component is [weakly contractible](no-circle-weak-contraction.md)
and [simply connected](weakly-contractible-implies-simply-connected.md).
Thus every loop represents the identity. $\blacksquare$
