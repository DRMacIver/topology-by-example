---
name: 'Subsets of a meagre nodec space'
kind: general
concerns:
  properties: [nodec, second-category, gdelta-space]
status: lean
lean: TopologyByExample.NodecSpace.isGδ_of_meagre
---
## Statement

Every subset of a [nodec](../properties/nodec.md) space that is
[meagre in itself](../properties/second-category.md) is a $G_\delta$ set.

## Proof

Write $X=\bigcup_n N_n$ with each $N_n$ nowhere dense.
For any $A\subseteq X$, the sets $N_n\setminus A$ are nowhere dense,
hence closed. It follows that
$$
 A=\bigcap_n\bigl(X\setminus(N_n\setminus A)\bigr)
$$
is a countable intersection of open sets. $\blacksquare$
