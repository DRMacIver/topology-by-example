---
name: Maps from Lindelöf spaces contract inside one chart
status: lean
lean: TopologyByExample.ChartDiagonal.nullhomotopic
order: 5
---
## Statement

Every continuous map $f:Y\to X$ from a
[Lindelöf space](../../../properties/lindelof.md) is nullhomotopic.

## Proof

The lifted charts over the sets $U_i$ in the
[construction](../index.md) form an increasing open cover of $X$
indexed by $\omega_1$. Their inverse images cover $Y$, so countably
many suffice. Their indices have a countable upper bound $j$.
Thus $f(Y)$ lies in the single chart over $U_j$. That chart is
[homeomorphic to $\mathbb R^3$](../locally-n-euclidean.md), where
a straight-line homotopy contracts $f$. $\blacksquare$
