---
name: Countably compact subsets of Lindelöf subspaces at cardinality $\aleph_1$
kind: general
concerns:
  properties: [cardinality-aleph-one, gdelta-points, lindelof, countably-compact, compact]
status: lean
lean: TopologyByExample.CompactRemainders.compact
---
## Statement

Let $X$ have [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
and [$G_\delta$ points](../properties/gdelta-points.md).
If $H\subseteq K\subseteq X$, $H$ is
[countably compact](../properties/countably-compact.md) and $K$ is
[Lindelöf](../properties/lindelof.md), then $H$ is
[compact](../properties/compact.md).

## Proof

For each $x\in K\setminus H$, write $\{x\}$ as a countable intersection
of open neighbourhoods of $x$. This intersection misses $H$, so the
[compactness criterion](aleph-one-gdelta-separated-compact.md) applies.
$\blacksquare$
