---
name: "From semilocal to local simple connectivity in dimension one"
kind: implication
hypotheses: [t2, normal, dim-at-most-one, locally-path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.localSimple_of_semiSimple
---
## Statement

A locally path connected normal Hausdorff space of dimension at most
one that is [semilocally simply connected](../properties/semilocally-simply-connected.md)
is [locally simply connected](../properties/locally-simply-connected.md).

## Proof

Take arbitrarily small path connected open neighbourhoods whose
loops based at the centre contract in the space. All loops there
contract in the space by change of basepoint. Such a neighbourhood
cannot contain a circle, since that circle would be a retract of the
whole space by [circle extension](circle-extension-dimension-one.md).
Each neighbourhood is [weakly contractible](no-circle-weak-contraction.md),
hence [simply connected](weakly-contractible-implies-simply-connected.md). $\blacksquare$
