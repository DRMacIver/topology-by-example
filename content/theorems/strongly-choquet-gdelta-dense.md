---
name: 'Strong Choquet strategies on Gδ-dense subspaces'
kind: general
concerns:
  properties: [strongly-choquet]
status: lean
lean: TopologyByExample.OrderedCantorPairs.strong_dense
---
## Statement

If $X$ is [strongly Choquet](../properties/strongly-choquet.md)
and $S\subseteq X$ meets every nonempty $G_\delta$ set of $X$,
then $S$ is strongly Choquet. This is distinct from
[inheritance by $G_\delta$ subspaces](strongly-choquet-gdelta-subspaces.md).

## Proof

Fix a winning strategy on $X$ and use the interiors of its replies.
Given a marked neighbourhood $(x,U)$ in $S$, play in $X$ at $x$ with
the neighbourhood
$$
(X\setminus(S\setminus U))\cap V,
$$
where $V$ is the previous open ambient reply, initially $X$.
The first factor is a neighbourhood of $x$ since $U$ is a relative
neighbourhood. The second contains $x$ by legality of the relative
play. Return to $S$ the trace of the new open ambient reply.

This simulates a legal ambient play. The ambient marked neighbourhoods
have a common point since the strategy wins. Each open ambient reply
contains the next marked neighbourhood, so the intersection of the
open replies is a nonempty $G_\delta$. It meets $S$, giving a point
in every relative move. $\blacksquare$
