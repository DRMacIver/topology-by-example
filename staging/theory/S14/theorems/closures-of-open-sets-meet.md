---
name: If the closures of any two nonempty open sets meet, the space is connected and is Urysohn only if it has at most one point
kind: general
status: lean
lean: TopologyByExample.preconnectedSpace_and_not_t25_of_closure_inter_closure
concerns:
  properties: [connected, urysohn]
---
## Statement

Let $X$ be a space in which $\overline{U} \cap \overline{V}$ is nonempty for any two nonempty
open sets $U, V \subseteq X$. Then

1. $X$ is [connected](../properties/connected.md);
2. for any points $x, y \in X$ (equal or not), any neighbourhood $S$ of $x$ and any neighbourhood
   $T$ of $y$, the closures $\overline{S}$ and $\overline{T}$ meet;
3. if $X$ is [Urysohn](../properties/urysohn.md), then $X$ has at most one point.

## Proof

*Part 2.* The interiors of $S$ and $T$ are open and nonempty, since they contain $x$ and $y$,
so their closures meet by hypothesis; these closures lie in $\overline{S}$ and $\overline{T}$.

*Part 1.* Suppose that $X$ is the union of two disjoint nonempty open sets $U$ and $V$. Each is
the complement of the other, so both are closed, and $\overline{U} \cap \overline{V} = U \cap V$
is empty, contrary to the hypothesis.

*Part 3.* If $x \ne y$ were two points of an Urysohn space $X$, they would have neighbourhoods
with disjoint closures, contrary to part 2. $\blacksquare$
