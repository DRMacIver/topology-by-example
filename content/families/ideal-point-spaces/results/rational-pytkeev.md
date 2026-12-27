---
name: 'Basic opens give a Pytkeev refinement'
order: 13
status: lean
lean: TopologyByExample.IdealPoint.nowhere_pytkeev
---
## Statement

For a countable crowded second countable $T_1$ space $X$ and
its nowhere dense ideal $\mathcal I$, the extension $Z(\mathcal I)$
has the Pytkeev property.

## Proof

For positive $A$, take a nonempty open $U\subseteq\overline A$
in $X$. The intersections of $A$ with nonempty basic open sets
inside $U$ are infinite since finite sets are closed and contain no
nonempty open set. Every nowhere dense subset of $X$ misses one
of these basic open sets. The intersections therefore give the
[required countable family](pytkeev.md). $\blacksquare$
