---
name: The collapsed set has empty interior
status: lean
lean: TopologyByExample.CollapsedErdosInfinity.interior_collapsedSet
---
## Statement

The set $A$ has empty interior in $X$.

## Proof

A connected T₁ space with more than one point has no isolated point: an open
singleton would also be closed and would disconnect the space. If $x$ were
interior to $A$, discreteness of $A$ would provide an open neighbourhood $U$
with $U\cap A=\{x\}$. Intersecting $U$ with the interior of $A$ would make
$\{x\}$ open in $X$, a contradiction. $\blacksquare$
