---
name: 'Open refinements of order one on a well-ordered family'
kind: general
concerns:
  properties: [subparacompact, gdelta-space]
status: lean
lean: TopologyByExample.NetworkPairs.separate_layer
---
## Statement

Let $\mathcal U$ be an open cover of $X$ and well order the indices
of a locally finite family $(L_i)$ of $F_\sigma$ sets, each contained
in a member of $\mathcal U$. Suppose each union $\bigcup_{j<i}L_j$
is a $G_\delta$. Then there is a sequence of open covers refining
$\mathcal U$ such that each point of $\bigcup_i L_i$ belongs to
exactly one member of some cover in the sequence.

## Proof

Assign each point of the union to its first set. This gives disjoint
sets
$$D_i=L_i\setminus\bigcup_{j<i}L_j.$$
Each $D_i$ is an $F_\sigma$, being the intersection of two $F_\sigma$
sets. Write $D_i=\bigcup_n F_{ni}$ with $F_{ni}$ closed. For fixed
$n$, the family $(F_{ni})_i$ is pairwise disjoint and locally finite
since $F_{ni}\subseteq L_i$. Take an
[open refinement of order one](order-one-on-disjoint-closed-family.md)
on its union. The resulting sequence of refinements works at every
point of $\bigcup_i L_i$. $\blacksquare$
