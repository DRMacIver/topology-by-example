---
name: 'Every nonempty finite deletion destroys countable paracompactness'
order: 2
status: lean
lean: TopologyByExample.CofiniteTorus.finite_deletions
---
## Statement

After deleting any nonempty finite set, the remaining space is
[strongly connected](../../../properties/strongly-connected.md) and
[nowhere locally compact](../../../properties/nowhere-locally-compact.md)
but fails to be
[countably paracompact](../../../properties/countably-paracompact.md).

## Proof

The rational base is nowhere locally compact and has
[countable closed pseudocharacter](../../../properties/countable-closed-pseudocharacter.md),
as shown by the balls of radius $1/n$. The
[finite deletion theorem](../../../theorems/cofinite-mapping-torus-deletions.md)
gives the compactness and covering assertions and
extends every continuous real function to the torus. The
[extension is constant](hausdorff-images.md). $\blacksquare$
