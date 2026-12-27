---
name: 'Menger powers and least elements'
order: 21
status: lean
lean: TopologyByExample.RayPowers.menger_iff
---
## Statement

The power $X$ is [Menger](../../../properties/menger.md)
if and only if $A$ has a least element.

## Proof

*A least element.* Each cover offers the whole space, by the
[compactness argument](compact.md).

*The Menger property forces a least element.* A
[Menger power with infinitely many coordinates](../../../theorems/infinite-power-menger-implies-compact.md)
has compact factor. Use the [closed-ray compactness criterion](../../closed-ray-topologies/results/compact-iff.md). $\blacksquare$
