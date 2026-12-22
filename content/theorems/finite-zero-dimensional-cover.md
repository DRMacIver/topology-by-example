---
name: Finite covers by zero-dimensional subspaces
kind: general
concerns: {properties: [zero-dimensional, finite-dimensional, second-countable, metrizable]}
status: lean
lean: TopologyByExample.PolishSpaces.finiteDimensional_of_finite_zero_cover
---
## Statement

A second-countable metric space covered by finitely many
[zero-dimensional](../properties/zero-dimensional.md) subspaces is
[finite-dimensional](../properties/finite-dimensional.md).

## Proof

Write $X=\bigcup_{i<k}S_i$ for such a cover. Given a finite open
cover $(U_j)_{j<m}$ of $X$, take a
[disjoint open refinement covering $S_i$](zero-dimensional-disjoint-neighbourhoods.md)
for each $i$. Assign each of its members to a $U_j$ containing it.
Let $V_j$ be the union of all sets assigned to $U_j$ across the
$k$ families. These open sets cover $X$. At any point each family
contributes at most one index $j$, so the multiplicity of the
shrinking is bounded by $k$. $\blacksquare$
