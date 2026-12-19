---
name: Torsion-free integral homology for collectionwise Hausdorff compactly coherent D-spaces of dimension at most one
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff, k1-space, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.dSpace_torsionFreeHomology
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[compactly coherent](../properties/k1-space.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [dimension at most one](../properties/dim-at-most-one.md)
has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

By the [closed-point argument](van-douwen-d-space-cwh-k1-dimension-one-aspherical.md),
the subspace $Y$ of closed points is Hausdorff and has dimension at most
one. The retraction onto $Y$ is a homotopy equivalence.

The [integral homology of $Y$ is torsion-free](weak-hausdorff-dimension-one-torsion-free-homology.md).
The homotopy equivalence induces isomorphisms on homology in each degree. $\blacksquare$
