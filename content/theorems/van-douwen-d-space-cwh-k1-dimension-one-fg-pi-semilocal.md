---
name: Semilocal simple connectivity from finitely generated fundamental groups for path-connected collectionwise Hausdorff compactly coherent D-spaces of dimension at most one
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff, k1-space, dim-at-most-one, path-connected, finitely-generated-fundamental-group]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.dSpace_semiSimple_of_fg_pi
---
## Statement

Every [path-connected](../properties/path-connected.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[compactly coherent](../properties/k1-space.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [dimension at most one](../properties/dim-at-most-one.md)
with a [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

By the [closed-point argument](van-douwen-d-space-cwh-k1-dimension-one-aspherical.md),
the subspace $Y$ of closed points is Hausdorff and has dimension at most
one. The retraction onto $Y$ is a homotopy equivalence.

The result is vacuous for the empty space. Otherwise the abelianisation
of the fundamental group is $H_1(X;\mathbb Z)$, so it is finitely
generated. By homotopy invariance the same holds for $H_1(Y;\mathbb Z)$.
Hence [$Y$ is semilocally simply connected](weak-hausdorff-first-homology-semilocal.md).
Pull back a neighbourhood witnessing this at the image of a given
point. A loop in this preimage based at the given point maps to a
null-homotopic loop in $Y$ and is itself null-homotopic in $X$ by
injectivity on fundamental groups. $\blacksquare$
