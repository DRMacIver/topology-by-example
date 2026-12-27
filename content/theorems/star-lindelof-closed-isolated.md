---
name: 'Closed sets of isolated points in star-Lindelöf spaces'
kind: general
concerns:
  properties: [star-lindelof, has-isolated-point]
status: lean
lean: TopologyByExample.StarCover.StarLindelof.countable_isolated
---
## Statement

In a [star-Lindelöf](../properties/star-lindelof.md) space every
closed set consisting of isolated points is countable.

## Proof

Take the open cover formed by the singletons of these points and
the complement of the closed set. Its members are pairwise disjoint,
so a subfamily whose union has full star must include every singleton.
A countable subfamily suffices. $\blacksquare$
