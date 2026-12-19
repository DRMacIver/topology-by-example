---
name: Local path connectedness and torsion in D-spaces of dimension at most one
kind: implication
hypotheses: [van-douwen-d-space, dim-at-most-one, locally-path-connected, semilocally-simply-connected]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.TailDimension.kernel_path
---
## Statement

Let $X$ be a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen
of [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The dimension bound gives
[compact point closures](finite-dimensional-compact-point-closures.md).
A closed countably compact subspace is again a D-space. For any open
cover of it, assign to each point a cover member containing it.
The resulting closed discrete kernel is finite by countable compactness,
so the cover has a finite subcover.

Choose a neighbourhood in which loops based at the centre contract
in $X$, and then a path connected open neighbourhood inside it.
By conjugating with paths to the centre, every loop in the smaller
neighbourhood contracts in $X$.
Thus locally any two paths with the same endpoints are homotopic in
$X$ relative to their endpoints. Apply the
[compact support criterion](order-two-compact-support-torsion.md). $\blacksquare$
