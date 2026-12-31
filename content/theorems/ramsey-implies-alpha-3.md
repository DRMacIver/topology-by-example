---
name: The Ramsey property implies $\alpha_3$
kind: general
concerns:
  properties: [alpha-3]
status: lean
lean: TopologyByExample.Alpha.Ramsey.three
---
## Statement

Every space with the [Ramsey property for iterated limits](bisequential-ramsey.md)
has [$\alpha_3$](../properties/alpha-3.md).

## Proof

Enumerate each countably infinite set $S_i$ converging to $x$ without
repetition as $(s_{ij})_j$. The row limits are all $x$. Take an
infinite set $M$ of indices from the Ramsey property. Put
$$
 A=\{s_{ij}:i,j\in M,\ i<j\}.
$$
For every $i\in M$, infinitely many $j\in M$ exceed $i$, so $A$
meets $S_i$ in an infinite set. For each neighbourhood of $x$, only
finitely many rows of this triangle can have points outside it, and
each such row has just finitely many. Thus $A$ converges to $x$.
$\blacksquare$
