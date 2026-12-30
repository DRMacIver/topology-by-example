---
name: Sets of isolated points in extremally disconnected Reznichenko spaces
kind: general
concerns: {properties: [extremally-disconnected, reznichenko, dense-isolated-points]}
status: lean
lean: TopologyByExample.ExtremalFan.isolated_closed
---
## Statement

In every [extremally disconnected](../properties/extremally-disconnected.md)
space with the [Reznichenko property](../properties/reznichenko.md),
each set of isolated points is closed.

## Proof

Suppose $x\in\overline A\setminus A$ and each point of $A$ is
isolated. Choose pairwise disjoint finite subsets $F_n$ of $A$ so
that every neighbourhood of $x$ meets all but finitely many $F_n$.
The unions over even and odd indices are disjoint and open. Both
closures contain $x$, contradicting extremal disconnectedness. $\blacksquare$
