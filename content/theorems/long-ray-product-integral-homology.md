---
name: Projection off the long ray preserves integral homology
kind: general
concerns: {properties: [acyclic, contractible]}
status: lean
lean: TopologyByExample.LongRayProjection.integral
---
## Statement

Let $L$ denote the [long ray](../spaces/long-ray/index.md).
For every space $X$ and every $n\ge0$, the projection $X\times L\to X$
induces an isomorphism on [singular homology](../glossary/singular-homology.md)
$$
H_n(X\times L;\mathbb Z)\longrightarrow H_n(X;\mathbb Z).
$$

## Proof

The section at the initial point of $L$ gives a right inverse. Every
singular cycle uses finitely many simplices, and their images project
to a compact subset of $L$. This subset is bounded and lies in an initial
closed interval homeomorphic to $[0,1]$. On the product with that
interval, the section followed after the projection is homotopic to
the identity by contracting the interval. Thus each homology class is
fixed by the other composite as well. $\blacksquare$
