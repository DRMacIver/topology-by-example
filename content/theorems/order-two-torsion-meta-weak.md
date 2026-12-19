---
name: Simply connected neighbourhoods and torsion in countably metacompact meta-Lindelöf spaces of dimension at most one
kind: implication
hypotheses: [countably-metacompact, meta-lindelof, dim-at-most-one, weakly-locally-simply-connected]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.TailDimension.meta_weak
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Countable metacompactness makes point closures
[countably compact](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Every closed countably compact subspace inherits meta-Lindelöfness
and is therefore [compact](countably-compact-meta-lindelof-implies-compact.md).
In particular the point closures are compact.

Inside a simply connected neighbourhood take a smaller open
neighbourhood. Any loop in it contracts in the larger neighbourhood.
Thus locally any two paths with the same endpoints are homotopic in
$X$ relative to their endpoints. Apply the
[compact support criterion](order-two-compact-support-torsion.md). $\blacksquare$
