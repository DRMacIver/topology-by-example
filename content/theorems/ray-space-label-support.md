---
name: Lindelöf subspaces of ray spaces
kind: general
concerns: {operators: [ray-resolution], properties: [lindelof, second-countable, countable]}
status: lean
lean: TopologyByExample.RayResolution.isLindelof_iff
---
## Statement

For a subspace $K$ of a [ray space](../operators/ray-resolution.md)
the following conditions are equivalent.

- $K$ is [Lindelöf](../properties/lindelof.md).
- $K$ meets at most [countably](../properties/countable.md) many rays.
- $K$ is [second countable](../properties/second-countable.md).

## Proof

*From Lindelöfness to countably many rays.* For $r>0$, cover
$K$ by the sets $B(p,(0,\infty),r)$ as $p$ runs over the labels.
Choose a countable subcover. Any point at height at least $r$
must lie on the central ray of a chosen set. Taking
$r=1/(n+1)$ for $n=0,1,\ldots$ includes every point, so the
labels in $K$ form a countable union of countable sets.

*From countably many rays to second countability.* For each of
these labels take the [basic neighbourhoods with rational
parameters](ray-space-local-bases.md). Their intersections with
$K$ give a countable base.

*From second countability to Lindelöfness.* Every second countable
space is [Lindelöf](second-countable-implies-lindelof.md).
$\blacksquare$
