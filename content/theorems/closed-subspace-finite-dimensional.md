---
name: Closed subspaces of finite-dimensional spaces
kind: general
concerns:
  properties: [finite-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding
---
## Statement

Every closed subspace of a [finite-dimensional](../properties/finite-dimensional.md)
space is finite-dimensional.

## Proof

Let $F$ be closed in $X$ and $\dim X\le n$. Write a finite relative
open cover of $F$ as $(F\cap U_i)_{i<m}$ with each $U_i$ open in $X$.
If $m=0$ then $F$ is empty and the empty cover itself suffices. Otherwise
the sets $U_i\cup(X\setminus F)$ cover $X$. Shrink this cover to an open
cover of multiplicity at most $n+1$. Its traces on $F$ shrink the
original cover without increasing multiplicity. Thus $\dim F\le n$.
$\blacksquare$
