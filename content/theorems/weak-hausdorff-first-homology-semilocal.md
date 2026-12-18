---
name: "Finite generation of first homology controls small loops"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, semilocally-simply-connected]}
status: lean
lean: TopologyByExample.DendriteCriteria.weak_semiSimple
---
## Statement

A [weak Hausdorff](../properties/weak-hausdorff.md) space of
[dimension at most one](../properties/dim-at-most-one.md) is
[semilocally simply connected](../properties/semilocally-simply-connected.md)
if $H_1(X;R)$ is finitely generated over some nonzero commutative ring $R$.

## Proof

Each point has a [neighbourhood containing no circle](weak-hausdorff-small-circles-homology.md).
A subspace of a weak Hausdorff space is weak Hausdorff, since the
image of any compact Hausdorff test space is closed even in the ambient
space. Thus the [fundamental groups of the neighbourhood are trivial](weak-hausdorff-no-circle-homotopy.md).
Each loop there contracts in the neighbourhood and hence in $X$. $\blacksquare$
