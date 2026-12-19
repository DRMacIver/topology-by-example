---
name: Compact bounds near a compact set in a $k$-Menger space
kind: general
concerns:
  properties: [k-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.compact_bound_of_eventually_subset
---
## Statement

In a [$k$-Menger](../properties/k-menger.md) space $X$ let $K$ be compact.
Suppose each open set containing $K$ contains $A_n\subseteq X$ for all
sufficiently large $n$. Then some $A_n$ lies in a compact subset of $X$.

## Proof

Otherwise, for each $n$ take the open sets missing at least one
point of $A_n$. They form a $k$-cover. Indeed, the intersection of
the open sets containing any compact set $C$ is compact, since any
finite open cover of $C$ covers the intersection too. Thus some
open set containing $C$ misses a point of $A_n$.

Apply the $k$-Menger property. For each selected open set in round $n$
pick a point of $A_n$ it misses. The union of $K$ with all these points
is compact. Given an open cover, finitely many members cover $K$, so
their union covers all sufficiently late $A_n$. Only finitely many
points remain to cover. Yet no selected open set contains this compact
set, a contradiction. $\blacksquare$
