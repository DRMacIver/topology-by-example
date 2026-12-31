---
name: Without rapid P-points, normal basically disconnected strongly KC spaces of countable strong fan tightness are para-Lindelöf
kind: general
concerns: {properties: [basically-disconnected, normal, strongly-kc, para-lindelof, countable-strong-fan-tightness]}
status: lean
lean: TopologyByExample.TipExtension.obstruction
---
## Statement

Suppose there is no free [rapid P-point](single-ultrafilter-strong-fan-tightness.md) ultrafilter on $\mathbb N$.
Every [normal](../properties/normal.md),
[basically disconnected](../properties/basically-disconnected.md),
[strongly KC](../properties/strongly-kc.md) space of
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
is [para-Lindelöf](../properties/para-lindelof.md).

## Proof

Each singleton is countably compact, hence closed, so the space is $T_1$.
By normality it is Hausdorff and completely regular. Basic
disconnectedness gives the
[zero-set F-space property](basically-disconnected-implies-zero-set-f-space.md),
which [implies the F-space property](zero-set-f-space-implies-f-space.md).
The [rapid P-point obstruction](f-space-strong-fan-rapid-point.md)
forces the space to be discrete. The singleton cover refines every
open cover and is locally finite. $\blacksquare$

In particular the conclusion holds if there are no free P-points on
$\mathbb N$ at all.
