---
name: 'Every nonempty finite deletion destroys countable paracompactness'
order: 2
status: lean
lean: TopologyByExample.CofiniteTorus.finite_deletions
---
## Statement

After deleting any nonempty finite set, the remaining space is
strongly connected and nowhere locally compact but fails to be
countably paracompact.

## Proof

The rational base is nowhere locally compact and has countable
closed pseudocharacter. The
[finite deletion theorem](../../../theorems/cofinite-mapping-torus-deletions.md)
gives the compactness and covering assertions and
extends every continuous real function to the torus. The
[extension is constant](hausdorff-images.md). $\blacksquare$
