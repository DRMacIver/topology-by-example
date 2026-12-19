---
name: Semilocal contractibility and torsion in countably metacompact meta-Lindelöf spaces of dimension at most one
kind: implication
hypotheses: [countably-metacompact, meta-lindelof, dim-at-most-one, semilocally-contractible]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.TailDimension.meta_contract
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [semilocally contractible](../properties/semilocally-contractible.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Countable metacompactness makes point closures
[countably compact](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Every closed countably compact subspace inherits meta-Lindelöfness
and is therefore [compact](countably-compact-meta-lindelof-implies-compact.md).
In particular the point closures are compact.

Take a neighbourhood whose inclusion in $X$ is nullhomotopic.
Each loop there is freely nullhomotopic in $X$, so also represents
the identity in the fundamental group at its basepoint.
Thus locally any two paths with the same endpoints are homotopic in
$X$ relative to their endpoints. Apply the
[compact support criterion](order-two-compact-support-torsion.md). $\blacksquare$
