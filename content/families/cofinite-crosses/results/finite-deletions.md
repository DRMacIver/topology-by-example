---
name: Connectedness after finite deletions
order: 7
status: lean
lean: TopologyByExample.CofiniteCross.delete_finite
references:
  - source: karlova-mykhaylyuk-2016-cross
    locator: 'Corollary 3.2'
    note: 'Stated for the product topology on infinite connected $T_1$ spaces. The proof also works for the cross topology.'
---
## Statement

Removing finitely many points from $G(A,B)$ leaves a connected space.

## Proof

The remaining subspace is nonempty and open since the grid is
[$T_1$](../values/t1.md). Any two of its nonempty open sets are open
in the grid and hence [meet](../values/hyperconnected.md). In particular
there is no separation. $\blacksquare$
