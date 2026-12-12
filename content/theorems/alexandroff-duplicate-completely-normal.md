---
name: Complete normality and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: completely-normal
status: lean
lean: TopologyByExample.AlexandroffDuplicate.completelyNormalSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[completely normal](../properties/completely-normal.md) if and only if $X$ is
completely normal.

## Proof

Complete normality passes to the closed inner copy.

Conversely, suppose $X$ is completely normal. For separated sets $A,B$ in $D(X)$, the
traces $i^{-1}(A),i^{-1}(B)$ are separated sets in $X$, so choose disjoint open
neighbourhoods $U,V$ of these traces. Take

$$
W_A=(p^{-1}(U)\setminus\overline B)\cup(A\cap o[X]),\qquad W_B=(p^{-1}(V)\setminus\overline A)\cup(B\cap o[X]).
$$

These sets are open because outer points are isolated. They contain $A,B$ respectively
since neither set meets the closure of the other. Their inner parts are disjoint by
the choice of $U,V$, and any outer point added to one was excluded from the other.
$\blacksquare$
