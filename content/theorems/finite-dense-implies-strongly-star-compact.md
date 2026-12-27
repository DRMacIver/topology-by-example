---
name: 'Finite dense subsets give strong star-compactness'
kind: general
concerns:
  properties: [strongly-star-compact]
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.of_dense
---
## Statement

A space with a finite dense subset is
[strongly star-compact](../properties/strongly-star-compact.md).

## Proof

For any open cover each nonempty member meets the dense set.
Hence the star of that finite set covers the space. $\blacksquare$
