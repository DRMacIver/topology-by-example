---
name: Semilocal simple connectivity from Euler characteristic zero for submetacompact collectionwise Hausdorff compactly coherent T₀ spaces of dimension at most one
kind: implication
hypotheses: [t0, submetacompact, collectionwise-hausdorff, k1-space, dim-at-most-one, euler-characteristic-zero]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.submeta_semiSimple_of_euler
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[compactly coherent](../properties/k1-space.md) [$T_0$](../properties/t0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
with [Euler characteristic zero](../properties/euler-characteristic-zero.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

By the [closed-point argument](t0-submetacompact-cwh-k1-dimension-one-aspherical.md),
the subspace $Y$ of closed points is Hausdorff and has dimension at most
one. The retraction onto $Y$ is a homotopy equivalence.

The Euler characteristic hypothesis includes finite dimensionality of
$H_1(X;\mathbb Q)$. By homotopy invariance $H_1(Y;\mathbb Q)$ is also
finite-dimensional. Hence
[$Y$ is semilocally simply connected](weak-hausdorff-first-homology-semilocal.md).
Pull back a neighbourhood witnessing this at the image of a given
point. A loop in this preimage based at the given point maps to a
null-homotopic loop in $Y$ and is itself null-homotopic in $X$ by
injectivity on fundamental groups. $\blacksquare$
