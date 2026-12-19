---
name: Simply connected neighbourhoods and torsion in submetacompact spaces of dimension at most one
kind: implication
hypotheses: [submetacompact, dim-at-most-one, weakly-locally-simply-connected]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.TailDimension.submeta_weak
---
## Statement

Let $X$ be a [submetacompact](../properties/submetacompact.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Submetacompactness gives
[compact point closures](t0-submetacompact-nonempty-implies-has-closed-point.md).
It passes to closed subspaces, so every closed countably compact
subspace is [compact](countably-compact-submetacompact-implies-compact.md).

Inside a simply connected neighbourhood take a smaller open
neighbourhood. Any loop in it contracts in the larger neighbourhood.
Thus locally any two paths with the same endpoints are homotopic in
$X$ relative to their endpoints. Apply the
[compact support criterion](order-two-compact-support-torsion.md). $\blacksquare$
