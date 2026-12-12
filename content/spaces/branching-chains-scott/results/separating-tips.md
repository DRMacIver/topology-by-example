---
name: Separating the tips
status: lean
lean: TopologyByExample.BranchingChains.separate_tips
order: 1
---
## Statement

Any two distinct tips have disjoint open neighbourhoods in the whole
space.

## Proof

Choose a natural number $k$ belonging to just one of their indices.
Take the set of points all of whose upper tips have indices containing
$k$, and the set of points all of whose upper tips have indices
omitting $k$. The two sets are disjoint since every point has a tip
above it. Both are upper sets. If $n>k$, every tip above $x_{s,n}$
agrees with $t_s$ about membership of $k$ in its index. Thus both
upper sets contain a tail of each chain whose tip they contain,
so they are open. $\blacksquare$
