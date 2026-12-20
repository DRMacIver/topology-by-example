---
name: Disjoint hulls inside a generator
order: 4
status: lean
lean: TopologyByExample.LiftHull.disjoint_hull_of_disjoint
---
## Statement

Let $A$ be a generator with $A\cap D(A)=\varnothing$. If $B,C$ are
disjoint subsets of $A$, then $H(B)$ and $H(C)$ are disjoint.

## Proof

Since $B$ misses both $C$ and $D(A)$, it misses $H(C)$. Likewise
$C$ misses $H(B)$. The [intersection calculation](common-descendants.md)
places any common point in $H(\varnothing)=\varnothing$.
$\blacksquare$
