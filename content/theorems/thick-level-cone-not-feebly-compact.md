---
name: 'Thick level cones over nonempty spaces fail feeble compactness'
kind: transfer
operator: thick-level-cone
clauses:
  - [~result.feebly-compact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.StarCover.not_feebly_thick
---
## Statement

For every nonempty $X$, the [thick level cone](../operators/thick-level-cone.md)
over $X$ is not [feebly compact](../properties/feebly-compact.md).

## Proof

For each $n\in\mathbb N$ take all points $(x,y)$ of level zero with
$y_0=n$. This set is open, and it is nonempty since one may take
$y_i=i$ for every $i>0$. These open sets are locally finite. At the
apex a neighbourhood of levels at least two, together with the apex,
misses them all. Elsewhere a neighbourhood can fix the first coordinate
of the sequence and hence meet at most one of the sets. $\blacksquare$
