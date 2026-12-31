---
name: Sets of isolated points in Reznichenko F-spaces
kind: general
concerns: {properties: [f-space, reznichenko, dense-isolated-points]}
status: lean
lean: TopologyByExample.ReznichenkoSpace.closed_of_isolated
---
## Statement

In every [F-space](../properties/f-space.md)
with the [Reznichenko property](../properties/reznichenko.md),
each set of isolated points is closed.

## Proof

Suppose $x\in\overline A\setminus A$ and each point of $A$ is
isolated. Choose pairwise disjoint finite subsets $F_n$ of $A$ so
that every neighbourhood of $x$ meets all but finitely many $F_n$.
The unions over even and odd indices are disjoint. Each is a countable
union of clopen singletons, hence a
[cozero set](../glossary/zero-and-cozero-sets.md). In an F-space
disjoint cozero sets are completely separated, so their closures are
disjoint. Both closures contain $x$, a contradiction. $\blacksquare$
