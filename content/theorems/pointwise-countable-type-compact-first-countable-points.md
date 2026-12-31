---
name: 'First countability on compact subspaces gives $G_\delta$ points at pointwise countable type'
kind: general
concerns:
  properties: [t1, pointwise-countable-type, compact, first-countable, gdelta-points]
status: lean
lean: TopologyByExample.AlphaNetwork.points_of_first
---
## Statement

Suppose $X$ is a [$T_1$](../properties/t1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md).
If every [compact](../properties/compact.md) subspace is
[first countable](../properties/first-countable.md), then $X$ has
[$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Given $x\in X$, choose a compact $K$ containing $x$ with a countable
outer base of open sets $B_n$. Their intersection is $K$, since the
complement of any singleton outside $K$ is open and contains $K$.

Take a countable open neighbourhood base of $x$ in $K$ and write its
members as $K\cap V_n$ with $V_n$ open in $X$. The intersection of
the base is $\{x\}$ by $T_1$ separation. Hence
$\{x\}=\bigcap_n(B_n\cap V_n)$. $\blacksquare$
