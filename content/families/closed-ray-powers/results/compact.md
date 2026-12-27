---
name: 'Compactness and least elements'
order: 13
status: lean
lean: TopologyByExample.RayPowers.compact_iff
---
## Statement

The power $X$ is [compact](../../../properties/compact.md)
if and only if $A$ has a least element.

## Proof

*A least element.* Any open set containing the constant point at
the least element contains every point by [specialisation](specialisation.md).
One member of any open cover suffices.

*Compactness forces a least element.* Projecting onto one coordinate
gives a compact [closed-ray space](../../closed-ray-topologies/results/compact-iff.md).
For its cover by the rays $[a,\to)$, take the smallest endpoint
among a finite subcover. $\blacksquare$
