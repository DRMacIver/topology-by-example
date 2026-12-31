---
name: Countable extent from a trace condition on fibres
kind: general
concerns: {properties: [countable-extent, lindelof]}
status: lean
lean: TopologyByExample.RudinDiagonal.SmallIntersections.extent
---
## Statement

Let $p:J\times J\to X$ be injective, where $J=(0,1)$.
Write $L_S$ for the closure in $J$ of the projection of $p^{-1}(S)$ onto
the first coordinate. Assume $L_S\cap L_T$ is countable for disjoint
closed $S,T$. Suppose also that $X\setminus p[J\times J]$ and each
$p[\{x\}\times J]$ are contained in [Lindelöf](../properties/lindelof.md)
subspaces of $X$, one for each set.

Then $X$ has [countable extent](../properties/countable-extent.md).

## Proof

Let $A$ be closed discrete. Choose countably many points of $A$ in the
image of $p$ whose first coordinates are dense in the projection of
$p^{-1}(A)$. This is possible by second countability of $J$. The chosen
set $S$ satisfies $L_S=L_A$. Both $S$ and $A\setminus S$ are closed,
since every subset of $A$ is closed. Thus $L_{A\setminus S}$, which
is contained in $L_S$, is countable.

Only countably many fibres meet $A\setminus S$. By injectivity the
same is true for $S$. A countable union of the specified Lindelöf
subspaces therefore contains $A$. This union is Lindelöf, so its closed
discrete subspace $A$ is countable. $\blacksquare$
