---
name: Clopen separation of disjoint compact sets
kind: general
concerns: {properties: [totally-separated, compact]}
status: lean
lean: TopologyByExample.exists_isClopen_of_disjoint_compact
---
## Statement

If $A,B$ are disjoint [compact](../properties/compact.md) subsets
of a [totally separated](../properties/totally-separated.md) space,
some clopen set contains $A$ and misses $B$.

## Proof

For each $x\in A$ and $y\in B$ take a clopen neighbourhood $U_{xy}$
of $x$ missing $y$. For fixed $x$ the complements cover $B$. Intersect
the $U_{xy}$ corresponding to a finite subcover to obtain a clopen
neighbourhood $V_x$ of $x$ missing $B$. Finitely many $V_x$ cover
$A$, and their union is the required clopen set. $\blacksquare$
