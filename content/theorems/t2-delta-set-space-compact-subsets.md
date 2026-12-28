---
name: "Compact subsets of Hausdorff $\\Delta$-spaces"
kind: general
concerns: {properties: [t2, compact, scattered, delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.compact_scattered
---
## Statement

Every [compact](../properties/compact.md) subset of a [Hausdorff](../properties/t2.md) [$\Delta$-space](../properties/delta-set-space.md)
is [scattered](../properties/scattered.md).

## Proof

The subset is a [subspace](delta-set-space-continuous-injections.md)
with the $\Delta$ property. It is countably compact and Urysohn
since it is compact Hausdorff. Apply the
[scatteredness theorem](countably-compact-urysohn-delta-set-space-imply-scattered.md). $\blacksquare$
