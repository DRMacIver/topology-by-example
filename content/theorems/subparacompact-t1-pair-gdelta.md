---
name: Separating a pair from the diagonal in a subparacompact $T_1$ space
kind: general
concerns:
  properties: [subparacompact, t1, gdelta-diagonal]
status: lean
lean: TopologyByExample.CompactRemainders.pair_gdelta
---
## Statement

Let $X$ be a [subparacompact](../properties/subparacompact.md)
[$T_1$](../properties/t1.md) space. For each pair of distinct points
$x,y\in X$, there is a sequence of open sets in $X\times X$ whose
intersection contains $(x,y)$ and misses the diagonal.

## Proof

The complements of $\{x\}$ and $\{y\}$ form an open cover. Take a
sequence of open covers refining it such that each point belongs to
exactly one member at some stage. At stage $n$ choose members $A_n$
containing $x$ and $B_n$ containing $y$. They are distinct because no
member of the original cover contains both points.

The open sets $A_n\times B_n$ all contain $(x,y)$. For any $z\in X$,
take a stage $n$ at which $z$ belongs to exactly one member. Then
$z$ cannot belong to both $A_n$ and $B_n$, so the product misses
$(z,z)$. $\blacksquare$
