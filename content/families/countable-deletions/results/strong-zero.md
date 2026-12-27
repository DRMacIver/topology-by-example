---
name: 'Clopen separation of zero sets'
order: 15
when: [large-open-sets]
status: lean
lean: TopologyByExample.CountableDeletion.strong_zero
---
## Statement

Suppose every nonempty open subset of $X$ is uncountable. If $X$ is
[strongly zero-dimensional](../../../properties/strongly-zero-dimensional.md),
then so is $X'$.

## Proof

The two spaces have the
[same continuous real-valued functions](continuous-maps.md), so
disjoint zero sets in $X'$ are disjoint zero sets in $X$. Separate
them by a clopen set of $X$. Both it and its complement are still
open in $X'$. $\blacksquare$
