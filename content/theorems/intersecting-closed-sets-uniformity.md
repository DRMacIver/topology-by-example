---
name: Small oscillation off a countable set
kind: general
concerns: {properties: [countable-extent, dieudonne-complete, functionally-countable]}
status: lean
lean: TopologyByExample.ChartOrdinal.ClosedIntersection.uniform
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space in which any two
uncountable closed sets meet. Given a continuous map $f:X\to Y$
to a uniform space and an entourage $U$ of $Y$, there is a
countable $D\subseteq X$ such that
$$
(f(x),f(y))\in U\quad\text{for all } x,y\in X\setminus D.
$$

## Proof

Choose an entourage $V$ with $V\circ V\circ V\circ V\subseteq U$.
Continuity makes $R=(f\times f)^{-1}V$ a neighbourhood of the
diagonal in $X^2$. [Four steps in this relation](intersecting-closed-sets-diagonal.md)
suffice to join any two points outside some countable set $D$.
The corresponding four steps in $V$ give the claim. $\blacksquare$
