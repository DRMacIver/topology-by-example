---
name: The ambient subspace topology
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.isOpen_iff_ambient_trace
order: 20
references:
  - {source: steen-seebach-2e, locator: 'Example 92, definition and item 4'}
---
## Statement

In the disjoint union $A$ of the complete corkscrews, give a set $W$
the following two requirements for openness. Its trace on each original
copy must be open, and if it contains an ordinary point it must contain
every ideal point attached to that point. The induced topology on $X$
is the final topology for the maps $q_i$.

## Proof

If $U$ is open in the final topology, place $q_i^{-1}(U)$ in the
$i$-th copy. Their union satisfies both requirements and has ordinary
trace $U$. Conversely, let $U=W\cap X$ for an ambient open $W$.
In each copy, $q_i^{-1}(U)$ agrees with $W\cap T_i$ at ordinary points.
An end attached to a point in $U$ already lies in $W$. Thus the only
change is to remove any of the two ends lying in $W$ whose attached
points are outside $U$. Their singletons are closed in $T_i$, so the
remaining set is open. $\blacksquare$
