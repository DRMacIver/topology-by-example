---
name: Dense G-delta sets meet the partial Bernstein graph densely
kind: general
status: lean
lean: TopologyByExample.BernsteinGraph.dense_inter
concerns:
  properties: [baire, second-countable, t0]
---
## Statement

Let $Y$ be a nonempty second countable T₀ [Baire space](../properties/baire.md)
and let $G\subseteq\mathbb R\times Y$ be the
[partial Bernstein graph](bernstein-graph-meets.md).
For every dense $G_\delta$ set $A$ in the product, $A\cap G$ is dense
in the product.

## Proof

Write $A=\bigcap_n U_n$ with each $U_n$ dense and open. For each $n$ and
each nonempty basic open interval $I$ in a countable base of the line,
the projection of $U_n\cap(I\times Y)$ onto $Y$ is open. It is dense
because $U_n$ meets $I\times W$ for every nonempty open $W\subseteq Y$.
As $Y$ is Baire, the intersection of all these projections is dense.

Given a nonempty open rectangle $V\times W$, take $y$ in $W$ and in
that intersection. Each horizontal section $(U_n)_y$ is dense and open
in the line. Their intersection $A_y$ is dense by the Baire category
theorem. Thus $V\cap A_y$ is nonempty and has no isolated points.
It is [completely metrizable](g-delta-completely-metrizable.md), so it
[contains a compact copy of Cantor space](perfect-complete-metric-cantor-injection.md).
This is an uncountable closed subset of the line, hence
[meets $G_y$](bernstein-graph-meets.md). This gives a point of $A\cap G$
in the given rectangle. $\blacksquare$
