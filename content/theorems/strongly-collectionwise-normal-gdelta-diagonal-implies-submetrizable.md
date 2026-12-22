---
name: 'Submetrization from a countable description of the diagonal'
kind: implication
hypotheses: [strongly-collectionwise-normal, gdelta-diagonal]
conclusion: submetrizable
status: lean
lean: TopologyByExample.DiagonalMetric.submetrizable
cross_ids:
  pi-base: [T000739]
---
## Statement

A strongly collectionwise normal space with a $G_\delta$-diagonal is submetrizable.

## Proof

Write the diagonal as $\bigcap_n G_n$ with each $G_n$ open. Start
with $B_0=X\times X$. Having chosen a symmetric neighbourhood $B_n$
of the diagonal, take a neighbourhood $T$ of the diagonal whose relational
square lies in $B_n$. Intersect $T$ with $B_n$ and $G_n$, then intersect
the result with its inverse to obtain $B_{n+1}$.

The $B_n$ form a countable base of a uniformity, since
$B_{n+1}\circ B_{n+1}\subseteq B_n$. Their intersection is the diagonal,
so this uniformity is separated and hence metrizable. Each $B_n$ contains
a square neighbourhood of every diagonal point in the original topology.
Thus the induced topology is coarser.
$\blacksquare$
