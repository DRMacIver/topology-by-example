---
name: "Finite fundamental groups imply asphericity in dimension one"
kind: implication
hypotheses: [t2, normal, dim-at-most-one, finite-fundamental-group]
conclusion: aspherical
status: lean
lean: TopologyByExample.DendriteCriteria.aspherical_of_finite
---
## Statement

A normal Hausdorff space of dimension at most one with finite
fundamental groups is [aspherical](../properties/aspherical.md).

## Proof

There are [no embedded circles](dimension-one-finite-pi-no-circle.md).
Each path component is [weakly contractible](no-circle-weak-contraction.md)
and hence [aspherical](weakly-contractible-implies-aspherical.md).
A based map from a sphere of dimension at least two takes values in
the component of the basepoint, where it contracts relative to that point. $\blacksquare$
