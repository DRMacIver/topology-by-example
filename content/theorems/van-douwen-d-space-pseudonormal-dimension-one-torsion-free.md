---
name: Torsion-free fundamental groups for pseudonormal D-spaces of dimension at most one
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.ClosedPointRetraction.dSpace_torsionFreeFundamentalGroup
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [dimension at most one](../properties/dim-at-most-one.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

By the [closed-point argument](van-douwen-d-space-pseudonormal-dimension-one-aspherical.md),
the subspace $Y$ of closed points is Hausdorff and has dimension at most
one. The retraction onto $Y$ is a homotopy equivalence.

The [fundamental groups of $Y$ are torsion-free](weak-hausdorff-dimension-one-torsion-free.md).
The homotopy equivalence identifies the fundamental group at each point
of $X$ with the group at its image in $Y$. $\blacksquare$
