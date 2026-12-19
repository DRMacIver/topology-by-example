---
name: 'Countable continuumwise density passes through countable closed covers'
kind: general
status: lean
lean: TopologyByExample.Crossing.HasCountableTransversal.of_closed_cover
concerns:
  properties: [compact, t2, connected]
---
## Statement

In a [Hausdorff](../properties/t2.md) space let $F$ be covered by
countably many closed sets $P_i$. If each $P_i$ has a countable subset
meeting every nondegenerate subcontinuum of $P_i$, then $F$ has a
countable subset meeting every nondegenerate subcontinuum of $F$.
A nondegenerate subcontinuum is a [compact](../properties/compact.md)
[connected](../properties/connected.md) set with at least two points.

## Proof

Take the union of the given countable sets and intersect it with $F$.
In a nondegenerate subcontinuum $K\subseteq F$, Baire's theorem gives
some $P_i$ containing a nonempty relatively open subset $U$ of $K$.
Choose $x\in U$ and $y\in K$ distinct from $x$. Take a closed
neighbourhood $H$ of $x$ in $K$ contained in $U$ and missing $y$.
The component of $x$ in $H$ meets the closure of $K\setminus H$ by
[boundary bumping](sierpinski-theorem.md). Since $x$ lies in the
interior of $H$, that component contains a second point. It is compact
since components are closed. Thus $K$ contains a nondegenerate
subcontinuum of $P_i$ and meets our countable set. $\blacksquare$
