---
name: Semilocal contractibility and torsion in submetacompact spaces of dimension at most one
kind: implication
hypotheses: [submetacompact, dim-at-most-one, semilocally-contractible]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.TailDimension.submeta_contract
---
## Statement

Let $X$ be a [submetacompact](../properties/submetacompact.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [semilocally contractible](../properties/semilocally-contractible.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Submetacompactness gives
[compact point closures](t0-submetacompact-nonempty-implies-has-closed-point.md).
It passes to closed subspaces, so every closed countably compact
subspace is [compact](countably-compact-submetacompact-implies-compact.md).

Take a neighbourhood whose inclusion in $X$ is nullhomotopic.
Each loop there is freely nullhomotopic in $X$, so also represents
the identity in the fundamental group at its basepoint.
Thus locally any two paths with the same endpoints are homotopic in
$X$ relative to their endpoints. Apply the
[compact support criterion](order-two-compact-support-torsion.md). $\blacksquare$
