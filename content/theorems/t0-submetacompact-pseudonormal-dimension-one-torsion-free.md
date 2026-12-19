---
name: Torsion-free fundamental groups for submetacompact pseudonormal T₀ spaces of dimension at most one
kind: implication
hypotheses: [t0, submetacompact, pseudonormal, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.ClosedPointRetraction.submeta_torsionFreeFundamentalGroup
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

By the [closed-point argument](t0-submetacompact-pseudonormal-dimension-one-aspherical.md),
the subspace $Y$ of closed points is Hausdorff and has dimension at most
one. The retraction onto $Y$ is a homotopy equivalence.

The [fundamental groups of $Y$ are torsion-free](weak-hausdorff-dimension-one-torsion-free.md).
The homotopy equivalence identifies the fundamental group at each point
of $X$ with the group at its image in $Y$. $\blacksquare$
