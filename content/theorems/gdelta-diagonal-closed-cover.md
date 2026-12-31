---
name: 'A countable union of closed $G_\delta$ sets with $G_\delta$-diagonals has a $G_\delta$-diagonal'
kind: general
concerns:
  properties: [gdelta-diagonal]
status: lean
lean: TopologyByExample.CantorUltrafilter.diagonal_cover
---
## Statement

Suppose $X$ has a countable cover by closed $G_\delta$ sets $A_i$,
each with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
in its subspace topology. Then $X$ has a $G_\delta$-diagonal.

## Proof

For a fixed piece $A=A_i$, impose two requirements on $(x,y)$.
The first, that $x\in A$ implies $y\in A$, is the $G_\delta$ condition
$$
(x,y)\in ((X\setminus A)\times X)\cup(X\times A).
$$
The second is that if both points lie in $A$ then they are equal.
The pairs violating this lie in $A^2\setminus\Delta_A$, a countable
union of closed subsets of $A^2$ and hence of $X^2$.

Every diagonal pair passes all the tests. Conversely, choose $i$
with $x\in A_i$. The first requirement puts $y$ there too, and the
second gives $x=y$. There are only countably many tests. $\blacksquare$
