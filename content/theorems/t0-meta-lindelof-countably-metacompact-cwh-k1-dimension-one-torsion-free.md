---
name: Torsion-free fundamental groups for countably metacompact meta-Lindelöf collectionwise Hausdorff compactly coherent T₀ spaces of dimension at most one
kind: implication
hypotheses: [t0, countably-metacompact, meta-lindelof, collectionwise-hausdorff, k1-space, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.meta_torsionFreeFundamentalGroup
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[compactly coherent](../properties/k1-space.md) [$T_0$](../properties/t0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

By the [closed-point argument](t0-meta-lindelof-countably-metacompact-cwh-k1-dimension-one-aspherical.md),
the subspace $Y$ of closed points is Hausdorff and has dimension at most
one. The retraction onto $Y$ is a homotopy equivalence.

The [fundamental groups of $Y$ are torsion-free](weak-hausdorff-dimension-one-torsion-free.md).
The homotopy equivalence identifies the fundamental group at each point
of $X$ with the group at its image in $Y$. $\blacksquare$
