---
name: A metrizable image separating the pieces of a closed partition
kind: general
concerns:
  properties: [normal, sigma-connected]
status: lean
lean: TopologyByExample.NormalClosedPartitions.represent
---
## Statement

Let $(F_n)_{n\in\mathbb N}$ be a countable closed partition of a
[normal](../properties/normal.md) space $X$, allowing empty parts.
There is a continuous map $g:X\to\mathbb R^{\mathbb N\times\mathbb N}$
such that the closures of the sets $g(F_n)$ in $g(X)$ are pairwise disjoint.

## Proof

For each $i\ne j$, choose by [Urysohn's lemma](urysohns-lemma.md)
a continuous real function $u_{ij}$ equal to zero on $F_i$ and one on
$F_j$. Put $u_{ii}=0$ and take $g(x)=(u_{ij}(x))_{i,j}$. All coordinates
are continuous. The $(i,j)$ coordinate is zero on the closure of $g(F_i)$
and one on the closure of $g(F_j)$ whenever $i\ne j$. $\blacksquare$
