---
name: Finite fundamental groups from trivial first homology for submetacompact collectionwise Hausdorff compactly coherent T₀ spaces of dimension at most one
kind: implication
hypotheses: [t0, submetacompact, collectionwise-hausdorff, k1-space, dim-at-most-one, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.submeta_finite_of_trivial
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[compactly coherent](../properties/k1-space.md) [$T_0$](../properties/t0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
with [trivial first homology](../properties/trivial-first-homology.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

By the [closed-point argument](t0-submetacompact-cwh-k1-dimension-one-aspherical.md),
the subspace $Y$ of closed points is Hausdorff and has dimension at most
one. The retraction onto $Y$ is a homotopy equivalence.

By homotopy invariance $H_1(Y;\mathbb Z)=0$, so the
[fundamental groups of $Y$ are finite](weak-hausdorff-dimension-one-trivial-first-finite-pi.md).
The homotopy equivalence induces isomorphisms on fundamental groups. $\blacksquare$
