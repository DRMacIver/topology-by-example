---
name: 'A converse for partitions into Lindelöf pieces'
kind: general
concerns:
  properties: [locally-lindelof, para-lindelof, lindelof]
status: lean
lean: TopologyByExample.LocallyLindelofSpace.of_clopen_partition
---
## Statement

A partition into clopen [Lindelöf](../properties/lindelof.md)
subspaces makes $X$ [locally Lindelöf](../properties/locally-lindelof.md)
and [para-Lindelöf](../properties/para-lindelof.md).

## Proof

Each point lies in an open Lindelöf piece.
Given an open cover, select countably many members covering each
piece and intersect them with that piece. These open sets refine
the cover, and a neighbourhood inside any one piece can meet only
the countably many sets chosen there. $\blacksquare$
