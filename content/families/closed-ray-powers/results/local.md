---
name: 'Local compactness and least elements'
order: 16
status: lean
lean: TopologyByExample.RayPowers.locally_compact_iff
---
## Statement

The power $X$ is [locally compact](../../../properties/locally-compact.md)
if and only if $A$ has a least element.

## Proof

*A least element.* The [cylinders](cylinders.md) form a base
of [compact open sets](compact-cylinders.md).

*Local compactness forces a least element.* The product is nonempty.
Use [one compact neighbourhood](weak-local.md). $\blacksquare$
