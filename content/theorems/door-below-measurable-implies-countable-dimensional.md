---
name: 'Door spaces below every measurable cardinal are countable-dimensional'
kind: implication
hypotheses: [door, below-measurable]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.DoorSpace.countableDimensional_of_below
---
## Statement

Every [door space](../properties/door.md) of
[cardinality below every measurable cardinal](../properties/below-measurable.md)
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

Write $D$ for the set of nonisolated points. Say that $S\subseteq X$
is *large* if $D\cap S$ contains a nonempty open set of $X$, and *small*
otherwise. For small $S$, every nonempty subset of $D\cap S$ is closed
because it cannot be open. Hence $D\cap S$ is discrete.

If $X$ is small, $D$ and the isolated points give two discrete subspaces
covering $X$. Otherwise the large sets form a filter. To see closure under
intersections, suppose two nonempty open subsets $U,V$ of $X$ lying in
$D$ were disjoint. Choose $p\in U$ and $q\in V$. Then
$\{p\}\cup(V\setminus\{q\})$ is open or closed. In the first case
intersect it with $U$ to isolate $p$, and in the second intersect its
complement with $V$ to isolate $q$. Both are impossible.

For small $S$, removing the closed set $D\cap S$ from any nonempty
open set contained in $D$ leaves a nonempty open set. Thus $X\setminus S$
is large. The filter is therefore an ultrafilter, and is free since no
singleton is large.

By the cardinal bound this ultrafilter is not countably complete. Take
large sets $S_n$ with small intersection. The sets
$D\cap\bigcap_n S_n$ and $D\setminus S_n$ for $n\in\mathbb N$ are
discrete and cover $D$. Add the isolated points to obtain a countable
cover by discrete, hence zero-dimensional, subspaces. $\blacksquare$
