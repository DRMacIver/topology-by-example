---
name: Lindelöf subspaces are closed in homogeneous totally path disconnected Hausdorff almost P-spaces with an H-space structure
kind: general
concerns: {properties: [almost-p-space, t2, h-space, totally-path-disconnected, homogeneous, lindelof]}
status: lean
lean: TopologyByExample.AlmostPSpace.closed_lindelof_of_unit
---
## Statement

In a [homogeneous](../properties/homogeneous.md),
[totally path disconnected](../properties/totally-path-disconnected.md),
[Hausdorff](../properties/t2.md)
[almost P-space](../properties/almost-p-space.md) with an
[H-space structure](../properties/h-space.md), every
[Lindelöf](../properties/lindelof.md) subspace is closed.

## Proof

Take a point $e$ such that
[every Lindelöf subspace whose closure contains $e$ contains $e$](almost-p-space-h-space-lindelof-closures.md).
Given a Lindelöf subspace $A$ and a point $x\in\overline A$,
choose an autohomeomorphism $f$ with $f(x)=e$. The image $f(A)$
is Lindelöf and $e$ lies in its closure, so $e\in f(A)$ and
$x\in A$. $\blacksquare$
