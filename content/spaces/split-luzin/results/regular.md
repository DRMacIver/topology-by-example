---
name: 'Semiregular and strongly locally homogeneous subspaces'
order: 5
status: lean
lean: TopologyByExample.SplitLuzin.example_regular
---
## Statement

Every [semiregular](../../../properties/semiregular.md) subspace
of $X$ is countable. Every
[strongly locally homogeneous](../../../properties/strongly-locally-homogeneous.md)
subspace is also countable.

## Proof

The [regular open set argument](../../../theorems/split-line-regular-open.md)
applies since $H$ is a Luzin set. A countable set meeting every
nonempty regular open set of the subspace is dense under either
hypothesis. It is also [closed](../countable-sets-closed.md). $\blacksquare$
