---
name: Local path connectedness and torsion in submetacompact spaces of dimension at most one
kind: implication
hypotheses: [submetacompact, dim-at-most-one, locally-path-connected, semilocally-simply-connected]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.TailDimension.submeta_path
---
## Statement

Let $X$ be a [submetacompact](../properties/submetacompact.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Submetacompactness gives
[compact point closures](t0-submetacompact-nonempty-implies-has-closed-point.md).
It passes to closed subspaces, so every closed countably compact
subspace is [compact](countably-compact-submetacompact-implies-compact.md).

Choose a neighbourhood in which loops based at the centre contract
in $X$, and then a path connected open neighbourhood inside it.
By conjugating with paths to the centre, every loop in the smaller
neighbourhood contracts in $X$.
Thus locally any two paths with the same endpoints are homotopic in
$X$ relative to their endpoints. Apply the
[compact support criterion](order-two-compact-support-torsion.md). $\blacksquare$
